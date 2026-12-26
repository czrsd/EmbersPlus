---@meta

---@class ABP_CounterMan_C : AActor
---@field UberGraphFrame FPointerToUberGraphFrame
---@field DefaultSceneRoot USceneComponent
---@field CurrentNumber int32
---@field Digits TArray<UTextRenderComponent>
---@field Count int32
---@field ['LerpedNumber (Display)'] float
---@field ['Shake Frames'] TArray<int32>
---@field MaxShakeFrame int32
---@field ['Max Shake Distance'] float
local ABP_CounterMan_C = {}

ABP_CounterMan_C['(Tick) Lerp Count Display'] = function(self) end
---@param Count int32
ABP_CounterMan_C['Count Update'] = function(self, Count) end
function ABP_CounterMan_C:ReceiveBeginPlay() end
---@param OtherActor AActor
function ABP_CounterMan_C:ReceiveActorBeginOverlap(OtherActor) end
---@param DeltaSeconds float
function ABP_CounterMan_C:ReceiveTick(DeltaSeconds) end
ABP_CounterMan_C['Update Display'] = function(self) end
---@param EntryPoint int32
function ABP_CounterMan_C:ExecuteUbergraph_BP_CounterMan(EntryPoint) end


