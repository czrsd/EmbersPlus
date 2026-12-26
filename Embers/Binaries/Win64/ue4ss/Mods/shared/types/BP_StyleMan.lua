---@meta

---@class UBP_StyleMan_C : UObject
---@field ['Ember Instance'] UEmberInstance_C
---@field ActiveStyles TArray<FStyle>
---@field ['Style Updated'] FBP_StyleMan_CStyle Updated
local UBP_StyleMan_C = {}

---@param Slot int32
---@param Color TArray<FLinearColor>
function UBP_StyleMan_C:GetKeyColors(Slot, Color) end
---@param Slot int32
---@param Color TArray<FLinearColor>
function UBP_StyleMan_C:GetNoteColors(Slot, Color) end
---@param Slot int32
UBP_StyleMan_C['Update Style Slot'] = function(self, Slot) end
---@param colors TArray<FLinearColor>
---@param Slot int32
UBP_StyleMan_C['Set Colors'] = function(self, colors, Slot) end
---@param Slot int32
---@param Style FStyle
function UBP_StyleMan_C:DefaultStyle(Slot, Style) end
---@param Arr TArray<FLinearColor>
---@param C__arr TArray<FLinearColor>
function UBP_StyleMan_C:ColorArrGetColorArr(Arr, C__arr) end
---@param Style FStyle
---@param StyleOut FStyle
UBP_StyleMan_C['Fix Color Refs'] = function(self, Style, StyleOut) end
---@param Arr TArray<FLinearColor>
---@param C1 FLinearColor
---@param C2 FLinearColor
function UBP_StyleMan_C:ColorArrGetColors(Arr, C1, C2) end
---@param Slot int32
---@param Keys FKeysSettings
function UBP_StyleMan_C:GetStyleKeys(Slot, Keys) end
---@param Slot int32
---@param Style FStyle
function UBP_StyleMan_C:GetStyle(Slot, Style) end
---@param Slot int32
---@param Style FStyle
function UBP_StyleMan_C:SetStyle(Slot, Style) end
---@param Slot int32
---@param Style FStyle
UBP_StyleMan_C['Style Updated__DelegateSignature'] = function(self, Slot, Style) end


