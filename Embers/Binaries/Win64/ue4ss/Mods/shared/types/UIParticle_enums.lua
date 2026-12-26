---@enum ECurveType
local ECurveType = {
    ParticleLifePercent = 0,
    ParticleLifeTime = 1,
    EmitLifeTime = 2,
    ECurveType_MAX = 3,
}

---@enum EEmitterType
local EEmitterType = {
    Gravity = 0,
    Radial = 1,
    Curve = 2,
    EEmitterType_MAX = 3,
}

---@enum EParticleDrawEffect
local EParticleDrawEffect = {
    None = 0,
    NoBlending = 1,
    PreMultipliedAlpha = 2,
    NoGamma = 4,
    InvertAlpha = 8,
    NoPixelSnapping = 16,
    DisabledEffect = 32,
    IgnoreTextureAlpha = 64,
    ReverseGamma = 128,
    EParticleDrawEffect_MAX = 129,
}

---@enum EPositionType
local EPositionType = {
    FREE = 0,
    RELATIVE = 1,
    EPositionType_MAX = 2,
}

---@enum EUIParticlePropertyType
local EUIParticlePropertyType = {
    Float = 0,
    FloatRange = 1,
    FloatCurve = 2,
    FloatCurveRange = 3,
    Vector2D = 4,
    Vector2DRange = 5,
    LinearColorCurve = 6,
    LinearColorCurveRange = 7,
    EUIParticlePropertyType_MAX = 8,
}

