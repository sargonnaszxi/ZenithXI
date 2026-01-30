-- -----------------------------------
-- Extended Trusts Module
--
-- This module extends the trust system to allow:
-- - Up to 5 trusts per player (regardless of RoV key items)
-- - Trusts in alliance parties
--
-- [ZENITH MOD] Allows more flexible party compositions
-- for solo and small group content.
-- -----------------------------------

require('modules/module_utils')

local m = Module:new('b_extended_trusts')

-- Configuration
local MAX_TRUSTS = 5           -- Maximum number of trusts allowed
local ALLOW_IN_ALLIANCE = true -- Whether to allow trusts in alliance parties

-- Override canCast to allow extended trust limits and alliance usage
m:addOverride('xi.trust.canCast', function(caster, spell, notAllowedTrustIds)
    -- Trusts must be enabled in settings
    if xi.settings.main.ENABLE_TRUST_CASTING == 0 then
        return xi.msg.basic.TRUST_NO_CAST_TRUST
    end

    -- GMs can do what they want (as long as ENABLE_TRUST_CASTING is enabled)
    if caster:getGMLevel() > 0 and caster:getVisibleGMLevel() >= 3 then
        return 0
    end

    -- [ZENITH MOD] Allow trusts in alliance if configured
    if not ALLOW_IN_ALLIANCE then
        -- Original behavior: Trusts not allowed in an alliance
        if caster:checkSoloPartyAlliance() == 2 then
            return xi.msg.basic.TRUST_NO_CAST_TRUST
        end
    end

    -- Trusts only allowed in certain zones (Remove this for trusts everywhere)
    if not caster:canUseMisc(xi.zoneMisc.TRUST) then
        return xi.msg.basic.TRUST_NO_CALL_AE
    end

    -- [ZENITH MOD] In alliance, only party leader of the first party can summon
    -- This prevents confusion about who controls the trusts
    if caster:checkSoloPartyAlliance() == 2 then
        local leader = caster:getPartyLeader()
        if leader and caster:getID() ~= leader:getID() then
            caster:messageSystem(xi.msg.system.TRUST_SOLO_OR_LEADER)
            return -1
        end
    else
        -- You can only summon trusts if you are the party leader or solo
        local leader = caster:getPartyLeader()
        if leader and caster:getID() ~= leader:getID() then
            caster:messageSystem(xi.msg.system.TRUST_SOLO_OR_LEADER)
            return -1
        end
    end

    -- Block summoning trusts if seeking a party
    if caster:isSeekingParty() then
        caster:messageSystem(xi.msg.system.TRUST_NO_SEEKING_PARTY)
        return -1
    end

    -- Block summoning trusts if someone recently joined party (120s)
    local lastPartyMemberAddedTime = caster:getPartyLastMemberJoinedTime()
    if GetSystemTime() - lastPartyMemberAddedTime < 120 then
        caster:messageSystem(xi.msg.system.TRUST_DELAY_NEW_PARTY_MEMBER)
        return -1
    end

    -- Trusts cannot be summoned if you have hate
    if caster:hasEnmity() then
        caster:messageSystem(xi.msg.system.TRUST_NO_ENMITY)
        return -1
    end

    -- Check party for trusts
    local numPt     = 0
    local numTrusts = 0
    local party     = caster:getPartyWithTrusts()

    for _, member in pairs(party) do
        if member:getObjType() == xi.objType.TRUST then
            -- Check for same trust
            if member:getTrustID() == spell:getID() then
                caster:messageSystem(xi.msg.system.TRUST_ALREADY_CALLED)
                return -1
            -- Check not allowed trust combinations (Shantotto I vs Shantotto II)
            elseif type(notAllowedTrustIds) == 'number' then
                if member:getTrustID() == notAllowedTrustIds then
                    caster:messageSystem(xi.msg.system.TRUST_ALREADY_CALLED)
                    return -1
                end
            elseif type(notAllowedTrustIds) == 'table' then
                for _, v in pairs(notAllowedTrustIds) do
                    if type(v) == 'number' then
                        if member:getTrustID() == v then
                            caster:messageSystem(xi.msg.system.TRUST_ALREADY_CALLED)
                            return -1
                        end
                    end
                end
            end

            numTrusts = numTrusts + 1
        end

        numPt = numPt + 1
    end

    -- [ZENITH MOD] Extended max party size check
    -- In alliance mode, we check against available slots differently
    if caster:checkSoloPartyAlliance() == 2 then
        -- In alliance: allow trusts as long as party isn't full
        if numPt >= 6 then
            caster:messageSystem(xi.msg.system.TRUST_MAXIMUM_NUMBER)
            return -1
        end
    else
        -- Not in alliance: standard party size check
        if numPt >= 6 then
            caster:messageSystem(xi.msg.system.TRUST_MAXIMUM_NUMBER)
            return -1
        end
    end

    -- Some battlefields allow trusts after you get this ROV Key Item, and this
    -- rule should take precedence.  If it is not one of these, then fall back
    -- to checking the battlefield's definitions.
    local casterBattlefieldID = caster:getBattlefieldID()
    local rovKIBattlefieldIDs = {
        [5] = true, [6] = true, [7] = true, [70] = true, [71] = true,
        [72] = true, [101] = true, [102] = true, [103] = true, [163] = true,
        [194] = true, [195] = true, [196] = true, [517] = true, [518] = true,
        [519] = true, [530] = true, [1091] = true, [1123] = true, [1154] = true,
    }

    if rovKIBattlefieldIDs[casterBattlefieldID] then
        if not caster:hasKeyItem(xi.ki.RHAPSODY_IN_UMBER) then
            return xi.msg.basic.TRUST_NO_CAST_TRUST
        end
    elseif
        xi.battlefield.contents[casterBattlefieldID] and
        not xi.battlefield.contents[casterBattlefieldID].allowTrusts
    then
        return xi.msg.basic.TRUST_NO_CAST_TRUST
    end

    -- [ZENITH MOD] Override RoV key item limits - allow up to MAX_TRUSTS
    if numTrusts >= MAX_TRUSTS then
        caster:messageSystem(xi.msg.system.TRUST_MAXIMUM_NUMBER)
        return -1
    end

    if not xi.trust.checkBattlefieldTrustCount(caster) then
        return xi.msg.basic.TRUST_NO_CAST_TRUST
    end

    return 0
end)

return m
