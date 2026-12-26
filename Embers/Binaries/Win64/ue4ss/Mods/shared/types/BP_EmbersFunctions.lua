---@meta

---@class UBP_EmbersFunctions_C : UBlueprintFunctionLibrary
local UBP_EmbersFunctions_C = {}

---@param Name FString
---@param Output boolean
---@param __WorldContext UObject
---@param Port uint8
---@param Found boolean
UBP_EmbersFunctions_C['Get MIDI Port by name'] = function(self, Name, Output, __WorldContext, Port, Found) end
---@param inString FString
---@param __WorldContext UObject
---@param OutPreset Preset
function UBP_EmbersFunctions_C:PresetFromString(inString, __WorldContext, OutPreset) end
---@param __WorldContext UObject
---@param Widget UUpgradeWidget_C
UBP_EmbersFunctions_C['Open Upgrade Widget'] = function(self, __WorldContext, Widget) end
---@param Slot int32
---@param __WorldContext UObject
---@param NoteMat UMaterialInstanceDynamic
function UBP_EmbersFunctions_C:GetNoteMat(Slot, __WorldContext, NoteMat) end
---@param __WorldContext UObject
---@param EmberInstance UEmberInstance_C
function UBP_EmbersFunctions_C:EmberInstance(__WorldContext, EmberInstance) end
---@param Note uint8
---@param __WorldContext UObject
---@param YPos float
UBP_EmbersFunctions_C['Note Index To Y Pos'] = function(self, Note, __WorldContext, YPos) end


