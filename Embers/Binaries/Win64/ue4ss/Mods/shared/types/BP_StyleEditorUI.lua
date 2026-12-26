---@meta

---@class ABP_StyleEditorUI_C : AActor
---@field UberGraphFrame FPointerToUberGraphFrame
---@field DefaultSceneRoot USceneComponent
---@field ['Container Widget'] UW_ContainerAbovePiano_C
local ABP_StyleEditorUI_C = {}

---@param Style FString
---@param Set FString
ABP_StyleEditorUI_C['Open Style'] = function(self, Style, Set) end
function ABP_StyleEditorUI_C:ReceiveBeginPlay() end
---@param EntryPoint int32
function ABP_StyleEditorUI_C:ExecuteUbergraph_BP_StyleEditorUI(EntryPoint) end


