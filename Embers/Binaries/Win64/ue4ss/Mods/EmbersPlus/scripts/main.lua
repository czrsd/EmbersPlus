local Toast = require("toast")

local TARGET_TIER = 3
local hooksRegistered = false

local function applyTier(reason)
    local inst = FindFirstOf("EmberInstance_C")
    if inst and inst:IsValid() then
        local prev = inst.BuildTier
        inst.BuildTier = TARGET_TIER
		Toast.ShowToast("EmbersTierUnlock: Premium Unlocked", 4.0)
        print(string.format("[EmbersTierUnlock] (%s) BuildTier: %s -> %s\n", reason, tostring(prev), tostring(inst.BuildTier)))
        return true
    end
    return false
end

local function tryRegisterHooks()
    if hooksRegistered then return end

    local ok, err = pcall(function()
        RegisterHook("/Game/_Classes/EmberInstance.EmberInstance_C:Discord Tier Update", function(self, TierParam)
            ExecuteInGameThread(function()
                applyTier("Discord Tier Update hook")
            end)
        end)
    end)

    if ok then
        hooksRegistered = true
        print("[EmbersTierUnlock] Hooked EmberInstance_C:Discord Tier Update\n")
    else
        print("[EmbersTierUnlock] Hook path not matched yet (will still apply via loop/F8): " .. tostring(err) .. "\n")
    end
end

local applied = false

LoopAsync(500, function()
    if applied then return true end
    ExecuteInGameThread(function()
        if not applied and applyTier("startup") then
            tryRegisterHooks()
            applied = true
        end
    end)
    return false
end)

RegisterKeyBind(Key.F8, function()
    ExecuteInGameThread(function()
        if not applyTier("F8 hotkey") then
            print("[EmbersTierUnlock] EmberInstance_C not found yet.\n")
        end
    end)
end)

print("[EmbersTierUnlock] Loaded. Press F8 to check/apply BuildTier.\n")