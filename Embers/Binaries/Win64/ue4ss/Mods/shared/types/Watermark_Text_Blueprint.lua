---@meta

---@class AWatermark_Text_Blueprint_C : AActor
---@field UberGraphFrame FPointerToUberGraphFrame
---@field StaticMesh UStaticMeshComponent
---@field NewTextRenderComponent UTextRenderComponent
---@field Scene USceneComponent
local AWatermark_Text_Blueprint_C = {}

---@param DeltaSeconds float
function AWatermark_Text_Blueprint_C:ReceiveTick(DeltaSeconds) end
---@param EntryPoint int32
function AWatermark_Text_Blueprint_C:ExecuteUbergraph_Watermark_Text_Blueprint(EntryPoint) end


