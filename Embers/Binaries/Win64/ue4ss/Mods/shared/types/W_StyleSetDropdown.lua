---@meta

---@class UW_StyleSetDropdown_C : UUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field StyleHover UWidgetAnimation
---@field Button_NewStyle UButton
---@field Button_NewStyleGrid UButton
---@field Button_StyleSetHeaderHover UButton
---@field ExpandableArea_Main UExpandableArea
---@field Image_39 UImage
---@field Image_110 UImage
---@field SizeBox_NewStyleButtonGrid USizeBox
---@field TextBlock_StyleCount UTextBlock
---@field TextBlock_StyleCountLabel UTextBlock
---@field TextBlock_StyleSetName UTextBlock
---@field VerticalBox_BodyList UVerticalBox
---@field VerticalBox_DropBody UVerticalBox
---@field VerticalBox_Styles UVerticalBox
---@field WrapBox_StylesGrid UWrapBox
---@field StyleSet FStyleSet
---@field Hovered FW_StyleSetDropdown_CHovered
---@field Unhovered FW_StyleSetDropdown_CUnhovered
---@field ListView boolean
---@field ['Style Clicked'] FW_StyleSetDropdown_CStyle Clicked
---@field StateChanged FW_StyleSetDropdown_CStateChanged
local UW_StyleSetDropdown_C = {}

---@param IsDesignTime boolean
function UW_StyleSetDropdown_C:PreConstruct(IsDesignTime) end
---@param Area UExpandableArea
---@param bIsExpanded boolean
function UW_StyleSetDropdown_C:BndEvt__ExpandableArea_34_K2Node_ComponentBoundEvent_0_OnExpandableAreaExpansionChanged__DelegateSignature(Area, bIsExpanded) end
---@param Style FString
---@param Set FString
UW_StyleSetDropdown_C['List Style Hovered Event'] = function(self, Style, Set) end
---@param Style FString
---@param Set FString
UW_StyleSetDropdown_C['List Style Unhovered Event'] = function(self, Style, Set) end
function UW_StyleSetDropdown_C:BndEvt__Button_StyleSetHeaderHover_K2Node_ComponentBoundEvent_1_OnButtonHoverEvent__DelegateSignature() end
function UW_StyleSetDropdown_C:BndEvt__Button_StyleSetHeaderHover_K2Node_ComponentBoundEvent_2_OnButtonHoverEvent__DelegateSignature() end
function UW_StyleSetDropdown_C:BndEvt__Button_StyleSetHeaderHover_K2Node_ComponentBoundEvent_3_OnButtonClickedEvent__DelegateSignature() end
---@param Style FString
---@param Set FString
UW_StyleSetDropdown_C['Grid Hovered Event'] = function(self, Style, Set) end
---@param Style FString
---@param Set FString
UW_StyleSetDropdown_C['Grid Unhovered Event'] = function(self, Style, Set) end
---@param Style FStyle
---@param Set FString
UW_StyleSetDropdown_C['Grid Style Clicked'] = function(self, Style, Set) end
function UW_StyleSetDropdown_C:BndEvt__Button_NewStyleGrid_K2Node_ComponentBoundEvent_4_OnButtonHoverEvent__DelegateSignature() end
function UW_StyleSetDropdown_C:BndEvt__Button_NewStyleGrid_K2Node_ComponentBoundEvent_6_OnButtonHoverEvent__DelegateSignature() end
function UW_StyleSetDropdown_C:BndEvt__Button_NewStyleGrid_K2Node_ComponentBoundEvent_7_OnButtonClickedEvent__DelegateSignature() end
---@param New_name FString
UW_StyleSetDropdown_C['New Rename Confirmed'] = function(self, New_name) end
---@param EntryPoint int32
function UW_StyleSetDropdown_C:ExecuteUbergraph_W_StyleSetDropdown(EntryPoint) end
function UW_StyleSetDropdown_C:StateChanged__DelegateSignature() end
---@param Style FStyle
---@param Set FString
UW_StyleSetDropdown_C['Style Clicked__DelegateSignature'] = function(self, Style, Set) end
---@param Style FString
---@param Set FString
function UW_StyleSetDropdown_C:Unhovered__DelegateSignature(Style, Set) end
---@param Style FString
---@param Set FString
function UW_StyleSetDropdown_C:Hovered__DelegateSignature(Style, Set) end


