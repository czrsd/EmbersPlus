---@meta

---@class UFastNoiseWrapper : UObject
local UFastNoiseWrapper = {}

---@param noiseType EFastNoise_NoiseType
---@param Seed int32
---@param Frequency float
---@param interp EFastNoise_Interp
---@param fractalType EFastNoise_FractalType
---@param octaves int32
---@param lacunarity float
---@param Gain float
---@param cellularJitter float
---@param cellularDistanceFunction EFastNoise_CellularDistanceFunction
---@param cellularReturnType EFastNoise_CellularReturnType
function UFastNoiseWrapper:SetupFastNoise(noiseType, Seed, Frequency, interp, fractalType, octaves, lacunarity, Gain, cellularJitter, cellularDistanceFunction, cellularReturnType) end
---@param Seed int32
function UFastNoiseWrapper:SetSeed(Seed) end
---@param cellularReturnType EFastNoise_CellularReturnType
function UFastNoiseWrapper:SetReturnType(cellularReturnType) end
---@param octaves int32
function UFastNoiseWrapper:SetOctaves(octaves) end
---@param noiseType EFastNoise_NoiseType
function UFastNoiseWrapper:SetNoiseType(noiseType) end
---@param lacunarity float
function UFastNoiseWrapper:SetLacunarity(lacunarity) end
---@param interp EFastNoise_Interp
function UFastNoiseWrapper:SetInterpolation(interp) end
---@param Gain float
function UFastNoiseWrapper:SetGain(Gain) end
---@param Frequency float
function UFastNoiseWrapper:SetFrequency(Frequency) end
---@param fractalType EFastNoise_FractalType
function UFastNoiseWrapper:SetFractalType(fractalType) end
---@param distanceFunction EFastNoise_CellularDistanceFunction
function UFastNoiseWrapper:SetDistanceFunction(distanceFunction) end
---@param cellularJitter float
function UFastNoiseWrapper:SetCellularJitter(cellularJitter) end
function UFastNoiseWrapper:IsInitialized() end
function UFastNoiseWrapper:GetSeed() end
function UFastNoiseWrapper:GetReturnType() end
function UFastNoiseWrapper:GetOctaves() end
function UFastNoiseWrapper:GetNoiseType() end
---@param X float
---@param Y float
---@param Z float
function UFastNoiseWrapper:GetNoise3D(X, Y, Z) end
---@param X float
---@param Y float
function UFastNoiseWrapper:GetNoise2D(X, Y) end
function UFastNoiseWrapper:GetLacunarity() end
function UFastNoiseWrapper:GetInterpolation() end
function UFastNoiseWrapper:GetGain() end
function UFastNoiseWrapper:GetFrequency() end
function UFastNoiseWrapper:GetFractalType() end
function UFastNoiseWrapper:GetDistanceFunction() end
function UFastNoiseWrapper:GetCellularJitter() end


