---@meta

---@class AAROriginActor : AActor
local AAROriginActor = {}


---@class AARSharedWorldGameMode : AGameMode
---@field BufferSizePerChunk int32
local AARSharedWorldGameMode = {}

---@param ImageData TArray<uint8>
function AARSharedWorldGameMode:SetPreviewImageData(ImageData) end
function AARSharedWorldGameMode:SetARWorldSharingIsReady() end
---@param ARWorldData TArray<uint8>
function AARSharedWorldGameMode:SetARSharedWorldData(ARWorldData) end
function AARSharedWorldGameMode:GetARSharedWorldGameState() end


---@class AARSharedWorldGameState : AGameState
---@field PreviewImageData TArray<uint8>
---@field ARWorldData TArray<uint8>
---@field PreviewImageBytesTotal int32
---@field ARWorldBytesTotal int32
---@field PreviewImageBytesDelivered int32
---@field ARWorldBytesDelivered int32
local AARSharedWorldGameState = {}

function AARSharedWorldGameState:K2_OnARWorldMapIsReady() end


---@class AARSharedWorldPlayerController : APlayerController
local AARSharedWorldPlayerController = {}

function AARSharedWorldPlayerController:ServerMarkReadyForReceiving() end
---@param Offset int32
---@param Buffer TArray<uint8>
function AARSharedWorldPlayerController:ClientUpdatePreviewImageData(Offset, Buffer) end
---@param Offset int32
---@param Buffer TArray<uint8>
function AARSharedWorldPlayerController:ClientUpdateARWorldData(Offset, Buffer) end
---@param PreviewImageSize int32
---@param ARWorldDataSize int32
function AARSharedWorldPlayerController:ClientInitSharedWorld(PreviewImageSize, ARWorldDataSize) end


---@class AARSkyLight : ASkyLight
---@field CaptureProbe UAREnvironmentCaptureProbe
local AARSkyLight = {}

---@param InCaptureProbe UAREnvironmentCaptureProbe
function AARSkyLight:SetEnvironmentCaptureProbe(InCaptureProbe) end


---@class FARPose2D
---@field SkeletonDefinition FARSkeletonDefinition
---@field JointLocations TArray<FVector2D>
---@field IsJointTracked TArray<boolean>
local FARPose2D = {}



---@class FARPose3D
---@field SkeletonDefinition FARSkeletonDefinition
---@field JointTransforms TArray<FTransform>
---@field IsJointTracked TArray<boolean>
---@field JointTransformSpace EARJointTransformSpace
local FARPose3D = {}



---@class FARSessionStatus
---@field AdditionalInfo FString
---@field Status EARSessionStatus
local FARSessionStatus = {}



---@class FARSharedWorldReplicationState
---@field PreviewImageOffset int32
---@field ARWorldOffset int32
local FARSharedWorldReplicationState = {}



---@class FARSkeletonDefinition
---@field NumJoints int32
---@field JointNames TArray<FName>
---@field ParentIndices TArray<int32>
local FARSkeletonDefinition = {}



---@class FARTraceResult
---@field DistanceFromCamera float
---@field TraceChannel EARLineTraceChannels
---@field LocalToTrackingTransform FTransform
---@field TrackedGeometry UARTrackedGeometry
local FARTraceResult = {}



---@class FARVideoFormat
---@field FPS int32
---@field Width int32
---@field Height int32
local FARVideoFormat = {}



---@class UARBaseAsyncTaskBlueprintProxy : UBlueprintAsyncActionBase
local UARBaseAsyncTaskBlueprintProxy = {}


---@class UARBasicLightEstimate : UARLightEstimate
---@field AmbientIntensityLumens float
---@field AmbientColorTemperatureKelvin float
---@field AmbientColor FLinearColor
local UARBasicLightEstimate = {}

function UARBasicLightEstimate:GetAmbientIntensityLumens() end
function UARBasicLightEstimate:GetAmbientColorTemperatureKelvin() end
function UARBasicLightEstimate:GetAmbientColor() end


---@class UARBlueprintLibrary : UBlueprintFunctionLibrary
local UARBlueprintLibrary = {}

---@param ComponentToUnpin USceneComponent
function UARBlueprintLibrary:UnpinComponent(ComponentToUnpin) end
function UARBlueprintLibrary:StopARSession() end
---@param SessionConfig UARSessionConfig
function UARBlueprintLibrary:StartARSession(SessionConfig) end
---@param InAlignmentTransform FTransform
function UARBlueprintLibrary:SetAlignmentTransform(InAlignmentTransform) end
---@param PinToRemove UARPin
function UARBlueprintLibrary:RemovePin(PinToRemove) end
---@param ComponentToPin USceneComponent
---@param TraceResult FARTraceResult
---@param DebugName FName
function UARBlueprintLibrary:PinComponentToTraceResult(ComponentToPin, TraceResult, DebugName) end
---@param ComponentToPin USceneComponent
---@param PinToWorldTransform FTransform
---@param TrackedGeometry UARTrackedGeometry
---@param DebugName FName
function UARBlueprintLibrary:PinComponent(ComponentToPin, PinToWorldTransform, TrackedGeometry, DebugName) end
function UARBlueprintLibrary:PauseARSession() end
---@param start FVector
---@param End FVector
---@param bTestFeaturePoints boolean
---@param bTestGroundPlane boolean
---@param bTestPlaneExtents boolean
---@param bTestPlaneBoundaryPolygon boolean
function UARBlueprintLibrary:LineTraceTrackedObjects3D(start, End, bTestFeaturePoints, bTestGroundPlane, bTestPlaneExtents, bTestPlaneBoundaryPolygon) end
---@param ScreenCoord FVector2D
---@param bTestFeaturePoints boolean
---@param bTestGroundPlane boolean
---@param bTestPlaneExtents boolean
---@param bTestPlaneBoundaryPolygon boolean
function UARBlueprintLibrary:LineTraceTrackedObjects(ScreenCoord, bTestFeaturePoints, bTestGroundPlane, bTestPlaneExtents, bTestPlaneBoundaryPolygon) end
---@param SessionType EARSessionType
function UARBlueprintLibrary:IsSessionTypeSupported(SessionType) end
---@param SessionType EARSessionType
---@param SessionTrackingFeature EARSessionTrackingFeature
function UARBlueprintLibrary:IsSessionTrackingFeatureSupported(SessionType, SessionTrackingFeature) end
function UARBlueprintLibrary:IsARSupported() end
function UARBlueprintLibrary:GetWorldMappingStatus() end
function UARBlueprintLibrary:GetTrackingQualityReason() end
function UARBlueprintLibrary:GetTrackingQuality() end
---@param SessionType EARSessionType
function UARBlueprintLibrary:GetSupportedVideoFormats(SessionType) end
function UARBlueprintLibrary:GetSessionConfig() end
function UARBlueprintLibrary:GetPointCloud() end
function UARBlueprintLibrary:GetPersonSegmentationImage() end
function UARBlueprintLibrary:GetPersonSegmentationDepthImage() end
function UARBlueprintLibrary:GetCurrentLightEstimate() end
function UARBlueprintLibrary:GetCameraImage() end
function UARBlueprintLibrary:GetCameraDepth() end
function UARBlueprintLibrary:GetARSessionStatus() end
function UARBlueprintLibrary:GetAllTrackedPoses() end
function UARBlueprintLibrary:GetAllTrackedPoints() end
function UARBlueprintLibrary:GetAllTrackedPlanes() end
function UARBlueprintLibrary:GetAllTrackedImages() end
function UARBlueprintLibrary:GetAllTrackedEnvironmentCaptureProbes() end
function UARBlueprintLibrary:GetAllTracked2DPoses() end
function UARBlueprintLibrary:GetAllPins() end
function UARBlueprintLibrary:GetAllGeometries() end
---@param TrackedGeometry UARTrackedGeometry
---@param WorldContextObject UObject
---@param Color FLinearColor
---@param OutlineThickness float
---@param PersistForSeconds float
function UARBlueprintLibrary:DebugDrawTrackedGeometry(TrackedGeometry, WorldContextObject, Color, OutlineThickness, PersistForSeconds) end
---@param ARPin UARPin
---@param WorldContextObject UObject
---@param Color FLinearColor
---@param Scale float
---@param PersistForSeconds float
function UARBlueprintLibrary:DebugDrawPin(ARPin, WorldContextObject, Color, Scale, PersistForSeconds) end
---@param SessionConfig UARSessionConfig
---@param CandidateTexture UTexture2D
---@param FriendlyName FString
---@param PhysicalWidth float
function UARBlueprintLibrary:AddRuntimeCandidateImage(SessionConfig, CandidateTexture, FriendlyName, PhysicalWidth) end
---@param Location FVector
---@param Extent FVector
function UARBlueprintLibrary:AddManualEnvironmentCaptureProbe(Location, Extent) end


---@class UARCandidateImage : UDataAsset
---@field CandidateTexture UTexture2D
---@field FriendlyName FString
---@field Width float
---@field Height float
---@field Orientation EARCandidateImageOrientation
local UARCandidateImage = {}

function UARCandidateImage:GetPhysicalWidth() end
function UARCandidateImage:GetPhysicalHeight() end
function UARCandidateImage:GetOrientation() end
function UARCandidateImage:GetFriendlyName() end
function UARCandidateImage:GetCandidateTexture() end


---@class UARCandidateObject : UDataAsset
---@field CandidateObjectData TArray<uint8>
---@field FriendlyName FString
---@field BoundingBox FBox
local UARCandidateObject = {}

---@param NewName FString
function UARCandidateObject:SetFriendlyName(NewName) end
---@param InCandidateObject TArray<uint8>
function UARCandidateObject:SetCandidateObjectData(InCandidateObject) end
---@param InBoundingBox FBox
function UARCandidateObject:SetBoundingBox(InBoundingBox) end
function UARCandidateObject:GetFriendlyName() end
function UARCandidateObject:GetCandidateObjectData() end
function UARCandidateObject:GetBoundingBox() end


---@class UAREnvironmentCaptureProbe : UARTrackedGeometry
---@field EnvironmentCaptureTexture UAREnvironmentCaptureProbeTexture
local UAREnvironmentCaptureProbe = {}

function UAREnvironmentCaptureProbe:GetExtent() end
function UAREnvironmentCaptureProbe:GetEnvironmentCaptureTexture() end


---@class UAREnvironmentCaptureProbeTexture : UTextureCube
---@field TextureType EARTextureType
---@field Timestamp float
---@field ExternalTextureGuid FGuid
---@field Size FVector2D
local UAREnvironmentCaptureProbeTexture = {}



---@class UARFaceGeometry : UARTrackedGeometry
---@field LookAtTarget FVector
---@field bIsTracked boolean
---@field BlendShapes TMap<EARFaceBlendShape, float>
local UARFaceGeometry = {}

---@param Eye EAREye
function UARFaceGeometry:GetWorldSpaceEyeTransform(Eye) end
---@param Eye EAREye
function UARFaceGeometry:GetLocalSpaceEyeTransform(Eye) end
---@param BlendShape EARFaceBlendShape
function UARFaceGeometry:GetBlendShapeValue(BlendShape) end
function UARFaceGeometry:GetBlendShapes() end


---@class UARGetCandidateObjectAsyncTaskBlueprintProxy : UARBaseAsyncTaskBlueprintProxy
---@field OnSuccess FARGetCandidateObjectAsyncTaskBlueprintProxyOnSuccess
---@field OnFailed FARGetCandidateObjectAsyncTaskBlueprintProxyOnFailed
local UARGetCandidateObjectAsyncTaskBlueprintProxy = {}

---@param WorldContextObject UObject
---@param Location FVector
---@param Extent FVector
function UARGetCandidateObjectAsyncTaskBlueprintProxy:ARGetCandidateObject(WorldContextObject, Location, Extent) end


---@class UARLightEstimate : UObject
local UARLightEstimate = {}


---@class UARPin : UObject
---@field TrackedGeometry UARTrackedGeometry
---@field PinnedComponent USceneComponent
---@field LocalToTrackingTransform FTransform
---@field LocalToAlignedTrackingTransform FTransform
---@field TrackingState EARTrackingState
---@field OnARTrackingStateChanged FARPinOnARTrackingStateChanged
---@field OnARTransformUpdated FARPinOnARTransformUpdated
local UARPin = {}

function UARPin:GetTrackingState() end
function UARPin:GetTrackedGeometry() end
function UARPin:GetPinnedComponent() end
function UARPin:GetLocalToWorldTransform() end
function UARPin:GetLocalToTrackingTransform() end
function UARPin:GetDebugName() end
---@param World UWorld
---@param Color FLinearColor
---@param Scale float
---@param PersistForSeconds float
function UARPin:DebugDraw(World, Color, Scale, PersistForSeconds) end


---@class UARPlaneGeometry : UARTrackedGeometry
---@field Orientation EARPlaneOrientation
---@field Center FVector
---@field Extent FVector
---@field SubsumedBy UARPlaneGeometry
local UARPlaneGeometry = {}

function UARPlaneGeometry:GetSubsumedBy() end
function UARPlaneGeometry:GetOrientation() end
function UARPlaneGeometry:GetExtent() end
function UARPlaneGeometry:GetCenter() end
function UARPlaneGeometry:GetBoundaryPolygonInLocalSpace() end


---@class UARSaveWorldAsyncTaskBlueprintProxy : UARBaseAsyncTaskBlueprintProxy
---@field OnSuccess FARSaveWorldAsyncTaskBlueprintProxyOnSuccess
---@field OnFailed FARSaveWorldAsyncTaskBlueprintProxyOnFailed
local UARSaveWorldAsyncTaskBlueprintProxy = {}

---@param WorldContextObject UObject
function UARSaveWorldAsyncTaskBlueprintProxy:ARSaveWorld(WorldContextObject) end


---@class UARSessionConfig : UDataAsset
---@field bGenerateMeshDataFromTrackedGeometry boolean
---@field bGenerateCollisionForMeshData boolean
---@field bGenerateNavMeshForMeshData boolean
---@field bUseMeshDataForOcclusion boolean
---@field bRenderMeshDataInWireframe boolean
---@field bTrackSceneObjects boolean
---@field bUsePersonSegmentationForOcclusion boolean
---@field WorldAlignment EARWorldAlignment
---@field SessionType EARSessionType
---@field PlaneDetectionMode EARPlaneDetectionMode
---@field bHorizontalPlaneDetection boolean
---@field bVerticalPlaneDetection boolean
---@field bEnableAutoFocus boolean
---@field LightEstimationMode EARLightEstimationMode
---@field FrameSyncMode EARFrameSyncMode
---@field bEnableAutomaticCameraOverlay boolean
---@field bEnableAutomaticCameraTracking boolean
---@field bResetCameraTracking boolean
---@field bResetTrackedObjects boolean
---@field CandidateImages TArray<UARCandidateImage>
---@field MaxNumSimultaneousImagesTracked int32
---@field EnvironmentCaptureProbeType EAREnvironmentCaptureProbeType
---@field WorldMapData TArray<uint8>
---@field CandidateObjects TArray<UARCandidateObject>
---@field DesiredVideoFormat FARVideoFormat
---@field FaceTrackingDirection EARFaceTrackingDirection
---@field FaceTrackingUpdate EARFaceTrackingUpdate
---@field SerializedARCandidateImageDatabase TArray<uint8>
---@field EnabledSessionTrackingFeature EARSessionTrackingFeature
local UARSessionConfig = {}

function UARSessionConfig:ShouldResetTrackedObjects() end
function UARSessionConfig:ShouldResetCameraTracking() end
function UARSessionConfig:ShouldRenderCameraOverlay() end
function UARSessionConfig:ShouldEnableCameraTracking() end
function UARSessionConfig:ShouldEnableAutoFocus() end
---@param WorldMapData TArray<uint8>
function UARSessionConfig:SetWorldMapData(WorldMapData) end
---@param InSessionTrackingFeature EARSessionTrackingFeature
function UARSessionConfig:SetSessionTrackingFeatureToEnable(InSessionTrackingFeature) end
---@param bNewValue boolean
function UARSessionConfig:SetResetTrackedObjects(bNewValue) end
---@param bNewValue boolean
function UARSessionConfig:SetResetCameraTracking(bNewValue) end
---@param InUpdate EARFaceTrackingUpdate
function UARSessionConfig:SetFaceTrackingUpdate(InUpdate) end
---@param InDirection EARFaceTrackingDirection
function UARSessionConfig:SetFaceTrackingDirection(InDirection) end
---@param bNewValue boolean
function UARSessionConfig:SetEnableAutoFocus(bNewValue) end
---@param NewFormat FARVideoFormat
function UARSessionConfig:SetDesiredVideoFormat(NewFormat) end
---@param InCandidateObjects TArray<UARCandidateObject>
function UARSessionConfig:SetCandidateObjectList(InCandidateObjects) end
function UARSessionConfig:GetWorldMapData() end
function UARSessionConfig:GetWorldAlignment() end
function UARSessionConfig:GetSessionType() end
function UARSessionConfig:GetPlaneDetectionMode() end
function UARSessionConfig:GetMaxNumSimultaneousImagesTracked() end
function UARSessionConfig:GetLightEstimationMode() end
function UARSessionConfig:GetFrameSyncMode() end
function UARSessionConfig:GetFaceTrackingUpdate() end
function UARSessionConfig:GetFaceTrackingDirection() end
function UARSessionConfig:GetEnvironmentCaptureProbeType() end
function UARSessionConfig:GetEnabledSessionTrackingFeature() end
function UARSessionConfig:GetDesiredVideoFormat() end
function UARSessionConfig:GetCandidateObjectList() end
function UARSessionConfig:GetCandidateImageList() end
---@param CandidateObject UARCandidateObject
function UARSessionConfig:AddCandidateObject(CandidateObject) end
---@param NewCandidateImage UARCandidateImage
function UARSessionConfig:AddCandidateImage(NewCandidateImage) end


---@class UARTexture : UTexture
---@field TextureType EARTextureType
---@field Timestamp float
---@field ExternalTextureGuid FGuid
---@field Size FVector2D
local UARTexture = {}



---@class UARTextureCameraDepth : UARTexture
---@field DepthQuality EARDepthQuality
---@field DepthAccuracy EARDepthAccuracy
---@field bIsTemporallySmoothed boolean
local UARTextureCameraDepth = {}



---@class UARTextureCameraImage : UARTexture
local UARTextureCameraImage = {}


---@class UARTraceResultDummy : UObject
local UARTraceResultDummy = {}


---@class UARTraceResultLibrary : UBlueprintFunctionLibrary
local UARTraceResultLibrary = {}

---@param TraceResult FARTraceResult
function UARTraceResultLibrary:GetTrackedGeometry(TraceResult) end
---@param TraceResult FARTraceResult
function UARTraceResultLibrary:GetTraceChannel(TraceResult) end
---@param TraceResult FARTraceResult
function UARTraceResultLibrary:GetLocalToWorldTransform(TraceResult) end
---@param TraceResult FARTraceResult
function UARTraceResultLibrary:GetLocalToTrackingTransform(TraceResult) end
---@param TraceResult FARTraceResult
function UARTraceResultLibrary:GetDistanceFromCamera(TraceResult) end


---@class UARTrackableNotifyComponent : UActorComponent
---@field OnAddTrackedGeometry FARTrackableNotifyComponentOnAddTrackedGeometry
---@field OnUpdateTrackedGeometry FARTrackableNotifyComponentOnUpdateTrackedGeometry
---@field OnRemoveTrackedGeometry FARTrackableNotifyComponentOnRemoveTrackedGeometry
---@field OnAddTrackedPlane FARTrackableNotifyComponentOnAddTrackedPlane
---@field OnUpdateTrackedPlane FARTrackableNotifyComponentOnUpdateTrackedPlane
---@field OnRemoveTrackedPlane FARTrackableNotifyComponentOnRemoveTrackedPlane
---@field OnAddTrackedPoint FARTrackableNotifyComponentOnAddTrackedPoint
---@field OnUpdateTrackedPoint FARTrackableNotifyComponentOnUpdateTrackedPoint
---@field OnRemoveTrackedPoint FARTrackableNotifyComponentOnRemoveTrackedPoint
---@field OnAddTrackedImage FARTrackableNotifyComponentOnAddTrackedImage
---@field OnUpdateTrackedImage FARTrackableNotifyComponentOnUpdateTrackedImage
---@field OnRemoveTrackedImage FARTrackableNotifyComponentOnRemoveTrackedImage
---@field OnAddTrackedFace FARTrackableNotifyComponentOnAddTrackedFace
---@field OnUpdateTrackedFace FARTrackableNotifyComponentOnUpdateTrackedFace
---@field OnRemoveTrackedFace FARTrackableNotifyComponentOnRemoveTrackedFace
---@field OnAddTrackedEnvProbe FARTrackableNotifyComponentOnAddTrackedEnvProbe
---@field OnUpdateTrackedEnvProbe FARTrackableNotifyComponentOnUpdateTrackedEnvProbe
---@field OnRemoveTrackedEnvProbe FARTrackableNotifyComponentOnRemoveTrackedEnvProbe
---@field OnAddTrackedObject FARTrackableNotifyComponentOnAddTrackedObject
---@field OnUpdateTrackedObject FARTrackableNotifyComponentOnUpdateTrackedObject
---@field OnRemoveTrackedObject FARTrackableNotifyComponentOnRemoveTrackedObject
local UARTrackableNotifyComponent = {}



---@class UARTrackedGeometry : UObject
---@field UniqueId FGuid
---@field LocalToTrackingTransform FTransform
---@field LocalToAlignedTrackingTransform FTransform
---@field TrackingState EARTrackingState
---@field UnderlyingMesh UMRMeshComponent
---@field ObjectClassification EARObjectClassification
---@field LastUpdateFrameNumber int32
---@field DebugName FName
local UARTrackedGeometry = {}

function UARTrackedGeometry:IsTracked() end
function UARTrackedGeometry:GetUnderlyingMesh() end
function UARTrackedGeometry:GetTrackingState() end
function UARTrackedGeometry:GetObjectClassification() end
function UARTrackedGeometry:GetLocalToWorldTransform() end
function UARTrackedGeometry:GetLocalToTrackingTransform() end
function UARTrackedGeometry:GetLastUpdateTimestamp() end
function UARTrackedGeometry:GetLastUpdateFrameNumber() end
function UARTrackedGeometry:GetDebugName() end


---@class UARTrackedImage : UARTrackedGeometry
---@field DetectedImage UARCandidateImage
---@field EstimatedSize FVector2D
local UARTrackedImage = {}

function UARTrackedImage:GetEstimateSize() end
function UARTrackedImage:GetDetectedImage() end


---@class UARTrackedObject : UARTrackedGeometry
---@field DetectedObject UARCandidateObject
local UARTrackedObject = {}

function UARTrackedObject:GetDetectedObject() end


---@class UARTrackedPoint : UARTrackedGeometry
local UARTrackedPoint = {}


---@class UARTrackedPose : UARTrackedGeometry
local UARTrackedPose = {}

function UARTrackedPose:GetTrackedPoseData() end


---@class UARTrackedQRCode : UARTrackedImage
---@field QRCode FString
---@field Version int32
local UARTrackedQRCode = {}



---@class UARTypesDummyClass : UObject
local UARTypesDummyClass = {}


