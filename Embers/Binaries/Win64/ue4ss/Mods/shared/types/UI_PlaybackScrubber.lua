---@meta

---@class UUI_PlaybackScrubber_C : UUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field PlayPauseIconTransition UWidgetAnimation
---@field Unpeek UWidgetAnimation
---@field CanvasPanel_Visible UCanvasPanel
---@field Image UImage
---@field Image_1 UImage
---@field Image_72 UImage
---@field Image_Circle UImage
---@field PanelBorder UBorder
---@field PeekBorder UBorder
---@field PlayerControlBackward UButton
---@field PlayerControlForward UButton
---@field PlayerControlPlay UButton
---@field ProgressBar_573 UProgressBar
---@field Slider_212 USlider
---@field Text_CurrentTime UTextBlock
---@field Text_TotalTime UTextBlock
---@field TextTitle UTextBlock
---@field W_DropShadow UW_DropShadow_C
---@field W_EmberButton_95 UW_EmberButton_C
---@field TotalDuration float
---@field PlaySliderCapturingMouse boolean
---@field OnMouseMovedInZone FUI_PlaybackScrubber_COnMouseMovedInZone
---@field OnShowEvent FUI_PlaybackScrubber_COnShowEvent
---@field OnHideEvent FUI_PlaybackScrubber_COnHideEvent
---@field bIsOpen boolean
---@field OnBindSlider FUI_PlaybackScrubber_COnBindSlider
---@field ManuallyPaused boolean
---@field PausedTime float
local UUI_PlaybackScrubber_C = {}

---@param Seconds float
UUI_PlaybackScrubber_C['Get Delay'] = function(self, Seconds) end
UUI_PlaybackScrubber_C['Turn Off All Notes'] = function(self) end
---@param Slider USlider
UUI_PlaybackScrubber_C['Bind Slider'] = function(self, Slider) end
---@param MyGeometry FGeometry
---@param MouseEvent FPointerEvent
function UUI_PlaybackScrubber_C:On_PeekBorder_MouseMove_0(MyGeometry, MouseEvent) end
---@param IsDesignTime boolean
function UUI_PlaybackScrubber_C:PreConstruct(IsDesignTime) end
function UUI_PlaybackScrubber_C:Construct() end
---@param MyGeometry FGeometry
---@param InDeltaTime float
function UUI_PlaybackScrubber_C:Tick(MyGeometry, InDeltaTime) end
---@param Value float
function UUI_PlaybackScrubber_C:BndEvt__Slider_212_K2Node_ComponentBoundEvent_0_OnFloatValueChangedEvent__DelegateSignature(Value) end
function UUI_PlaybackScrubber_C:BndEvt__Slider_212_K2Node_ComponentBoundEvent_1_OnMouseCaptureBeginEvent__DelegateSignature() end
function UUI_PlaybackScrubber_C:BndEvt__Slider_212_K2Node_ComponentBoundEvent_2_OnMouseCaptureEndEvent__DelegateSignature() end
UUI_PlaybackScrubber_C['Mouse Moved in Zone'] = function(self) end
UUI_PlaybackScrubber_C['BndEvt__W_EmberButton_95_K2Node_ComponentBoundEvent_3_On Clicked__DelegateSignature'] = function(self) end
function UUI_PlaybackScrubber_C:ShowEvent() end
function UUI_PlaybackScrubber_C:HideEvent() end
---@param Slider USlider
function UUI_PlaybackScrubber_C:OnBindSlider_Event(Slider) end
---@param Value float
function UUI_PlaybackScrubber_C:CustomEvent_0(Value) end
function UUI_PlaybackScrubber_C:BndEvt__PlayerControlBackward_K2Node_ComponentBoundEvent_4_OnButtonClickedEvent__DelegateSignature() end
function UUI_PlaybackScrubber_C:BndEvt__PlayerControlForward_K2Node_ComponentBoundEvent_5_OnButtonClickedEvent__DelegateSignature() end
function UUI_PlaybackScrubber_C:BndEvt__PlayerControlPlay_K2Node_ComponentBoundEvent_6_OnButtonClickedEvent__DelegateSignature() end
---@param EntryPoint int32
function UUI_PlaybackScrubber_C:ExecuteUbergraph_UI_PlaybackScrubber(EntryPoint) end
---@param Slider USlider
function UUI_PlaybackScrubber_C:OnBindSlider__DelegateSignature(Slider) end
function UUI_PlaybackScrubber_C:OnHideEvent__DelegateSignature() end
function UUI_PlaybackScrubber_C:OnShowEvent__DelegateSignature() end
function UUI_PlaybackScrubber_C:OnMouseMovedInZone__DelegateSignature() end


