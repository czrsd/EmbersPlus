---@meta

---@class UW_StyleButtonGrid_C : UUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Defocus UWidgetAnimation
---@field Focus UWidgetAnimation
---@field TextFail UWidgetAnimation
---@field TextSuccess UWidgetAnimation
---@field Button_32 UButton
---@field EditableTextBox_StyleName UEditableTextBox
---@field Image_52 UImage
---@field Image_Thumb UImage
---@field SizeBox_ImageThumb USizeBox
---@field SizeBox_Root USizeBox
---@field SizeBox_Text USizeBox
---@field Clicked FW_StyleButtonGrid_CClicked
---@field Style FStyle
---@field ['In StyleSet'] FString
---@field Tab boolean
---@field Hovered FW_StyleButtonGrid_CHovered
---@field Unhovered FW_StyleButtonGrid_CUnhovered
---@field Width float
---@field LerpFocus FW_StyleButtonGrid_CLerpFocus
local UW_StyleButtonGrid_C = {}

---@param Focus boolean
function UW_StyleButtonGrid_C:FocusThumb(Focus) end
---@param IsDesignTime boolean
function UW_StyleButtonGrid_C:PreConstruct(IsDesignTime) end
function UW_StyleButtonGrid_C:Construct() end
function UW_StyleButtonGrid_C:BndEvt__Button_32_K2Node_ComponentBoundEvent_0_OnButtonClickedEvent__DelegateSignature() end
function UW_StyleButtonGrid_C:BndEvt__Button_32_K2Node_ComponentBoundEvent_1_OnButtonHoverEvent__DelegateSignature() end
function UW_StyleButtonGrid_C:BndEvt__Button_32_K2Node_ComponentBoundEvent_2_OnButtonHoverEvent__DelegateSignature() end
---@param text FText
---@param CommitMethod ETextCommit::Type
function UW_StyleButtonGrid_C:BndEvt__EditableTextBox_StyleName_K2Node_ComponentBoundEvent_3_OnEditableTextBoxCommittedEvent__DelegateSignature(text, CommitMethod) end
---@param Focused boolean
function UW_StyleButtonGrid_C:LerpFocus_Event(Focused) end
function UW_StyleButtonGrid_C:LerpFocus_EventTime() end
---@param EntryPoint int32
function UW_StyleButtonGrid_C:ExecuteUbergraph_W_StyleButtonGrid(EntryPoint) end
---@param Focused boolean
function UW_StyleButtonGrid_C:LerpFocus__DelegateSignature(Focused) end
---@param Style FString
---@param Set FString
function UW_StyleButtonGrid_C:Unhovered__DelegateSignature(Style, Set) end
---@param Style FString
---@param Set FString
function UW_StyleButtonGrid_C:Hovered__DelegateSignature(Style, Set) end
---@param Style FStyle
---@param Set FString
function UW_StyleButtonGrid_C:Clicked__DelegateSignature(Style, Set) end


