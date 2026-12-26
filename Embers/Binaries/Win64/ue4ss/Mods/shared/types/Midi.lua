---@meta

---@class AMidiRecorder : AActor
local AMidiRecorder = {}

---@param Path FString
function AMidiRecorder:Save(Path) end
function AMidiRecorder:Backup() end
---@param Event FMidiEvent
---@param deltaTime float
function AMidiRecorder:AddEvent(Event, deltaTime) end


---@class FColorEvent
---@field colors TArray<FLinearColor>
---@field Channel uint8
local FColorEvent = {}



---@class FMidiClockEvent
---@field Type EMidiClockTypeEnum
---@field data int32
local FMidiClockEvent = {}



---@class FMidiEvent
---@field Type EMidiTypeEnum
---@field Channel uint8
---@field Data1 uint8
---@field Data2 uint8
local FMidiEvent = {}



---@class FNoteEvent
---@field Track int32
---@field Channel uint8
---@field Note uint8
---@field Velocity uint8
---@field start float
---@field Duration float
local FNoteEvent = {}



---@class FNoteEvents
---@field Events TArray<FNoteEvent>
---@field SlotName FString
local FNoteEvents = {}



---@class UMidiComponent : UActorComponent
---@field PlaySpeed float
---@field SimplifyNote boolean
---@field Delay float
---@field OnStart FMidiComponentOnStart
---@field OnStop FMidiComponentOnStop
---@field OnMidiEvent FMidiComponentOnMidiEvent
---@field OnSysExEvent FMidiComponentOnSysExEvent
---@field OnTextEvent FMidiComponentOnTextEvent
---@field OnColorEvent FMidiComponentOnColorEvent
---@field OnTempoEvent FMidiComponentOnTempoEvent
---@field OnMetronomeTick FMidiComponentOnMetronomeTick
local UMidiComponent = {}

function UMidiComponent:stop() end
---@param background boolean
---@param UseGameTime boolean
function UMidiComponent:start(background, UseGameTime) end
---@param Rate float
function UMidiComponent:SetPlayRate(Rate) end
function UMidiComponent:Reset() end
function UMidiComponent:RealignPlayhead() end
---@param sheet FString
function UMidiComponent:LoadMML(sheet) end
---@param Path FString
function UMidiComponent:LoadFile(Path) end
---@param MidiAsset UMidiAsset
function UMidiComponent:LoadAsset(MidiAsset) end
function UMidiComponent:isStarted() end
function UMidiComponent:isRunning() end
function UMidiComponent:GetTrackCount() end
function UMidiComponent:GetTicksElapsed() end
function UMidiComponent:GetResolution() end
---@param NoteBuffer TArray<FNoteEvent>
---@param Index int32
---@param WindowSeconds float
---@param Ret TArray<FNoteEvent>
function UMidiComponent:GetFrameNotes(NoteBuffer, Index, WindowSeconds, Ret) end
---@param bPreventOverlap boolean
function UMidiComponent:GetEvents(bPreventOverlap) end
function UMidiComponent:GetDuration() end
---@param Tracks TMap<int32, FNoteEvents>
function UMidiComponent:FlattenNoteTracksToEventBuffer(Tracks) end


---@class UMidiUtils : UBlueprintFunctionLibrary
local UMidiUtils = {}

---@param Note uint8
function UMidiUtils:NoteToFrequency(Note) end
---@param Note uint8
function UMidiUtils:NoteToChord(Note) end
---@param Data1 uint8
---@param Data2 uint8
function UMidiUtils:GetPitchBendAmount(Data1, Data2) end
---@param Frequency float
function UMidiUtils:FrequencyToNote(Frequency) end
---@param Note ENoteEnum
function UMidiUtils:DefaultNoteToFrequency(Note) end
---@param Amount int32
---@param Data1 uint8
---@param Data2 uint8
function UMidiUtils:ConvertPitchBendAmount(Amount, Data1, Data2) end


