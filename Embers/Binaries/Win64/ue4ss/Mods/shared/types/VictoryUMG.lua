---@meta

---@class UJoyColorWheel : UWidget
---@field JoyColor FLinearColor
---@field bSkipAnimationOnConstruction boolean
---@field OnColorChanged FJoyColorWheelOnColorChanged
local UJoyColorWheel = {}

---@param NewColor FLinearColor
---@param SkipAnimation boolean
function UJoyColorWheel:SetColor(NewColor, SkipAnimation) end
function UJoyColorWheel:GetColor() end


