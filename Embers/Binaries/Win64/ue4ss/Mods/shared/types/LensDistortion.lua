---@meta

---@class FLensDistortionCameraModel
---@field K1 float
---@field K2 float
---@field K3 float
---@field P1 float
---@field P2 float
---@field F FVector2D
---@field C FVector2D
local FLensDistortionCameraModel = {}



---@class ULensDistortionBlueprintLibrary : UBlueprintFunctionLibrary
local ULensDistortionBlueprintLibrary = {}

---@param A FLensDistortionCameraModel
---@param B FLensDistortionCameraModel
function ULensDistortionBlueprintLibrary:NotEqual_CompareLensDistortionModels(A, B) end
---@param CameraModel FLensDistortionCameraModel
---@param DistortedHorizontalFOV float
---@param DistortedAspectRatio float
---@param UndistortOverscanFactor float
function ULensDistortionBlueprintLibrary:GetUndistortOverscanFactor(CameraModel, DistortedHorizontalFOV, DistortedAspectRatio, UndistortOverscanFactor) end
---@param A FLensDistortionCameraModel
---@param B FLensDistortionCameraModel
function ULensDistortionBlueprintLibrary:EqualEqual_CompareLensDistortionModels(A, B) end
---@param WorldContextObject UObject
---@param CameraModel FLensDistortionCameraModel
---@param DistortedHorizontalFOV float
---@param DistortedAspectRatio float
---@param UndistortOverscanFactor float
---@param OutputRenderTarget UTextureRenderTarget2D
---@param OutputMultiply float
---@param OutputAdd float
function ULensDistortionBlueprintLibrary:DrawUVDisplacementToRenderTarget(WorldContextObject, CameraModel, DistortedHorizontalFOV, DistortedAspectRatio, UndistortOverscanFactor, OutputRenderTarget, OutputMultiply, OutputAdd) end


