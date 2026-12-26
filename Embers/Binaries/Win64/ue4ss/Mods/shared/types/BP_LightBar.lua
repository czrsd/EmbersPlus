---@meta

---@class ABP_LightBar_C : AActor
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Haze1 UStaticMeshComponent
---@field Haze UStaticMeshComponent
---@field Bar UStaticMeshComponent
---@field DefaultSceneRoot USceneComponent
local ABP_LightBar_C = {}

---@param Color FLinearColor
function ABP_LightBar_C:SetColor(Color) end
function ABP_LightBar_C:ReceiveBeginPlay() end
---@param EntryPoint int32
function ABP_LightBar_C:ExecuteUbergraph_BP_LightBar(EntryPoint) end


