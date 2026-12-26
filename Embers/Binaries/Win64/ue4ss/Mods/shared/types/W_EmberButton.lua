---@meta

---@class UW_EmberButton_C : UUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field DisabledShade UWidgetAnimation
---@field ClickedEffect UWidgetAnimation
---@field PressedAnim UWidgetAnimation
---@field HoveredAnim UWidgetAnimation
---@field Image_Body UImage
---@field Image_CircleEffect UImage
---@field SizeBox_Main USizeBox
---@field TextB UTextBlock
---@field UniformGridPanel_Bodies UUniformGridPanel
---@field UniformGridPanel_Body UCanvasPanel
---@field text FText
---@field ['Font Size'] int32
---@field OneShot boolean
---@field Color FString
---@field color2 FString
---@field Radius float
---@field PaddingPx float
---@field AnimationSpeed float
---@field ['On Clicked'] FW_EmberButton_COn Clicked
---@field ['On Pressed'] FW_EmberButton_COn Pressed
---@field ['On Released'] FW_EmberButton_COn Released
---@field ['On Hovered'] FW_EmberButton_COn Hovered
---@field ['On Unhovered'] FW_EmberButton_COn Unhovered
---@field ['Is Hovered'] boolean
---@field ['Is Pressed'] boolean
---@field Enabled boolean
local UW_EmberButton_C = {}

---@param MyGeometry FGeometry
---@param MouseEvent FPointerEvent
function UW_EmberButton_C:OnMouseMove(MyGeometry, MouseEvent) end
---@param MyGeometry FGeometry
---@param MouseEvent FPointerEvent
function UW_EmberButton_C:OnMouseButtonDown(MyGeometry, MouseEvent) end
---@param MyGeometry FGeometry
---@param MouseEvent FPointerEvent
function UW_EmberButton_C:OnMouseButtonUp(MyGeometry, MouseEvent) end
---@param NewParam FText
UW_EmberButton_C['Set Text'] = function(self, NewParam) end
---@param Enabled boolean
UW_EmberButton_C['Set Enabled'] = function(self, Enabled) end
UW_EmberButton_C['Get Mouse Position on Viewport'] = function(self) end
---@param IsDesignTime boolean
function UW_EmberButton_C:PreConstruct(IsDesignTime) end
function UW_EmberButton_C:Construct() end
---@param MyGeometry FGeometry
---@param InDeltaTime float
function UW_EmberButton_C:Tick(MyGeometry, InDeltaTime) end
function UW_EmberButton_C:BndEvt__Button_Main_K2Node_ComponentBoundEvent_0_OnButtonClickedEvent__DelegateSignature() end
function UW_EmberButton_C:BndEvt__Button_Main_K2Node_ComponentBoundEvent_1_OnButtonPressedEvent__DelegateSignature() end
function UW_EmberButton_C:BndEvt__Button_Main_K2Node_ComponentBoundEvent_2_OnButtonReleasedEvent__DelegateSignature() end
function UW_EmberButton_C:BndEvt__Button_Main_K2Node_ComponentBoundEvent_3_OnButtonHoverEvent__DelegateSignature() end
function UW_EmberButton_C:BndEvt__Button_Main_K2Node_ComponentBoundEvent_4_OnButtonHoverEvent__DelegateSignature() end
UW_EmberButton_C['On Clicked_Event'] = function(self) end
UW_EmberButton_C['On Pressed_Event'] = function(self) end
UW_EmberButton_C['On Released_Event'] = function(self) end
UW_EmberButton_C['On Hovered_Event'] = function(self) end
UW_EmberButton_C['On Unhovered_Event'] = function(self) end
---@param MyGeometry FGeometry
---@param MouseEvent FPointerEvent
function UW_EmberButton_C:OnMouseEnter(MyGeometry, MouseEvent) end
---@param MouseEvent FPointerEvent
function UW_EmberButton_C:OnMouseLeave(MouseEvent) end
---@param EntryPoint int32
function UW_EmberButton_C:ExecuteUbergraph_W_EmberButton(EntryPoint) end
UW_EmberButton_C['On Unhovered__DelegateSignature'] = function(self) end
UW_EmberButton_C['On Hovered__DelegateSignature'] = function(self) end
UW_EmberButton_C['On Released__DelegateSignature'] = function(self) end
UW_EmberButton_C['On Pressed__DelegateSignature'] = function(self) end
UW_EmberButton_C['On Clicked__DelegateSignature'] = function(self) end


