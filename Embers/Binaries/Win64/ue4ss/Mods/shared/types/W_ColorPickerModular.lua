---@meta

---@class UW_ColorPickerModular_C : UUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field AnimCloseEarly UWidgetAnimation
---@field AnimClose UWidgetAnimation
---@field AnimOpen UWidgetAnimation
---@field Button_ClickOut UButton
---@field Button_Confirm UButton
---@field Button_ResetColor UButton
---@field CanvasPanel_MenuBody UCanvasPanel
---@field CanvasPanel_SelectorArea UCanvasPanel
---@field EditableTextBox_Hex UEditableTextBox
---@field Image_61 UImage
---@field Image_ConfirmColorCircle UImage
---@field Image_ResetColorCircle UImage
---@field Image_SelectorOutline UImage
---@field Image_SelectorOverlay UImage
---@field Image_SquareColorPrev UImage
---@field SizeBox_SquareColorPrev USizeBox
---@field Slider_Hue USlider
---@field SpinBox_1 USpinBox
---@field SpinBox_2 USpinBox
---@field SpinBox_3 USpinBox
---@field UniformGridPanel_SelectorContainer UUniformGridPanel
---@field VerticalBox_MainBody UVerticalBox
---@field ['Color Update'] FW_ColorPickerModular_CColor Update
---@field ['Initial Color'] FLinearColor
---@field ['Working Color'] FLinearColor
---@field ['Working SV'] FVector2D
---@field ['Working HSV'] FLinearColor
---@field IgnoreValueChanges int32
---@field bBlockUpdateEvent boolean
---@field bWasSquareHovered boolean
---@field SliderLastValue float
---@field LastRealTime FString
---@field Alpha float
---@field ['Color Commit'] FW_ColorPickerModular_CColor Commit
---@field TruthColor FLinearColor
---@field HexColorCache TMap<FString, FLinearColor>
---@field ClickActive boolean
local UW_ColorPickerModular_C = {}

---@param MyGeometry FGeometry
---@param MouseEvent FPointerEvent
function UW_ColorPickerModular_C:OnMouseButtonUp(MyGeometry, MouseEvent) end
---@param MyGeometry FGeometry
---@param MouseEvent FPointerEvent
function UW_ColorPickerModular_C:OnMouseButtonDown(MyGeometry, MouseEvent) end
function UW_ColorPickerModular_C:Finished_69AA33A0448B5F73422EB38E1013CC0B() end
function UW_ColorPickerModular_C:Finished_69AA33A0448B5F73422EB38E4B92F7C7() end
---@param IsDesignTime boolean
function UW_ColorPickerModular_C:PreConstruct(IsDesignTime) end
function UW_ColorPickerModular_C:Construct() end
---@param MyGeometry FGeometry
---@param InDeltaTime float
function UW_ColorPickerModular_C:Tick(MyGeometry, InDeltaTime) end
function UW_ColorPickerModular_C:BndEvt__Button_ClickOut_K2Node_ComponentBoundEvent_0_OnButtonPressedEvent__DelegateSignature() end
---@param Value float
function UW_ColorPickerModular_C:BndEvt__Slider_265_K2Node_ComponentBoundEvent_5_OnFloatValueChangedEvent__DelegateSignature(Value) end
---@param InValue float
function UW_ColorPickerModular_C:BndEvt__SpinBox_1_K2Node_ComponentBoundEvent_6_OnSpinBoxValueChangedEvent__DelegateSignature(InValue) end
---@param InValue float
function UW_ColorPickerModular_C:BndEvt__SpinBox_2_K2Node_ComponentBoundEvent_7_OnSpinBoxValueChangedEvent__DelegateSignature(InValue) end
---@param InValue float
function UW_ColorPickerModular_C:BndEvt__SpinBox_3_K2Node_ComponentBoundEvent_8_OnSpinBoxValueChangedEvent__DelegateSignature(InValue) end
---@param text FText
---@param CommitMethod ETextCommit::Type
function UW_ColorPickerModular_C:BndEvt__EditableTextBox_Hex_K2Node_ComponentBoundEvent_9_OnEditableTextBoxCommittedEvent__DelegateSignature(text, CommitMethod) end
function UW_ColorPickerModular_C:BndEvt__Button_ResetColor_K2Node_ComponentBoundEvent_10_OnButtonClickedEvent__DelegateSignature() end
function UW_ColorPickerModular_C:BndEvt__Button_Confirm_K2Node_ComponentBoundEvent_11_OnButtonClickedEvent__DelegateSignature() end
---@param EntryPoint int32
function UW_ColorPickerModular_C:ExecuteUbergraph_W_ColorPickerModular(EntryPoint) end
---@param SRGB FLinearColor
---@param Linear FLinearColor
UW_ColorPickerModular_C['Color Commit__DelegateSignature'] = function(self, SRGB, Linear) end
---@param SRGB FLinearColor
---@param Linear FLinearColor
UW_ColorPickerModular_C['Color Update__DelegateSignature'] = function(self, SRGB, Linear) end


