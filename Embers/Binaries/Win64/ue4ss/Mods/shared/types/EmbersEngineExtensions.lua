---@meta

---@class UEmbersEngineExtensions : UBlueprintFunctionLibrary
local UEmbersEngineExtensions = {}

---@param InKey FKey
---@param InEvent EInputEvent
function UEmbersEngineExtensions:ViewportInputKey(InKey, InEvent) end
---@param WorldContextObject UObject
---@param WorldTimeSeconds float
function UEmbersEngineExtensions:SetWorldTime(WorldContextObject, WorldTimeSeconds) end
---@param Component UActorComponent
function UEmbersEngineExtensions:MarkRenderStateDirty(Component) end
function UEmbersEngineExtensions:GetLatestCommitHash() end
---@param ISM UInstancedStaticMeshComponent
---@param InstanceIndex int32
---@param CustomDataIndex int32
function UEmbersEngineExtensions:GetCustomDataValue(ISM, InstanceIndex, CustomDataIndex) end
---@param Camera UCameraComponent
---@param Distance float
function UEmbersEngineExtensions:GetCameraXYBounds(Camera, Distance) end


