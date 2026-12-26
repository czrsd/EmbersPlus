---@meta

---@class UStylesetSelector_C : UUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field FadeOut UWidgetAnimation
---@field InAnim UWidgetAnimation
---@field OutAnim UWidgetAnimation
---@field RefreshAnim UWidgetAnimation
---@field Button_ClickOut UButton
---@field Button_Close UButton
---@field Button_NewStyleGrid UButton
---@field Button_NewStyleSet UButton
---@field Button_Refresh UButton
---@field CanvasPanel_LeftBar UCanvasPanel
---@field CanvasPanel_Screen UCanvasPanel
---@field Image UImage
---@field Image_30 UImage
---@field Image_39 UImage
---@field Image_58 UImage
---@field Image_82 UImage
---@field Image_109 UImage
---@field Image_Shadow UImage
---@field SizeBox_NewStyleButtonGrid USizeBox
---@field Spacer_85 USpacer
---@field VerticalBox_Styles UVerticalBox
---@field VerticalBox_StyleSets UVerticalBox
---@field W_EmberButton UW_EmberButton_C
---@field WrapBox_StylesGrid UWrapBox
---@field StyleSets TArray<FStyleSet>
---@field ['Current Hover'] FString
---@field RefreshList FStylesetSelector_CRefreshList
---@field ['Last Frame Hover'] FString
---@field Operation EStyleOperation::Type
---@field ['Style Selected'] FStylesetSelector_CStyle Selected
---@field ['List View'] boolean
local UStylesetSelector_C = {}

function UStylesetSelector_C:GetToolTipWidget_0() end
UStylesetSelector_C['Reset Default Group'] = function(self) end
---@param Style FString
---@param Set FString
---@param Widget UW_StyleAndSetContextMenu_C
UStylesetSelector_C['Open Context Menu'] = function(self, Style, Set, Widget) end
function UStylesetSelector_C:Finished_5992052745BBBC03F1A459A14E3FEE25() end
function UStylesetSelector_C:Finished_5992052745BBBC03F1A459A1ABB6EEE4() end
---@param IsDesignTime boolean
function UStylesetSelector_C:PreConstruct(IsDesignTime) end
function UStylesetSelector_C:Construct() end
---@param MyGeometry FGeometry
---@param InDeltaTime float
function UStylesetSelector_C:Tick(MyGeometry, InDeltaTime) end
function UStylesetSelector_C:RefreshList_Event() end
---@param Style FString
---@param Set FString
UStylesetSelector_C['Style Hovered Event'] = function(self, Style, Set) end
---@param Style FString
---@param Set FString
UStylesetSelector_C['Styleset Hovered Event'] = function(self, Style, Set) end
---@param Style FString
---@param Set FString
UStylesetSelector_C['Styleset Unhovered Event'] = function(self, Style, Set) end
---@param Style FString
---@param Set FString
UStylesetSelector_C['Style Unhovered Event'] = function(self, Style, Set) end
---@param Style FString
---@param Set FString
function UStylesetSelector_C:CustomEvent(Style, Set) end
---@param Style FString
---@param Set FString
function UStylesetSelector_C:CustomEvent_1(Style, Set) end
---@param Style FStyle
---@param Set FString
UStylesetSelector_C['StyleSet Style Clicked'] = function(self, Style, Set) end
---@param Style FStyle
---@param Set FString
UStylesetSelector_C['Root Style Clicked'] = function(self, Style, Set) end
function UStylesetSelector_C:ContextMenuEditEvent() end
function UStylesetSelector_C:BndEvt__Button_Refresh_K2Node_ComponentBoundEvent_0_OnButtonClickedEvent__DelegateSignature() end
function UStylesetSelector_C:StyleClosedEvent() end
---@param Style FStyle
---@param Set FString
UStylesetSelector_C['Edit Clicked Event'] = function(self, Style, Set) end
---@param Style FStyle
---@param Set FString
UStylesetSelector_C['Select Style Event'] = function(self, Style, Set) end
---@param Style FString
---@param Set FString
function UStylesetSelector_C:CustomEvent_2(Style, Set) end
---@param Style FString
---@param Set FString
function UStylesetSelector_C:CustomEvent_3(Style, Set) end
---@param Style FStyle
---@param Set FString
function UStylesetSelector_C:CustomEvent_4(Style, Set) end
function UStylesetSelector_C:StyleSetEdited() end
function UStylesetSelector_C:BndEvt__Button_NewStyleGrid_K2Node_ComponentBoundEvent_2_OnButtonClickedEvent__DelegateSignature() end
---@param New_name FString
UStylesetSelector_C['New Rename Confirmed'] = function(self, New_name) end
function UStylesetSelector_C:BndEvt__Button_NewStyleSet_K2Node_ComponentBoundEvent_3_OnButtonClickedEvent__DelegateSignature() end
function UStylesetSelector_C:BndEvt__Button_DefaultInstanceButton_K2Node_ComponentBoundEvent_4_OnButtonClickedEvent__DelegateSignature() end
function UStylesetSelector_C:BndEvt__Button_ClickOut_K2Node_ComponentBoundEvent_5_OnButtonClickedEvent__DelegateSignature() end
UStylesetSelector_C['BndEvt__W_EmberButton_K2Node_ComponentBoundEvent_6_On Clicked__DelegateSignature'] = function(self) end
---@param New_name FString
function UStylesetSelector_C:CustomEvent_5(New_name) end
---@param EntryPoint int32
function UStylesetSelector_C:ExecuteUbergraph_StylesetSelector(EntryPoint) end
---@param Style FStyle
---@param Set FString
UStylesetSelector_C['Style Selected__DelegateSignature'] = function(self, Style, Set) end
function UStylesetSelector_C:RefreshList__DelegateSignature() end


