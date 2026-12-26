---@meta

---@class UUI_RenderMenu_C : UUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field popup UWidgetAnimation
---@field Button_Cancel UW_EmberButton_C
---@field Button_ClickOut UButton
---@field Button_Close UButton
---@field Button_SelectFile UW_EmberButton_C
---@field Button_StartRender UW_EmberButton_C
---@field ComboBoxResolution UComboBoxString
---@field ComboBoxSoundfont UComboBoxString
---@field ComboBoxString_h264speed UComboBoxString
---@field ExpandableArea_81 UExpandableArea
---@field PathText UTextBlock
---@field SpinBox_Quality USpinBox
---@field SpinBox_ResolutionX USpinBox
---@field SpinBox_ResolutionY USpinBox
---@field SpinBox_SamplesPerPixel USpinBox
---@field OnBeginExit FUI_RenderMenu_COnBeginExit
---@field SoundfontEditLock boolean
---@field OldOption FString
---@field SoundfontFullPath FString
local UUI_RenderMenu_C = {}

---@param MyGeometry FGeometry
---@param InKeyEvent FKeyEvent
function UUI_RenderMenu_C:OnKeyDown(MyGeometry, InKeyEvent) end
---@param SelectedItem FString
---@param SelectionType ESelectInfo::Type
function UUI_RenderMenu_C:BndEvt__ComboBoxSoundfont_K2Node_ComponentBoundEvent_0_OnSelectionChangedEvent__DelegateSignature(SelectedItem, SelectionType) end
function UUI_RenderMenu_C:BndEvt__ComboBoxSoundfont_K2Node_ComponentBoundEvent_1_OnOpeningEvent__DelegateSignature() end
---@param Path FString
function UUI_RenderMenu_C:NewSoundfontFileEvent(Path) end
---@param IsDesignTime boolean
function UUI_RenderMenu_C:PreConstruct(IsDesignTime) end
function UUI_RenderMenu_C:Construct() end
---@param MyGeometry FGeometry
---@param InDeltaTime float
function UUI_RenderMenu_C:Tick(MyGeometry, InDeltaTime) end
UUI_RenderMenu_C['BndEvt__Button_SelectFile_K2Node_ComponentBoundEvent_0_On Clicked__DelegateSignature'] = function(self) end
UUI_RenderMenu_C['BndEvt__Button_StartRender_K2Node_ComponentBoundEvent_2_On Clicked__DelegateSignature'] = function(self) end
function UUI_RenderMenu_C:BndEvt__Button_ClickOut_K2Node_ComponentBoundEvent_3_OnButtonClickedEvent__DelegateSignature() end
function UUI_RenderMenu_C:BndEvt__Button_Close_K2Node_ComponentBoundEvent_1_OnButtonClickedEvent__DelegateSignature() end
---@param Path FString
UUI_RenderMenu_C['On File Selected Event'] = function(self, Path) end
function UUI_RenderMenu_C:OnBeginExit_Event() end
---@param SelectedItem FString
---@param SelectionType ESelectInfo::Type
function UUI_RenderMenu_C:BndEvt__ComboBoxResolution_K2Node_ComponentBoundEvent_4_OnSelectionChangedEvent__DelegateSignature(SelectedItem, SelectionType) end
UUI_RenderMenu_C['BndEvt__Button_Cancel_K2Node_ComponentBoundEvent_2_On Clicked__DelegateSignature'] = function(self) end
---@param EntryPoint int32
function UUI_RenderMenu_C:ExecuteUbergraph_UI_RenderMenu(EntryPoint) end
function UUI_RenderMenu_C:OnBeginExit__DelegateSignature() end


