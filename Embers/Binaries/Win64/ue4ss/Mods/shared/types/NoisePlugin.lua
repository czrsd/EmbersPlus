---@meta

---@class UNoiseBlueprintFunctionLibrary : UBlueprintFunctionLibrary
local UNoiseBlueprintFunctionLibrary = {}

---@param NoiseValue1 float
---@param NoiseValue2 float
---@param ControlNoise float
---@param Interpolation ESelectInterpType
---@param Falloff float
---@param Threshold float
---@param Steps int32
function UNoiseBlueprintFunctionLibrary:SelectNoise(NoiseValue1, NoiseValue2, ControlNoise, Interpolation, Falloff, Threshold, Steps) end
---@param NoiseValue1 float
---@param NoiseValue2 float
---@param NoiseValue3 float
---@param ControlNoise float
---@param Interpolation ESelectInterpType
---@param Falloff float
---@param LowerThreshold float
---@param UpperThreshold float
---@param Steps int32
function UNoiseBlueprintFunctionLibrary:Select3Noise(NoiseValue1, NoiseValue2, NoiseValue3, ControlNoise, Interpolation, Falloff, LowerThreshold, UpperThreshold, Steps) end
---@param NoiseValue float
---@param Scale float
---@param Bias float
function UNoiseBlueprintFunctionLibrary:ScaleBiasNoise(NoiseValue, Scale, Bias) end
---@param NoiseValue1 float
---@param NoiseValue2 float
---@param Interpolation ESelectInterpType
---@param Origin FVector
---@param Radius float
---@param Falloff float
---@param Steps int32
---@param Coordinates FVector
function UNoiseBlueprintFunctionLibrary:RadialNoise(NoiseValue1, NoiseValue2, Interpolation, Origin, Radius, Falloff, Steps, Coordinates) end
---@param Seed int32
---@param Perturb float
---@param Frequency float
---@param lacunarity float
---@param Gain float
---@param octaves int32
---@param Interpolation EInterp
---@param Coordinates FVector
---@param OutCoordinates FVector
function UNoiseBlueprintFunctionLibrary:GradientPerturbFractal3D(Seed, Perturb, Frequency, lacunarity, Gain, octaves, Interpolation, Coordinates, OutCoordinates) end
---@param Seed int32
---@param Perturb float
---@param Frequency float
---@param lacunarity float
---@param Gain float
---@param octaves int32
---@param Interpolation EInterp
---@param Coordinates FVector2D
---@param OutCoordinates FVector2D
function UNoiseBlueprintFunctionLibrary:GradientPerturbFractal2D(Seed, Perturb, Frequency, lacunarity, Gain, octaves, Interpolation, Coordinates, OutCoordinates) end
---@param Seed int32
---@param Perturb float
---@param Frequency float
---@param Interpolation EInterp
---@param Coordinates FVector
---@param OutCoordinates FVector
function UNoiseBlueprintFunctionLibrary:GradientPerturb3D(Seed, Perturb, Frequency, Interpolation, Coordinates, OutCoordinates) end
---@param Seed int32
---@param Perturb float
---@param Frequency float
---@param Interpolation EInterp
---@param Coordinates FVector2D
---@param OutCoordinates FVector2D
function UNoiseBlueprintFunctionLibrary:GradientPerturb2D(Seed, Perturb, Frequency, Interpolation, Coordinates, OutCoordinates) end
---@param Seed int32
---@param Cooordinates FVector4
function UNoiseBlueprintFunctionLibrary:GetWhiteNoise4D(Seed, Cooordinates) end
---@param Seed int32
---@param Coordinates FVector
function UNoiseBlueprintFunctionLibrary:GetWhiteNoise3D(Seed, Coordinates) end
---@param Seed int32
---@param Coordinates FVector2D
function UNoiseBlueprintFunctionLibrary:GetWhiteNoise2D(Seed, Coordinates) end
---@param Seed int32
---@param Frequency float
---@param lacunarity float
---@param Gain float
---@param octaves int32
---@param Interpolation EInterp
---@param fractalType EFractalType
---@param Coordinates FVector
function UNoiseBlueprintFunctionLibrary:GetValueFractal3D(Seed, Frequency, lacunarity, Gain, octaves, Interpolation, fractalType, Coordinates) end
---@param Seed int32
---@param Frequency float
---@param lacunarity float
---@param Gain float
---@param octaves int32
---@param Interpolation EInterp
---@param fractalType EFractalType
---@param Coordinates FVector2D
function UNoiseBlueprintFunctionLibrary:GetValueFractal2D(Seed, Frequency, lacunarity, Gain, octaves, Interpolation, fractalType, Coordinates) end
---@param Seed int32
---@param Frequency float
---@param Interpolation EInterp
---@param Coordinates FVector
function UNoiseBlueprintFunctionLibrary:GetValue3D(Seed, Frequency, Interpolation, Coordinates) end
---@param Seed int32
---@param Frequency float
---@param Interpolation EInterp
---@param Coordinates FVector2D
function UNoiseBlueprintFunctionLibrary:GetValue2D(Seed, Frequency, Interpolation, Coordinates) end
---@param Seed int32
---@param lacunarity float
---@param Gain float
---@param octaves int32
---@param Coordinates FVector2D
function UNoiseBlueprintFunctionLibrary:GetSimplexFractalBlend(Seed, lacunarity, Gain, octaves, Coordinates) end
---@param Seed int32
---@param Frequency float
---@param lacunarity float
---@param Gain float
---@param octaves int32
---@param fractalType EFractalType
---@param Coordinates FVector
function UNoiseBlueprintFunctionLibrary:GetSimplexFractal3D(Seed, Frequency, lacunarity, Gain, octaves, fractalType, Coordinates) end
---@param Seed int32
---@param Frequency float
---@param lacunarity float
---@param Gain float
---@param octaves int32
---@param fractalType EFractalType
---@param Coordinates FVector2D
function UNoiseBlueprintFunctionLibrary:GetSimplexFractal2D(Seed, Frequency, lacunarity, Gain, octaves, fractalType, Coordinates) end
---@param Seed int32
---@param Frequency float
---@param Coordinates FVector4
function UNoiseBlueprintFunctionLibrary:GetSimplex4D(Seed, Frequency, Coordinates) end
---@param Seed int32
---@param Frequency float
---@param Coordinates FVector
function UNoiseBlueprintFunctionLibrary:GetSimplex3D(Seed, Frequency, Coordinates) end
---@param Seed int32
---@param Frequency float
---@param Coordinates FVector2D
function UNoiseBlueprintFunctionLibrary:GetSimplex2D(Seed, Frequency, Coordinates) end
---@param Seed int32
---@param Frequency float
---@param lacunarity float
---@param Gain float
---@param octaves int32
---@param Interpolation EInterp
---@param fractalType EFractalType
---@param Coordinates FVector
function UNoiseBlueprintFunctionLibrary:GetPerlinFractal3D(Seed, Frequency, lacunarity, Gain, octaves, Interpolation, fractalType, Coordinates) end
---@param Seed int32
---@param Frequency float
---@param lacunarity float
---@param Gain float
---@param octaves int32
---@param Interpolation EInterp
---@param fractalType EFractalType
---@param Coordinates FVector2D
function UNoiseBlueprintFunctionLibrary:GetPerlinFractal2D(Seed, Frequency, lacunarity, Gain, octaves, Interpolation, fractalType, Coordinates) end
---@param Seed int32
---@param Frequency float
---@param Interpolation EInterp
---@param Coordinates FVector
function UNoiseBlueprintFunctionLibrary:GetPerlin3D(Seed, Frequency, Interpolation, Coordinates) end
---@param Seed int32
---@param Frequency float
---@param Interpolation EInterp
---@param Coordinates FVector2D
function UNoiseBlueprintFunctionLibrary:GetPerlin2D(Seed, Frequency, Interpolation, Coordinates) end
---@param Seed int32
---@param Frequency float
---@param lacunarity float
---@param Gain float
---@param octaves int32
---@param fractalType EFractalType
---@param Coordinates FVector
function UNoiseBlueprintFunctionLibrary:GetCubicFractal3D(Seed, Frequency, lacunarity, Gain, octaves, fractalType, Coordinates) end
---@param Seed int32
---@param Frequency float
---@param lacunarity float
---@param Gain float
---@param octaves int32
---@param fractalType EFractalType
---@param Coordinates FVector2D
function UNoiseBlueprintFunctionLibrary:GetCubicFractal2D(Seed, Frequency, lacunarity, Gain, octaves, fractalType, Coordinates) end
---@param Seed int32
---@param Frequency float
---@param Coordinates FVector
function UNoiseBlueprintFunctionLibrary:GetCubic3D(Seed, Frequency, Coordinates) end
---@param Seed int32
---@param Frequency float
---@param Coordinates FVector2D
function UNoiseBlueprintFunctionLibrary:GetCubic2D(Seed, Frequency, Coordinates) end
---@param NoiseValue1 float
---@param NoiseValue2 float
---@param ControlNoise float
---@param BlendCurve UCurveFloat
function UNoiseBlueprintFunctionLibrary:BlendNoise(NoiseValue1, NoiseValue2, ControlNoise, BlendCurve) end
---@param NoiseValue1 float
---@param NoiseValue2 float
---@param MaskNoise float
---@param Threshold float
function UNoiseBlueprintFunctionLibrary:AddNoise(NoiseValue1, NoiseValue2, MaskNoise, Threshold) end


