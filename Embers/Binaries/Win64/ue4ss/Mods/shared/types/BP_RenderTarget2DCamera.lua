---@meta

---@class ABP_RenderTarget2DCamera_C : ACameraActor
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Plane UStaticMeshComponent
local ABP_RenderTarget2DCamera_C = {}

function ABP_RenderTarget2DCamera_C:ReceiveBeginPlay() end
---@param EntryPoint int32
function ABP_RenderTarget2DCamera_C:ExecuteUbergraph_BP_RenderTarget2DCamera(EntryPoint) end


