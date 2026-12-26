---@enum EParticularEmitterBehavior
local EParticularEmitterBehavior = {
    CONTINUOUS = 0,
    EXPLODE = 1,
    HYBRID = 2,
    EParticularEmitterBehavior_MAX = 3,
}

---@enum EParticularEmitterDirection
local EParticularEmitterDirection = {
    UNIFORM = 0,
    DIRECTIONAL = 1,
    BIDIRECTIONAL = 2,
    DISC = 3,
    OUTWARDS = 4,
    INWARDS = 5,
    EParticularEmitterDirection_MAX = 6,
}

---@enum EParticularEmitterPositionSubframe
local EParticularEmitterPositionSubframe = {
    Linear = 0,
    LINEAR_10X = 1,
    SMOOTH_10X = 2,
    EXACT = 3,
    EParticularEmitterPositionSubframe_MAX = 4,
}

---@enum EParticularEmitterRateModifier
local EParticularEmitterRateModifier = {
    NoEmitterModifier = 0,
    LIGHT_INTENSITY = 1,
    SHADOW_DARKNESS = 2,
    SHADOW_DIFFUSION = 3,
    EParticularEmitterRateModifier_MAX = 4,
}

---@enum EParticularEmitterType
local EParticularEmitterType = {
    Point = 0,
    Box = 1,
    SPHERE_VOL = 2,
    GRID = 3,
    Light = 4,
    Layer = 5,
    LAYER_GRID = 6,
    OBJ_MODEL = 7,
    TEXT_MASK = 8,
    EParticularEmitterType_MAX = 9,
}

---@enum EParticularParticleType
local EParticularParticleType = {
    Sphere = 0,
    SPHERE_GLOW = 1,
    STAR = 2,
    CLOUDLET = 3,
    STREAKLET = 4,
    SPRITE = 5,
    SPRITE_COLORIZE = 6,
    SPRITE_FILL = 7,
    TEXTURED_POLYGON = 8,
    TEXTURED_POLYGON_COLORIZE = 9,
    TEXTURED_POLYGON_FILL = 10,
    Square = 11,
    Circle = 12,
    EParticularParticleType_MAX = 13,
}

