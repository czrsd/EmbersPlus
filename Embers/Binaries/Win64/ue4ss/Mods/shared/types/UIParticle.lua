---@meta

---@class FChildEmitter
---@field ActivityInParentLifeTime float
---@field FollowParentPosition boolean
---@field FollowParentSpeedPercent float
---@field ZOrderOffset int32
---@field ChildrenAsset UUIParticleEmitterAsset
local FChildEmitter = {}



---@class FLerpKeyColor
local FLerpKeyColor = {}


---@class FLerpKeyVector2D
local FLerpKeyVector2D = {}


---@class FPosotion_Vector2DCurve
---@field X FUIParticleProperty
---@field Y FUIParticleProperty
local FPosotion_Vector2DCurve = {}



---@class FRange_Float
---@field Min float
---@field Max float
local FRange_Float = {}



---@class FRange_FloatCurve
---@field Min FUIParticleFloatCurve
---@field Max FUIParticleFloatCurve
local FRange_FloatCurve = {}



---@class FRange_LinearColorCurve
---@field Min FUIParticleLinearColorCurve
---@field Max FUIParticleLinearColorCurve
---@field RandomKey_R_G boolean
---@field RandomKey_R_B boolean
---@field RandomKey_R_A boolean
---@field RandomKey_G_B boolean
---@field RandomKey_G_A boolean
---@field RandomKey_B_A boolean
local FRange_LinearColorCurve = {}



---@class FRange_Vector2D
---@field Min FVector2D
---@field Max FVector2D
---@field RandomKey_X_Y boolean
local FRange_Vector2D = {}



---@class FScalarParamCurve
---@field ScalarParamName FName
---@field Value FUIParticleProperty
local FScalarParamCurve = {}



---@class FScalarParamFloat
---@field ScalarParamName FName
---@field Value FRange_Float
local FScalarParamFloat = {}



---@class FSize_Vector2DCurve
---@field Min FUIParticleProperty
---@field Max FUIParticleProperty
local FSize_Vector2DCurve = {}



---@class FUIParticleEmitterInfo
---@field Disable boolean
---@field ActiveDelay float
---@field ZOrder int32
---@field Asset UUIParticleEmitterAsset
local FUIParticleEmitterInfo = {}



---@class FUIParticleFloatCurve
---@field CurveData FRichCurve
---@field CurveType ECurveType
---@field Loop boolean
local FUIParticleFloatCurve = {}



---@class FUIParticleLinearColorCurve
---@field ColorCurves FRichCurve
---@field CurveType ECurveType
---@field Loop boolean
local FUIParticleLinearColorCurve = {}



---@class FUIParticleProperty
---@field Type EUIParticlePropertyType
---@field FloatValue float
---@field FloatRangeValue FRange_Float
---@field FloatCurveValue FUIParticleFloatCurve
---@field FloatCurveRangeValue FRange_FloatCurve
---@field Vector2DValue FVector2D
---@field Vector2DRangeValue FRange_Vector2D
---@field LinearColorCurveValue FUIParticleLinearColorCurve
---@field LinearColorCurveRangeValue FRange_LinearColorCurve
local FUIParticleProperty = {}



---@class UUIParticle : UWidget
---@field Asset UUIParticleAsset
---@field EventOnEnd FUIParticleEventOnEnd
---@field bPlayParticle boolean
---@field IsPlaying boolean
local UUIParticle = {}

function UUIParticle:StopEmit() end
function UUIParticle:stop() end
---@param InPlayParticle boolean
function UUIParticle:SetPlayParticle(InPlayParticle) end
function UUIParticle:Play() end


---@class UUIParticleAsset : UObject
---@field AutoPlay boolean
---@field Emitters TArray<FUIParticleEmitterInfo>
local UUIParticleAsset = {}



---@class UUIParticleEmitter : UWidget
---@field Asset UUIParticleEmitterAsset
---@field EventOnEnd FUIParticleEmitterEventOnEnd
---@field bPlayParticle boolean
---@field IsPlaying boolean
local UUIParticleEmitter = {}

function UUIParticleEmitter:StopEmit() end
function UUIParticleEmitter:stop() end
---@param InPlayParticle boolean
function UUIParticleEmitter:SetPlayParticle(InPlayParticle) end
function UUIParticleEmitter:Play() end


---@class UUIParticleEmitterAsset : UObject
---@field AutoPlay boolean
---@field StartTimeOffset float
---@field SamplingTimes int32
---@field EmitterType EEmitterType
---@field EmitSeconds float
---@field MaxParticleCount FUIParticleProperty
---@field SpawnParticlePerSecond FUIParticleProperty
---@field ParticleEmitAngle FUIParticleProperty
---@field EmitPosRange FRange_Vector2D
---@field EmitPosition FPosotion_Vector2DCurve
---@field AutoEmitPosRange boolean
---@field AutoScale boolean
---@field ScaleByX boolean
---@field DesignSize FVector2D
---@field EmitAngleByWidgetAngle boolean
---@field PositionType EPositionType
---@field LifeSpan FUIParticleProperty
---@field Size FUIParticleProperty
---@field Pivot FUIParticleProperty
---@field RotationStart FUIParticleProperty
---@field RotationSpeed FUIParticleProperty
---@field Color FUIParticleProperty
---@field ResourceObject UObject
---@field RotationFollowSpeed boolean
---@field UseSeparateSize boolean
---@field Gravity FUIParticleProperty
---@field StartSpeed FUIParticleProperty
---@field AirResistance FUIParticleProperty
---@field RadialAcceleration FUIParticleProperty
---@field TangentialAcceleration FUIParticleProperty
---@field Radius FUIParticleProperty
---@field DegreePerSecond FUIParticleProperty
---@field PositionX FUIParticleProperty
---@field PositionY FUIParticleProperty
---@field ChildrenEmitters TArray<FChildEmitter>
---@field ScalarParams TArray<FScalarParamCurve>
---@field ScalarParamsWhenStart TArray<FScalarParamCurve>
---@field DrawEffect EParticleDrawEffect
---@field UseScaleFollowSpeedDirection boolean
---@field ScaleFollowSpeedDirection FUIParticleProperty
---@field UseScaleFollowSpeedVertical boolean
---@field ScaleFollowSpeedVertical FUIParticleProperty
---@field DirectionScale FUIParticleProperty
---@field VerticalDirectionScale FUIParticleProperty
---@field SineDirectionStart FUIParticleProperty
---@field SineDirectionSpeed FUIParticleProperty
---@field SineDirectionRange FUIParticleProperty
---@field LevelOfDetail TArray<UUIParticleEmitterAsset>
local UUIParticleEmitterAsset = {}



---@class UUIParticleUtility : UObject
local UUIParticleUtility = {}

---@param Value boolean
function UUIParticleUtility:SetMultiThread(Value) end
---@param newlod int32
function UUIParticleUtility:SetLOD(newlod) end
function UUIParticleUtility:GetMultiThread() end
function UUIParticleUtility:GetLOD() end


