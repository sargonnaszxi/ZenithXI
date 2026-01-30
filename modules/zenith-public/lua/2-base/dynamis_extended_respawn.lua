-- -----------------------------------
-- Dynamis Extended Respawn Module
--
-- This module extends the respawn time of all mobs in Dynamis zones
-- to 1 hour (3600 seconds) after death.
--
-- [ZENITH MOD] Makes Dynamis more challenging by preventing
-- easy re-farming of trash mobs during a single run.
-- -----------------------------------

require('modules/module_utils')

local m = Module:new('b_dynamis_extended_respawn')

-- Respawn time in seconds (1 hour)
local DYNAMIS_RESPAWN_TIME = 3600

-- List of all Dynamis zone IDs
local dynamisZones = {
    xi.zone.DYNAMIS_VALKURM,
    xi.zone.DYNAMIS_BUBURIMU,
    xi.zone.DYNAMIS_QUFIM,
    xi.zone.DYNAMIS_TAVNAZIA,
    xi.zone.DYNAMIS_BEAUCEDINE,
    xi.zone.DYNAMIS_XARCABARD,
    xi.zone.DYNAMIS_SAN_DORIA,
    xi.zone.DYNAMIS_BASTOK,
    xi.zone.DYNAMIS_WINDURST,
    xi.zone.DYNAMIS_JEUNO,
}

-- Convert to set for O(1) lookup
local dynamisZoneSet = {}
for _, zoneId in ipairs(dynamisZones) do
    dynamisZoneSet[zoneId] = true
end

-- Helper function to check if a zone is a Dynamis zone
local function isDynamisZone(zoneId)
    return dynamisZoneSet[zoneId] == true
end

-- Override the global onMobDeath to extend respawn time in Dynamis
m:addOverride('xi.globals.interaction.onMobDeath', function(mob, player, optParams)
    super(mob, player, optParams)

    local zoneId = mob:getZoneID()

    -- Only modify respawn for Dynamis zones
    if isDynamisZone(zoneId) then
        -- Don't modify NM respawns (Time Extensions, Refill Statues, Mega Bosses)
        -- These are handled by the dynamis.lua global functions
        local mobName = mob:getName()

        -- Skip special mobs that have their own respawn logic
        if
            not mob:isNM() and
            not string.find(mobName, 'Statue') and
            not string.find(mobName, 'Goblin_Replica')
        then
            mob:setRespawnTime(DYNAMIS_RESPAWN_TIME)
        end
    end
end)

-- Alternative approach: Use mob listener for more precise control
m:addListener('SYSTEM_LOAD', 'DYNAMIS_RESPAWN_SETUP', function()
    -- Register a death listener for Dynamis mob respawn extension
    xi.mix.listener.add('DEATH', 'DYNAMIS_EXTENDED_RESPAWN', function(mob, killer)
        local zoneId = mob:getZoneID()

        if isDynamisZone(zoneId) and not mob:isNM() then
            -- Set extended respawn time after the normal death processing
            mob:timer(100, function(m)
                if m and m:getRespawnTime() > 0 and m:getRespawnTime() < DYNAMIS_RESPAWN_TIME then
                    m:setRespawnTime(DYNAMIS_RESPAWN_TIME)
                end
            end)
        end
    end)
end)

return m
