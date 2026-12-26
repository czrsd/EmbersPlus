---@meta

---@class UW_BoolListy_C : UUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field CanvasPanel_Root UCanvasPanel
---@field SuperButton UButton
---@field TextBlock_Label UTextBlock
---@field W_ToggleButton UW_ToggleButton_C
---@field Clicked FW_BoolListy_CClicked
---@field Label FString
---@field Checked boolean
---@field Tier EBuildTier::Type
---@field CheckOnly boolean
---@field Extra FW_BoolListy_CExtra
---@field Property TFieldPath<FProperty>
---@field Nonbool boolean
local UW_BoolListy_C = {}

function UW_BoolListy_C:Get_CanvasPanel_Root_ToolTipWidget_0() end
---@param Checked boolean
UW_BoolListy_C['Set Checked'] = function(self, Checked) end
function UW_BoolListy_C:BndEvt__SuperButton_K2Node_ComponentBoundEvent_1_OnButtonClickedEvent__DelegateSignature() end
---@param bEnabled boolean
function UW_BoolListy_C:BoxClicked(bEnabled) end
function UW_BoolListy_C:Construct() end
---@param IsDesignTime boolean
function UW_BoolListy_C:PreConstruct(IsDesignTime) end
---@param EntryPoint int32
function UW_BoolListy_C:ExecuteUbergraph_W_BoolListy(EntryPoint) end
function UW_BoolListy_C:Extra__DelegateSignature() end
---@param Checked boolean
function UW_BoolListy_C:Clicked__DelegateSignature(Checked) end


