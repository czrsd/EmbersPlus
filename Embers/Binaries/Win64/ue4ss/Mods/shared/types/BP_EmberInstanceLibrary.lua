---@meta

---@class UBP_EmberInstanceLibrary_C : UBlueprintFunctionLibrary
local UBP_EmberInstanceLibrary_C = {}

---@param __WorldContext UObject
---@param live_play boolean
function UBP_EmberInstanceLibrary_C:IsLivePlay(__WorldContext, live_play) end
---@param Mesh UMeshComponent
---@param __WorldContext UObject
---@param Mat UMaterialInstanceDynamic
function UBP_EmberInstanceLibrary_C:GetMaterialDynamic(Mesh, __WorldContext, Mat) end
---@param __WorldContext UObject
---@param Speed float
UBP_EmberInstanceLibrary_C['Unsigned Note Speed'] = function(self, __WorldContext, Speed) end
---@param __WorldContext UObject
---@param Speed float
function UBP_EmberInstanceLibrary_C:SignedNoteSpeed(__WorldContext, Speed) end
---@param __WorldContext UObject
---@param Tier EBuildTier::Type
function UBP_EmberInstanceLibrary_C:GetBuildTier(__WorldContext, Tier) end
---@param __WorldContext UObject
---@param EmberInstance UEmberInstance_C
UBP_EmberInstanceLibrary_C['Ember Instance'] = function(self, __WorldContext, EmberInstance) end
---@param Slot int32
---@param __WorldContext UObject
---@param color1 FLinearColor
---@param color2 FLinearColor
function UBP_EmberInstanceLibrary_C:GetNoteColors(Slot, __WorldContext, color1, color2) end


