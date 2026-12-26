---@meta

---@class ABP_MidiGM_C : AGameModeBase
---@field UberGraphFrame FPointerToUberGraphFrame
---@field MidiHITTER UMidiComponent
---@field MidiInterface UMidiInterfaceComponent
---@field Midi UMidiComponent
---@field DefaultSceneRoot USceneComponent
---@field ['Single Channel Mode'] boolean
---@field EmitterRefs TArray<UParticleSystemComponent>
---@field NoteHitMIDI FBP_MidiGM_CNoteHitMIDI
---@field KeyLightRefs TArray<ABP_KeyLight_C>
---@field InstanceRef UEmberInstance_C
---@field NoteRefs TArray<ABP_NoteActor_C>
---@field FrameRateTarget float
---@field FieldSize int32
---@field NoteRelease boolean
---@field LivePlay boolean
---@field NotePos TArray<float>
---@field NoteState TArray<boolean>
---@field ['Left Hand Guess'] int32
---@field ['Right Hand Guess'] int32
---@field ['Last Left Notes'] TArray<int32>
---@field ['Last Right Notes'] TArray<int32>
---@field NotesLastTracks TArray<int32>
---@field TotalTicks int32
---@field TimeDilationFactor float
---@field BonusTicks int32
---@field ['Setting: Auto Pedal'] boolean
---@field NoteMan ABP_NoteMan_C
---@field NotesPlayed int32
---@field ParsePFA FBP_MidiGM_CParsePFA
---@field ['PFA Colors'] TArray<FLinearColor>
---@field NiagaraMan ABP_NiagaraMan_C
---@field MIDITime float
---@field MIDITickLocation int32
---@field MIDILastTickElapsed float
---@field MIDITicksDelta float
---@field MIDITempo float
---@field PPQN int32
---@field MIDITicksCoefficient float
---@field NoteManCyl ABP_NoteManCyl_C
---@field NotesOnSlots TMap<int32, int32>
---@field MIDIStartWorldTime float
---@field MidiComplete FBP_MidiGM_CMidiComplete
---@field StartTime FString
---@field AutoCameraRef ABP_AutoCamera_C
---@field CeilingHeightX float
---@field NotesPlayheadIndex int32
---@field MidiRecorder AMidiRecorder
local ABP_MidiGM_C = {}

ABP_MidiGM_C['(On Tick) Spawn Visible Notes'] = function(self) end
---@param Delay float
function ABP_MidiGM_C:GetDelay(Delay) end
function ABP_MidiGM_C:Restart() end
---@param MIDI_Event FMidiEvent
function ABP_MidiGM_C:SendOnAllChannels(MIDI_Event) end
---@param Ticks float
function ABP_MidiGM_C:GetMIDITicksPassed(Ticks) end
---@param MidiEvent FMidiEvent
---@param Track int32
function ABP_MidiGM_C:HandleFileEvent(MidiEvent, Track) end
---@param EmberInstance UEmberInstance_C
function ABP_MidiGM_C:GetInstance(EmberInstance) end
---@param M float
function ABP_MidiGM_C:GetFrameMultCoefficient(M) end
---@param TimeFactor float
function ABP_MidiGM_C:GetTimeDilationFactor(TimeFactor) end
---@param Duration float
function ABP_MidiGM_C:GetMidiDuration(Duration) end
---@param bool boolean
ABP_MidiGM_C['IsRendering '] = function(self, bool) end
---@param Index uint8
---@param NoteState TArray<boolean>
---@param Track int32
ABP_MidiGM_C['Guess Track'] = function(self, Index, NoteState, Track) end
---@param Options UBP_PlayOptions_C
function ABP_MidiGM_C:HandlePlayOptions(Options) end
function ABP_MidiGM_C:ReceiveBeginPlay() end
---@param DeltaSeconds float
function ABP_MidiGM_C:ReceiveTick(DeltaSeconds) end
---@param EndPlayReason EEndPlayReason::Type
function ABP_MidiGM_C:ReceiveEndPlay(EndPlayReason) end
---@param Midi FMidiEvent
---@param Track int32
function ABP_MidiGM_C:NoteHit_Event(Midi, Track) end
---@param Index uint8
---@param Slot int32
function ABP_MidiGM_C:NoteOff_Event(Index, Slot) end
---@param finished boolean
function ABP_MidiGM_C:BndEvt__Midi_K2Node_ComponentBoundEvent_0_EventStop__DelegateSignature(finished) end
---@param Event FMidiEvent
---@param deltaTime float
function ABP_MidiGM_C:BndEvt__MidiInterface_K2Node_ComponentBoundEvent_2_EventReceive__DelegateSignature(Event, deltaTime) end
---@param Event FMidiEvent
---@param Time int32
---@param TrackID int32
---@param Tick float
function ABP_MidiGM_C:BndEvt__MidiHITTER_K2Node_ComponentBoundEvent_0_EventMidiEvent__DelegateSignature(Event, Time, TrackID, Tick) end
---@param finished boolean
function ABP_MidiGM_C:BndEvt__MidiHITTER_K2Node_ComponentBoundEvent_4_EventStop__DelegateSignature(finished) end
---@param colors TArray<FColor>
---@param Channel uint8
---@param Time int32
---@param TrackID int32
function ABP_MidiGM_C:BndEvt__Midi_K2Node_ComponentBoundEvent_5_EventColor__DelegateSignature(colors, Channel, Time, TrackID) end
---@param data TArray<uint8>
---@param Time int32
---@param TrackID int32
function ABP_MidiGM_C:BndEvt__Midi_K2Node_ComponentBoundEvent_6_SysExEventReceive__DelegateSignature(data, Time, TrackID) end
---@param beatNumber int32
---@param measure int32
---@param Time int32
---@param Tick float
function ABP_MidiGM_C:BndEvt__Midi_K2Node_ComponentBoundEvent_7_EventMetronome__DelegateSignature(beatNumber, measure, Time, Tick) end
---@param Tempo float
---@param PPQN int32
---@param Time int32
---@param TrackID int32
function ABP_MidiGM_C:BndEvt__Midi_K2Node_ComponentBoundEvent_8_EventTempo__DelegateSignature(Tempo, PPQN, Time, TrackID) end
---@param beginning boolean
function ABP_MidiGM_C:BndEvt__Midi_K2Node_ComponentBoundEvent_9_EventStart__DelegateSignature(beginning) end
---@param Event FMidiEvent
---@param deltaTime float
ABP_MidiGM_C['Receive Live Play'] = function(self, Event, deltaTime) end
---@param EntryPoint int32
function ABP_MidiGM_C:ExecuteUbergraph_BP_MidiGM(EntryPoint) end
function ABP_MidiGM_C:MidiComplete__DelegateSignature() end
function ABP_MidiGM_C:ParsePFA__DelegateSignature() end
---@param Midi FMidiEvent
function ABP_MidiGM_C:NoteHitMIDI__DelegateSignature(Midi) end


