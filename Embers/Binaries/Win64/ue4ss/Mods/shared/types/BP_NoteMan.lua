---@meta

---@class ABP_NoteMan_C : AActor
---@field UberGraphFrame FPointerToUberGraphFrame
---@field PedalBottom UHierarchicalInstancedStaticMeshComponent
---@field PedalTop UHierarchicalInstancedStaticMeshComponent
---@field PedalHISM UHierarchicalInstancedStaticMeshComponent
---@field BarHISM UHierarchicalInstancedStaticMeshComponent
---@field BottomMeshInst UHierarchicalInstancedStaticMeshComponent
---@field BodyMeshInst UHierarchicalInstancedStaticMeshComponent
---@field TopMeshInst UHierarchicalInstancedStaticMeshComponent
---@field DefaultSceneRoot USceneComponent
---@field MoveSpeed float
---@field Reversed boolean
---@field SlotHISMs TMap<int32, FSNoteMeshTrio>
---@field ActiveNoteInstances TMap<FSSlotNotePair, int32>
---@field NoteStartEvent FBP_NoteMan_CNoteStartEvent
---@field NewEventDispatcher_1 FBP_NoteMan_CNewEventDispatcher_1
---@field LocalSlot int32
---@field LocalNoteIndex uint8
---@field LocalHISMs FSNoteMeshTrio
---@field ClearAllNotes FBP_NoteMan_CClearAllNotes
---@field LocalInstanceCount int32
---@field ['An On Tick Event'] FBP_NoteMan_CAn On Tick Event
---@field TotalNotes int32
---@field ['Ceiling X'] float
---@field ['Floor X'] float
---@field StartPlane float
---@field EndPlane float
---@field BodyMeshLength float
---@field Normal FVector
local ABP_NoteMan_C = {}

ABP_NoteMan_C['Pedal Off'] = function(self) end
ABP_NoteMan_C['Pedal On'] = function(self) end
---@param Bar boolean
---@param Offset_Ratio float
function ABP_NoteMan_C:Beat(Bar, Offset_Ratio) end
ABP_NoteMan_C['(Timer) Destroy offscreen notes'] = function(self) end
ABP_NoteMan_C['(Tick) Grow Active Notes'] = function(self) end
---@param Note FSNoteData
function ABP_NoteMan_C:NoteSpawn(Note) end
---@param Slot int32
---@param NoteIdx uint8
---@param Offset_Ratio float
function ABP_NoteMan_C:NoteEnd(Slot, NoteIdx, Offset_Ratio) end
---@param Slot int32
---@param NoteIndex uint8
---@param Offset_Ratio float
function ABP_NoteMan_C:NoteStart(Slot, NoteIndex, Offset_Ratio) end
function ABP_NoteMan_C:UserConstructionScript() end
function ABP_NoteMan_C:ReceiveBeginPlay() end
---@param DeltaSeconds float
function ABP_NoteMan_C:ReceiveTick(DeltaSeconds) end
---@param Slot int32
---@param NoteIndex uint8
function ABP_NoteMan_C:NoteStartEvent_Event(Slot, NoteIndex) end
function ABP_NoteMan_C:ClearAllNotes_Event() end
ABP_NoteMan_C['Timer Event'] = function(self) end
---@param EntryPoint int32
function ABP_NoteMan_C:ExecuteUbergraph_BP_NoteMan(EntryPoint) end
ABP_NoteMan_C['An On Tick Event__DelegateSignature'] = function(self) end
function ABP_NoteMan_C:ClearAllNotes__DelegateSignature() end
function ABP_NoteMan_C:NewEventDispatcher_1__DelegateSignature() end
---@param Slot int32
---@param NoteIndex uint8
function ABP_NoteMan_C:NoteStartEvent__DelegateSignature(Slot, NoteIndex) end


