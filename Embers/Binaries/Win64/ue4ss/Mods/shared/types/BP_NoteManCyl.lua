---@meta

---@class ABP_NoteManCyl_C : AActor
---@field UberGraphFrame FPointerToUberGraphFrame
---@field Scene USceneComponent
---@field SlotISMs TMap<int32, UInstancedStaticMeshComponent>
---@field ActiveNotes TMap<uint8, FIntPoint>
---@field DeletionQueue TArray<FSDeletionEntry>
---@field NoteCounter int32
---@field ISMs TArray<int32>
---@field NoteOnSlotCounter TArray<int32>
---@field Delay float
---@field CullingIndex int32
---@field bSingleChannel boolean
local ABP_NoteManCyl_C = {}

function ABP_NoteManCyl_C:UpdateTime() end
---@param Slot int32
---@param Roundness float
ABP_NoteManCyl_C['Set Note Roundness'] = function(self, Slot, Roundness) end
---@param Visible boolean
ABP_NoteManCyl_C['Set Note Visibility'] = function(self, Visible) end
ABP_NoteManCyl_C['Process Deletes'] = function(self) end
ABP_NoteManCyl_C['Grow Notes'] = function(self) end
---@param Note uint8
ABP_NoteManCyl_C['End Note'] = function(self, Note) end
---@param Slot int32
---@param Note uint8
ABP_NoteManCyl_C['Start Note'] = function(self, Slot, Note) end
---@param Slot int32
---@param Note uint8
---@param start float
---@param Length float
ABP_NoteManCyl_C['Spawn Note'] = function(self, Slot, Note, start, Length) end
---@param Slots TArray<int32>
ABP_NoteManCyl_C['Create ISMs'] = function(self, Slots) end
---@param Slot int32
ABP_NoteManCyl_C['Create ISM'] = function(self, Slot) end
function ABP_NoteManCyl_C:UserConstructionScript() end
---@param DeltaSeconds float
function ABP_NoteManCyl_C:ReceiveTick(DeltaSeconds) end
---@param Slot int32
---@param Style FStyle
ABP_NoteManCyl_C['Style Updated'] = function(self, Slot, Style) end
---@param EndPlayReason EEndPlayReason::Type
function ABP_NoteManCyl_C:ReceiveEndPlay(EndPlayReason) end
function ABP_NoteManCyl_C:ReceiveBeginPlay() end
---@param EntryPoint int32
function ABP_NoteManCyl_C:ExecuteUbergraph_BP_NoteManCyl(EntryPoint) end


