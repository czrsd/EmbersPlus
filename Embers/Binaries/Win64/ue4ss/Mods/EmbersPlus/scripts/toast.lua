-- Reusable native toast helper using Embers's UW_ToastInfo_C widget.
-- Safe for UE4SS v4.0.0+: executes on game thread, checks :IsValid(), and falls back to console logging.

local UEHelpers = require("UEHelpers")

local M = {}

local TOAST_CLASS_PATH = "/Game/_UI/General/W_ToastInfo.W_ToastInfo_C"
local WBP_LIB_PATH = "/Script/UMG.Default__WidgetBlueprintLibrary"
local TEXT_LIB_PATH = "/Script/Engine.Default__KismetTextLibrary"

local function is_valid(obj)
    if obj == nil then
        return false
    end
    local ok, valid = pcall(function()
        return obj:IsValid()
    end)
    return ok and valid == true
end

local function log_fallback(text, reason)
    print(string.format("[EmbersQoL][Toast] %s%s\n", tostring(text), reason and (" (fallback: " .. reason .. ")") or ""))
end

--- Displays an Embers-styled notification toast on the game thread.
---@param text string
---@param duration number? Optional duration in seconds (default: 2.5)
function M.ShowToast(text, duration)
    local message = tostring(text or "")
    local dur = tonumber(duration) or 2.5

    if type(ExecuteInGameThread) ~= "function" then
        log_fallback(message, "ExecuteInGameThread unavailable")
        return false
    end

    ExecuteInGameThread(function()
        local ok, err = pcall(function()
            local pc = UEHelpers.GetPlayerController()
            if not is_valid(pc) then
                log_fallback(message, "PlayerController not ready")
                return
            end

            local world = pc:GetWorld()
            if not is_valid(world) then
                log_fallback(message, "World not ready")
                return
            end

            local toast_class = StaticFindObject(TOAST_CLASS_PATH)
            if not is_valid(toast_class) then
                log_fallback(message, "W_ToastInfo_C not loaded")
                return
            end

            local toast = nil
            local wbp_lib = StaticFindObject(WBP_LIB_PATH)
            if is_valid(wbp_lib) then
                toast = wbp_lib:Create(world, toast_class, pc)
            end

            if not is_valid(toast) then
                toast = StaticConstructObject(toast_class, pc)
            end

            if not is_valid(toast) then
                log_fallback(message, "Failed to construct W_ToastInfo_C")
                return
            end

            toast.Body = message
            toast.Duration = dur
            toast.Instant = false
            toast:AddToViewport(999)

            -- Also update TextBlock_191 directly in case Construct() already ran.
            local tb = toast.TextBlock_191
            if is_valid(tb) then
                local text_lib = StaticFindObject(TEXT_LIB_PATH)
                if is_valid(text_lib) then
                    tb:SetText(text_lib:Conv_StringToText(message))
                end
            end

            print(string.format("[EmbersQoL][Toast] %s\n", message))
        end)

        if not ok then
            log_fallback(message, tostring(err))
        end
    end)

    return true
end

return M
