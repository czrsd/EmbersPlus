---@meta

---@class UUI_MidiRecordingMenu_C : UUserWidget
---@field UberGraphFrame FPointerToUberGraphFrame
---@field HideAnimation UWidgetAnimation
---@field ButtonPressIn UWidgetAnimation
---@field RecordingTextFlash UWidgetAnimation
---@field FinishedToStandby UWidgetAnimation
---@field RecordingToFinished UWidgetAnimation
---@field ArmedToRecording UWidgetAnimation
---@field StandbyToArmed UWidgetAnimation
---@field ArmedFlash UImage
---@field background UImage
---@field Border_92 UBorder
---@field CircleDropShadow UImage
---@field DeleteButton UButton
---@field EndRecordingButton UButton
---@field FinishedActionText UTextBlock
---@field MainCanvas UCanvasPanel
---@field RecordingFlash UImage
---@field RecordingText UTextBlock
---@field RecordingTextTimeColon UTextBlock
---@field RecordingTextTimeDot UTextBlock
---@field RecordingTextTimeMinutes UTextBlock
---@field RecordingTextTimeMs_1 UTextBlock
---@field RecordingTextTimeSeconds UTextBlock
---@field SaveButton UButton
---@field StartButton UButton
---@field State uint8
---@field OnMouseMovedInZone FUI_MidiRecordingMenu_COnMouseMovedInZone
---@field Recorder AMidiRecorder
---@field StartTime FString
---@field bIsOpen boolean
local UUI_MidiRecordingMenu_C = {}

---@param MyGeometry FGeometry
---@param MouseEvent FPointerEvent
function UUI_MidiRecordingMenu_C:OnMouseMove_0(MyGeometry, MouseEvent) end
---@param Event FMidiEvent
---@param Delta float
function UUI_MidiRecordingMenu_C:CallMidiEvent(Event, Delta) end
function UUI_MidiRecordingMenu_C:Get_RecordingTextTimeSeconds_Text_0() end
function UUI_MidiRecordingMenu_C:Get_RecordingTextTimeMinutes_Text_0() end
function UUI_MidiRecordingMenu_C:Get_RecordingTextTimeMs_Text_0() end
---@param IsDesignTime boolean
function UUI_MidiRecordingMenu_C:PreConstruct(IsDesignTime) end
---@param MyGeometry FGeometry
---@param InDeltaTime float
function UUI_MidiRecordingMenu_C:Tick(MyGeometry, InDeltaTime) end
function UUI_MidiRecordingMenu_C:BndEvt__StartButton_K2Node_ComponentBoundEvent_1_OnButtonClickedEvent__DelegateSignature() end
function UUI_MidiRecordingMenu_C:Construct() end
function UUI_MidiRecordingMenu_C:BndEvt__StartButton_K2Node_ComponentBoundEvent_0_OnButtonPressedEvent__DelegateSignature() end
function UUI_MidiRecordingMenu_C:BndEvt__StartButton_K2Node_ComponentBoundEvent_2_OnButtonReleasedEvent__DelegateSignature() end
function UUI_MidiRecordingMenu_C:BndEvt__EndRecordingButton_K2Node_ComponentBoundEvent_3_OnButtonClickedEvent__DelegateSignature() end
function UUI_MidiRecordingMenu_C:BndEvt__DeleteButton_K2Node_ComponentBoundEvent_5_OnButtonClickedEvent__DelegateSignature() end
function UUI_MidiRecordingMenu_C:BndEvt__SaveButton_K2Node_ComponentBoundEvent_6_OnButtonClickedEvent__DelegateSignature() end
---@param Path FString
function UUI_MidiRecordingMenu_C:CustomEvent_0(Path) end
function UUI_MidiRecordingMenu_C:OnMouseMovedInZoneEvent() end
---@param EntryPoint int32
function UUI_MidiRecordingMenu_C:ExecuteUbergraph_UI_MidiRecordingMenu(EntryPoint) end
function UUI_MidiRecordingMenu_C:OnMouseMovedInZone__DelegateSignature() end


