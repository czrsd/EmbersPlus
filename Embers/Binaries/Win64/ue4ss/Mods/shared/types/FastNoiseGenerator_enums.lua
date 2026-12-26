---@enum EFastNoise_CellularDistanceFunction
local EFastNoise_CellularDistanceFunction = {
    Euclidean = 0,
    Manhattan = 1,
    Natural = 2,
    EFastNoise_MAX = 3,
}

---@enum EFastNoise_CellularReturnType
local EFastNoise_CellularReturnType = {
    CellValue = 0,
    Distance = 1,
    Distance2 = 2,
    Distance2Add = 3,
    Distance2Sub = 4,
    Distance2Mul = 5,
    Distance2Div = 6,
    EFastNoise_MAX = 7,
}

---@enum EFastNoise_FractalType
local EFastNoise_FractalType = {
    FBM = 0,
    Billow = 1,
    RigidMulti = 2,
    EFastNoise_MAX = 3,
}

---@enum EFastNoise_Interp
local EFastNoise_Interp = {
    Linear = 0,
    Hermite = 1,
    Quintic = 2,
    EFastNoise_MAX = 3,
}

---@enum EFastNoise_NoiseType
local EFastNoise_NoiseType = {
    Value = 0,
    ValueFractal = 1,
    Perlin = 2,
    PerlinFractal = 3,
    Simplex = 4,
    SimplexFractal = 5,
    Cellular = 6,
    WhiteNoise = 7,
    Cubic = 8,
    CubicFractal = 9,
    EFastNoise_MAX = 10,
}

