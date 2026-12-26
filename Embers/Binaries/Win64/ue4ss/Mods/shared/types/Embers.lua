---@meta

---@class FHaloSettings
---@field Enabled boolean
---@field colors TArray<FLinearColor>
---@field Glow float
local FHaloSettings = {}



---@class FKeysSettings
---@field InheritNoteSettings boolean
---@field colors TArray<FLinearColor>
---@field Glow float
---@field Edge float
---@field Noise float
local FKeysSettings = {}



---@class FNoteSettings
---@field colors TArray<FLinearColor>
---@field Glow float
---@field Edge float
---@field EdgeSize float
---@field Noise float
---@field Tint float
---@field Roundness float
local FNoteSettings = {}



---@class FParticleMap
---@field ParticleColor TArray<FLinearColor>
---@field PropertyMap TMap<FName, float>
local FParticleMap = {}



---@class FParticular
---@field EmitterBehavior EParticularEmitterBehavior
---@field EmitterRate float
---@field EmitterDirection EParticularEmitterDirection
---@field EmitterDirectionSpread float
---@field EmitterVelocity float
---@field EmitterVelocityRandom float
---@field EmitterVelocityDistribution float
---@field EmitterSize FVector
---@field EmitterRateModifier EParticularEmitterRateModifier
---@field EmitterRandomSeed int32
---@field ParticleLife float
---@field ParticleLifeRandom float
---@field ParticleType EParticularParticleType
---@field ParticleSprite FString
---@field ParticleSphereFeather float
---@field ParticleTexture FString
---@field ParticleRotation float
---@field ParticleAspectRatio float
---@field ParticleSize float
---@field ParticleSizeRandom float
---@field ParticleOpacity float
---@field ParticleOpacityRandom float
---@field ParticleSetColor boolean
---@field ParticleColor TArray<FLinearColor>
---@field ParticleColorRandom FLinearColor
---@field ParticleGlowSize float
---@field ParticleGlowOpacity float
---@field PhysicsModelFluid boolean
---@field PhysicsGravity float
---@field PhysicsTimeFactor float
---@field PhysicsAirMotionPath int32
---@field PhysicsAirResistance float
---@field PhysicsAirResistanceRotation boolean
---@field PhysicsAirSpinAmplitude float
---@field PhysicsAirSpinFrequency float
---@field PhysicsAirSpinFadein float
---@field PhysicsAirWind FVector
---@field PhysicsAirVisualizeFields boolean
---@field PhysicsTurbulenceStrengthPosition float
---@field PhysicsTurbulenceFadeIn float
---@field PhysicsTurbulenceScale float
---@field PhysicsTurbulenceSpeed float
---@field EmbersPhysicsTurbulenceConeMaskAngle float
---@field EmbersPhysicsTurbulenceConeMaskFalloffAngle float
---@field EmbersSpiralSize float
---@field EmbersSpiralFadeIn float
---@field EmbersSpiralFrequency float
local FParticular = {}



---@class FStyle
---@field Name FString
---@field Thumbnail FString
---@field Note FNoteSettings
---@field Keys FKeysSettings
---@field Embers FParticular
local FStyle = {}



---@class FStyleMeta
---@field Name FString
---@field Version FString
---@field Author FString
---@field Description FString
local FStyleMeta = {}



---@class FStyleSet
---@field MetaData FStyleMeta
---@field Styles TArray<FStyle>
---@field Theme FStyleTheme
local FStyleSet = {}



---@class FStyleTheme
---@field Halo FHaloSettings
local FStyleTheme = {}



---@class UEmbersGameInstanceBase : UGameInstance
local UEmbersGameInstanceBase = {}


