---@meta

---@class AMain_C : ALevelScriptActor
---@field UberGraphFrame FPointerToUberGraphFrame
---@field ['Design Mode'] boolean
---@field EmberInstance UEmberInstance_C
---@field TargetFramerate float
---@field ArrNoteIndex TArray<int32>
---@field MapNoteIndex TMap<int32, int32>
---@field MapNotewhiteBool TMap<uint8, boolean>
---@field MapNoteMat TMap<uint8, UMaterialInterface>
---@field MaterialShort TArray<UMaterialInstance>
---@field KeyMeshRefs TArray<UStaticMeshComponent>
---@field KeyIsOn TArray<boolean>
---@field LerpWorker FMultiTaskWorkerRef
---@field KeyCanBounce TArray<boolean>
---@field KeyLastVel TArray<uint8>
---@field MouseIsDown boolean
---@field Keybinds1 TMap<FKey, uint8>
---@field Keybinds2 TMap<FKey, uint8>
---@field KeybyteMaster TMap<FKey, uint8>
---@field BaseScale uint8
---@field ScaleDegrees TArray<uint8>
---@field ['Total Frames Ticked'] int32
---@field ['Average Framerate'] float
---@field ['Max Framerate'] float
---@field ['Min Framerate'] float
---@field FrameCapture UObject
---@field VideoRecord UObject
---@field ['Filepath Without Number'] FString
---@field ['Filepath (Video Recorder)'] FString
---@field MaxRecordedFrames int32
---@field FileNames TArray<FString>
---@field BGTransform88 FTransform
---@field BGTransform128 FTransform
---@field ['128Mode'] boolean
---@field CameraTransform88 FTransform
---@field CameraTransform128 FTransform
---@field ExitActor AActor
---@field AnimatedBackgroundPlayer UMediaPlayer
---@field Exiting boolean
---@field StartMIDI FMain_CStartMIDI
---@field ['88KeyOnly'] boolean
---@field MouseX float
---@field MouseXDelta float
---@field MouseKey int32
---@field MenuWidget UEscMenu_C
---@field FMS UFileMediaSource
---@field FMS_MP UMediaPlayer
---@field UEVideoRecordActor AVideoRecordActor
---@field Plane_20_ExecuteUbergraph_Main_RefProperty AStaticMeshActor
---@field DirectionalLight2_22_ExecuteUbergraph_Main_RefProperty ADirectionalLight
---@field BP_AutoCamera_ExecuteUbergraph_Main_RefProperty ABP_AutoCamera_C
---@field Background_Blueprint_ExecuteUbergraph_Main_RefProperty ABP_Background_C
---@field Watermark_Text_Blueprint_ExecuteUbergraph_Main_RefProperty AWatermark_Text_Blueprint_C
---@field BP_LightBar_2_ExecuteUbergraph_Main_RefProperty ABP_LightBar_C
---@field BP_CounterMan_5_ExecuteUbergraph_Main_RefProperty ABP_CounterMan_C
---@field KeyBoard_ExecuteUbergraph_Main_RefProperty AActor
---@field DefaultPawn_1_ExecuteUbergraph_Main_RefProperty ADefaultPawn
---@field Pawn_2_ExecuteUbergraph_Main_RefProperty APawn
---@field DefaultPawn_1_EdGraph_3_RefProperty ADefaultPawn
local AMain_C = {}

---@param FreeCam boolean
function AMain_C:IsFreeCam(FreeCam) end
---@param MIDI_GM ABP_MidiGM_C
function AMain_C:GetMidiGameMode(MIDI_GM) end
---@param EmberInstance UEmberInstance_C
function AMain_C:GetEmberInstance(EmberInstance) end
---@param _ float
function AMain_C:RenderPercentDone(_) end
---@param Key FKey
function AMain_C:InpActEvt_F9_K2Node_InputKeyEvent_9(Key) end
---@param Key FKey
function AMain_C:InpActEvt_ThumbMouseButton_K2Node_InputKeyEvent_8(Key) end
---@param Key FKey
function AMain_C:InpActEvt_SpaceBar_K2Node_InputKeyEvent_7(Key) end
---@param Key FKey
function AMain_C:InpActEvt_SpaceBar_K2Node_InputKeyEvent_6(Key) end
---@param Key FKey
function AMain_C:InpActEvt_AnyKey_K2Node_InputKeyEvent_5(Key) end
---@param Key FKey
function AMain_C:InpActEvt_AnyKey_K2Node_InputKeyEvent_4(Key) end
---@param Key FKey
function AMain_C:InpActEvt_LeftShift_K2Node_InputKeyEvent_3(Key) end
---@param Key FKey
function AMain_C:InpActEvt_RightShift_K2Node_InputKeyEvent_2(Key) end
---@param Key FKey
function AMain_C:InpActEvt_Escape_K2Node_InputKeyEvent_1(Key) end
---@param Key FKey
function AMain_C:InpActEvt_Escape_K2Node_InputKeyEvent_0(Key) end
function AMain_C:ReceiveBeginPlay() end
---@param DeltaSeconds float
function AMain_C:ReceiveTick(DeltaSeconds) end
---@param EndPlayReason EEndPlayReason::Type
function AMain_C:ReceiveEndPlay(EndPlayReason) end
---@param Midi FMidiEvent
---@param Track int32
function AMain_C:NoteHit_Event(Midi, Track) end
---@param Index uint8
---@param Slot int32
function AMain_C:NoteOff_Event(Index, Slot) end
---@param TouchedActor AActor
---@param ButtonPressed FKey
AMain_C['KeyClicked Event'] = function(self, TouchedActor, ButtonPressed) end
---@param TouchedActor AActor
AMain_C['CursorOver Key'] = function(self, TouchedActor) end
---@param TouchedActor AActor
AMain_C['EndHover Key'] = function(self, TouchedActor) end
---@param TouchedActor AActor
---@param ButtonReleased FKey
AMain_C['Unclick Key'] = function(self, TouchedActor, ButtonReleased) end
---@param finished boolean
AMain_C['On Stop (Midi HITTER)'] = function(self, finished) end
function AMain_C:FixMouseBinding() end
---@param Tier EBuildTier::Type
AMain_C['Tier Update'] = function(self, Tier) end
function AMain_C:TickEvents() end
function AMain_C:CustomEvent() end
function AMain_C:CustomEvent_1() end
AMain_C['Peeker Clicked'] = function(self) end
function AMain_C:CustomEvent_2() end
function AMain_C:CustomEvent_3() end
---@param EntryPoint int32
function AMain_C:ExecuteUbergraph_Main(EntryPoint) end
function AMain_C:StartMIDI__DelegateSignature() end


