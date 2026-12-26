---@meta

---@class UW_StyleButton_C : UUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Button_32 UButton
---@field Image_Tab UImage
---@field Image_Thumb UImage
---@field TextBlock_StyleName UTextBlock
---@field Clicked FW_StyleButton_CClicked
---@field Style FStyle
---@field ['In StyleSet'] FString
---@field Tab boolean
---@field Hovered FW_StyleButton_CHovered
---@field Unhovered FW_StyleButton_CUnhovered
local UW_StyleButton_C = {}

---@param IsDesignTime boolean
function UW_StyleButton_C:PreConstruct(IsDesignTime) end
function UW_StyleButton_C:BndEvt__Button_32_K2Node_ComponentBoundEvent_0_OnButtonClickedEvent__DelegateSignature() end
function UW_StyleButton_C:BndEvt__Button_32_K2Node_ComponentBoundEvent_1_OnButtonHoverEvent__DelegateSignature() end
function UW_StyleButton_C:BndEvt__Button_32_K2Node_ComponentBoundEvent_2_OnButtonHoverEvent__DelegateSignature() end
---@param EntryPoint int32
function UW_StyleButton_C:ExecuteUbergraph_W_StyleButton(EntryPoint) end
---@param Style FString
---@param Set FString
function UW_StyleButton_C:Unhovered__DelegateSignature(Style, Set) end
---@param Style FString
---@param Set FString
function UW_StyleButton_C:Hovered__DelegateSignature(Style, Set) end
---@param Style FStyle
---@param Set FString
function UW_StyleButton_C:Clicked__DelegateSignature(Style, Set) end


