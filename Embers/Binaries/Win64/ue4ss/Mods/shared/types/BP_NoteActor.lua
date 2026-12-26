---@meta

---@class ABP_NoteActor_C : AActor
---@field UberGraphFrame FPointerToUberGraphFrame
---@field BottomMeshInst UHierarchicalInstancedStaticMeshComponent
---@field BodyMeshInst UHierarchicalInstancedStaticMeshComponent
---@field TopMeshInst UHierarchicalInstancedStaticMeshComponent
---@field DefaultSceneRoot USceneComponent
---@field MoveSpeed float
---@field Continue FBP_NoteActor_CContinue
---@field Index uint8
---@field EmberInstance UEmberInstance_C
---@field ['MIDI Event'] FMidiEvent
---@field ['MIDI Event Parity'] FMidiEvent
---@field Slot int32
---@field Reversed boolean
---@field Ended boolean
---@field Whitebool TArray<boolean>
---@field ['Frames to Delay Growth'] int32
local ABP_NoteActor_C = {}

---@param Ticks float
function ABP_NoteActor_C:Shrink(Ticks) end
---@param Ticks float
function ABP_NoteActor_C:Grow(Ticks) end
function ABP_NoteActor_C:NoteEnd() end
function ABP_NoteActor_C:UserConstructionScript() end
function ABP_NoteActor_C:ReceiveBeginPlay() end
---@param DeltaSeconds float
function ABP_NoteActor_C:ReceiveTick(DeltaSeconds) end
function ABP_NoteActor_C:Continue_Event() end
---@param EntryPoint int32
function ABP_NoteActor_C:ExecuteUbergraph_BP_NoteActor(EntryPoint) end
function ABP_NoteActor_C:Continue__DelegateSignature() end


