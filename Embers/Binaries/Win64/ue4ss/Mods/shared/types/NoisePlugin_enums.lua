---@enum EFractalType
local EFractalType = {
    FBM = 0,
    Billow = 1,
    RidgedMulti = 2,
    EFractalType_MAX = 3,
}

---@enum EInterp
local EInterp = {
    Linear = 0,
    Hermite = 1,
    Quintic = 2,
    EInterp_MAX = 3,
}

---@enum ESelectInterpType
local ESelectInterpType = {
    None = 0,
    CircularIn = 1,
    CircularOut = 2,
    CircularInOut = 3,
    ExponentialIn = 4,
    ExponentialOut = 5,
    ExponentialInOut = 6,
    SineIn = 7,
    SineOut = 8,
    SineInOut = 9,
    Step = 10,
    Linear = 11,
    ESelectInterpType_MAX = 12,
}

