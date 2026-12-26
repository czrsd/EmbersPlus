---@meta

---@class ABP_NiagaraMan_C : AActor
---@field UberGraphFrame FPointerToUberGraphFrame
---@field DefaultSceneRoot USceneComponent
---@field ['NPS Refs'] TArray<UNiagaraComponent>
---@field ['NPS Refs Twirls'] TArray<UNiagaraComponent>
local ABP_NiagaraMan_C = {}

---@param Tempo float
ABP_NiagaraMan_C['Set Particle System Tempo'] = function(self, Tempo) end
---@param Index int32
---@param v_mod float
ABP_NiagaraMan_C['Set Particle System Velocity'] = function(self, Index, v_mod) end
---@param Index int32
---@param Color FLinearColor
function ABP_NiagaraMan_C:SetParticleSystemColor(Index, Color) end
---@param Index int32
---@param Slot int32
---@param Set_Active boolean
function ABP_NiagaraMan_C:IndexParticleSystemActivate(Index, Slot, Set_Active) end
---@param NPS UNiagaraComponent
---@param Parameters FParticular
function ABP_NiagaraMan_C:ApplyParticular(NPS, Parameters) end
---@param DeltaSeconds float
function ABP_NiagaraMan_C:ReceiveTick(DeltaSeconds) end
function ABP_NiagaraMan_C:ReceiveBeginPlay() end
---@param EntryPoint int32
function ABP_NiagaraMan_C:ExecuteUbergraph_BP_NiagaraMan(EntryPoint) end


