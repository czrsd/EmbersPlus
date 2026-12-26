---@meta

---@class ACompositingElement : AComposurePipelineBaseActor
---@field CompositingTarget UComposureCompositingTargetComponent
---@field PostProcessProxy UComposurePostProcessingPassProxy
---@field Inputs TArray<UCompositingElementInput>
---@field TransformPasses TArray<UCompositingElementTransform>
---@field Outputs TArray<UCompositingElementOutput>
---@field CameraSource ESceneCameraLinkType
---@field TargetCameraActor TLazyObjectPtr<ACameraActor>
---@field ResolutionSource EInheritedSourceType
---@field RenderResolution FIntPoint
---@field RenderFormat ETextureRenderTargetFormat
---@field bUseSharedTargetPool boolean
---@field FreezeFrameMask int32
---@field OnTransformPassRendered_BP FCompositingElementOnTransformPassRendered_BP
---@field OnFinalPassRendered_BP FCompositingElementOnFinalPassRendered_BP
---@field CompShotIdName FName
---@field Parent ACompositingElement
---@field ChildLayers TArray<ACompositingElement>
---@field OutputOpacity float
---@field UserConstructedInputs TMap<UCompositingElementInput, ECompPassConstructionType>
---@field UserConstructedTransforms TMap<UCompositingElementTransform, ECompPassConstructionType>
---@field UserConstructedOutputs TMap<UCompositingElementOutput, ECompPassConstructionType>
---@field InternalInputs TArray<UCompositingElementInput>
---@field InternalTransformPasses TArray<UCompositingElementTransform>
---@field InternalOutputs TArray<UCompositingElementOutput>
---@field InternalAlphaPass UAlphaTransformPass
local ACompositingElement = {}

---@param PickingTarget UTextureRenderTarget2D
function ACompositingElement:SetEditorColorPickingTarget(PickingTarget) end
---@param PickerDisplayImage UTexture
function ACompositingElement:SetEditorColorPickerDisplayImage(PickerDisplayImage) end
---@param ReferenceName FName
---@param RenderPercentage float
---@param UsageTag ETargetUsageFlags
function ACompositingElement:RequestNamedRenderTarget(ReferenceName, RenderPercentage, UsageTag) end
---@param CompMaterial FCompositingMaterial
---@param RenderTarget UTextureRenderTarget2D
---@param ResultLookupName FName
function ACompositingElement:RenderCompositingMaterialToTarget(CompMaterial, RenderTarget, ResultLookupName) end
---@param CompMaterial FCompositingMaterial
---@param RenderScale float
---@param ResultLookupName FName
---@param UsageTag ETargetUsageFlags
function ACompositingElement:RenderCompositingMaterial(CompMaterial, RenderScale, ResultLookupName, UsageTag) end
---@param bCameraCutThisFrame boolean
function ACompositingElement:RenderCompElement(bCameraCutThisFrame) end
---@param OwnedTarget UTextureRenderTarget2D
function ACompositingElement:ReleaseOwnedTarget(OwnedTarget) end
---@param ReferenceName FName
---@param PassResult UTexture
---@param bSetAsLatestRenderResult boolean
function ACompositingElement:RegisterPassResult(ReferenceName, PassResult, bSetAsLatestRenderResult) end
function ACompositingElement:GetTransformsList() end
function ACompositingElement:GetRenderResolution() end
function ACompositingElement:GetOutputsList() end
function ACompositingElement:GetLatestRenderResult() end
function ACompositingElement:GetInputsList() end
function ACompositingElement:GetCompElementName() end
---@param TransformType TSubclassOf<UCompositingElementTransform>
---@param PassResult UTexture
---@param OptionalPassName FName
function ACompositingElement:FindTransformPass(TransformType, PassResult, OptionalPassName) end
function ACompositingElement:FindTargetCamera() end
---@param OutputType TSubclassOf<UCompositingElementOutput>
---@param OptionalPassName FName
function ACompositingElement:FindOutputPass(OutputType, OptionalPassName) end
---@param PassName FName
---@param bSearchSubElements boolean
function ACompositingElement:FindNamedRenderResult(PassName, bSearchSubElements) end
---@param InputType TSubclassOf<UCompositingElementInput>
---@param PassResult UTexture
---@param OptionalPassName FName
function ACompositingElement:FindInputPass(InputType, PassResult, OptionalPassName) end
---@param PassName FName
---@param TransformType TSubclassOf<UCompositingElementTransform>
function ACompositingElement:AddNewTransformPass(PassName, TransformType) end
---@param PassName FName
---@param OutputType TSubclassOf<UCompositingElementOutput>
function ACompositingElement:AddNewOutputPass(PassName, OutputType) end
---@param PassName FName
---@param InputType TSubclassOf<UCompositingElementInput>
function ACompositingElement:AddNewInputPass(PassName, InputType) end


---@class AComposurePipelineBaseActor : AActor
---@field bAutoRun boolean
local AComposurePipelineBaseActor = {}

---@param bNewAutoRunVal boolean
function AComposurePipelineBaseActor:SetAutoRun(bNewAutoRunVal) end
function AComposurePipelineBaseActor:IsActivelyRunning() end
---@param bCameraCutThisFrame boolean
function AComposurePipelineBaseActor:EnqueueRendering(bCameraCutThisFrame) end


---@class FCompositingMaterial : FCompositingParamPayload
---@field Material UMaterialInterface
---@field ParamPassMappings TMap<FName, FName>
---@field RequiredMaterialParams TMap<FName, FNamedCompMaterialParam>
---@field CachedMID UMaterialInstanceDynamic
local FCompositingMaterial = {}



---@class FCompositingParamPayload
---@field ScalarParamOverrides TMap<FName, float>
---@field VectorParamOverrides TMap<FName, FLinearColor>
local FCompositingParamPayload = {}



---@class FComposurePostMoveSettings
---@field Pivot FVector2D
---@field Translation FVector2D
---@field RotationAngle float
---@field Scale float
local FComposurePostMoveSettings = {}



---@class FComposureUVMapSettings
---@field PreUVDisplacementMatrix FMatrix
---@field PostUVDisplacementMatrix FMatrix
---@field DisplacementDecodeParameters FVector2D
---@field DisplacementTexture UTexture
---@field bUseDisplacementBlueAndAlphaChannels boolean
local FComposureUVMapSettings = {}



---@class FMovieSceneComposureExportPass
---@field TransformPassName FName
---@field bRenamePass boolean
---@field ExportedAs FName
local FMovieSceneComposureExportPass = {}



---@class FMovieSceneComposureExportSectionTemplate : FMovieSceneEvalTemplate
---@field Pass FMovieSceneComposureExportPass
local FMovieSceneComposureExportSectionTemplate = {}



---@class FMovieSceneComposurePostMoveSettingsSectionTemplate : FMovieScenePropertySectionTemplate
---@field Pivot FMovieSceneFloatChannel
---@field Translation FMovieSceneFloatChannel
---@field RotationAngle FMovieSceneFloatChannel
---@field Scale FMovieSceneFloatChannel
---@field BlendType EMovieSceneBlendType
local FMovieSceneComposurePostMoveSettingsSectionTemplate = {}



---@class FNamedCompMaterialParam
---@field ParamName FName
local FNamedCompMaterialParam = {}



---@class ICompEditorImagePreviewInterface : IInterface
local ICompEditorImagePreviewInterface = {}


---@class ICompImageColorPickerInterface : ICompEditorImagePreviewInterface
local ICompImageColorPickerInterface = {}


---@class ICompositingInputInterface : IInterface
local ICompositingInputInterface = {}

---@param Proxy UCompositingInputInterfaceProxy
function ICompositingInputInterface:OnFrameEnd(Proxy) end
---@param Proxy UCompositingInputInterfaceProxy
---@param bCameraCutThisFrame boolean
function ICompositingInputInterface:OnFrameBegin(Proxy, bCameraCutThisFrame) end
---@param Proxy UCompositingInputInterfaceProxy
function ICompositingInputInterface:GenerateInput(Proxy) end


---@class ICompositingTextureLookupTable : IInterface
local ICompositingTextureLookupTable = {}

---@param LookupName FName
---@param OutTexture UTexture
function ICompositingTextureLookupTable:FindNamedPassResult(LookupName, OutTexture) end


---@class IComposurePlayerCompositingInterface : IInterface
local IComposurePlayerCompositingInterface = {}


---@class IMovieSceneComposureExportClient : IInterface
local IMovieSceneComposureExportClient = {}

---@param ExportInitializer UMovieSceneComposureExportInitializer
function IMovieSceneComposureExportClient:InitializeForExport(ExportInitializer) end


---@class UAlphaTransformPass : UCompositingElementTransform
---@field AlphaScale float
---@field DefaultMaterial UMaterialInterface
---@field AlphaTransformMID UMaterialInstanceDynamic
local UAlphaTransformPass = {}



---@class UColorConverterOutputPass : UCompositingElementOutput
---@field ColorConverter UCompositingElementTransform
---@field DefaultConverterClass TSubclassOf<UCompositingElementTransform>
local UColorConverterOutputPass = {}



---@class UCompositingElementInput : UCompositingElementPass
---@field bIntermediate boolean
local UCompositingElementInput = {}

function UCompositingElementInput:GenerateInput() end


---@class UCompositingElementMaterialPass : UCompositingPostProcessPass
---@field Material FCompositingMaterial
local UCompositingElementMaterialPass = {}

---@param Mid UMaterialInstanceDynamic
function UCompositingElementMaterialPass:ApplyMaterialParams(Mid) end


---@class UCompositingElementOutput : UCompositingElementPass
local UCompositingElementOutput = {}

---@param FinalResult UTexture
---@param PostProcessProxy UComposurePostProcessingPassProxy
function UCompositingElementOutput:RelayOutput(FinalResult, PostProcessProxy) end


---@class UCompositingElementPass : UObject
---@field bEnabled boolean
---@field PassName FName
local UCompositingElementPass = {}

---@param bEnabledIn boolean
function UCompositingElementPass:SetPassEnabled(bEnabledIn) end
function UCompositingElementPass:Reset() end
---@param Dimensions FIntPoint
---@param Format ETextureRenderTargetFormat
function UCompositingElementPass:RequestRenderTarget(Dimensions, Format) end
---@param RenderScale float
function UCompositingElementPass:RequestNativelyFormattedTarget(RenderScale) end
---@param AssignedTarget UTextureRenderTarget2D
function UCompositingElementPass:ReleaseRenderTarget(AssignedTarget) end
function UCompositingElementPass:OnFrameEnd() end
---@param bCameraCutThisFrame boolean
function UCompositingElementPass:OnFrameBegin(bCameraCutThisFrame) end
function UCompositingElementPass:OnEnabled() end
function UCompositingElementPass:OnDisabled() end


---@class UCompositingElementTransform : UCompositingElementPass
---@field bIntermediate boolean
local UCompositingElementTransform = {}

---@param PassLookupName FName
function UCompositingElementTransform:FindNamedPrePassResult(PassLookupName) end
---@param Input UTexture
---@param PostProcessProxy UComposurePostProcessingPassProxy
---@param TargetCamera ACameraActor
function UCompositingElementTransform:ApplyTransform(Input, PostProcessProxy, TargetCamera) end


---@class UCompositingInputInterfaceProxy : UCompositingElementInput
---@field CompositingInput TScriptInterface<ICompositingInputInterface>
local UCompositingInputInterfaceProxy = {}



---@class UCompositingMediaCaptureOutput : UColorConverterOutputPass
---@field CaptureOutput UMediaOutput
---@field ActiveCapture UMediaCapture
local UCompositingMediaCaptureOutput = {}



---@class UCompositingMediaInput : UCompositingElementInput
---@field MediaTransformMaterial FCompositingMaterial
---@field DefaultMaterial UMaterialInterface
---@field DefaultTestPlateMaterial UMaterialInterface
---@field FallbackMID UMaterialInstanceDynamic
local UCompositingMediaInput = {}



---@class UCompositingOpenColorIOPass : UCompositingElementTransform
---@field ColorConversionSettings FOpenColorIOColorConversionSettings
local UCompositingOpenColorIOPass = {}



---@class UCompositingPickerAsyncTask : UBlueprintAsyncActionBase
---@field OnPick FCompositingPickerAsyncTaskOnPick
---@field OnCancel FCompositingPickerAsyncTaskOnCancel
---@field OnAccept FCompositingPickerAsyncTaskOnAccept
---@field PickerTarget UTextureRenderTarget2D
---@field PickerDisplayImage UTexture
local UCompositingPickerAsyncTask = {}

---@param PickerTarget UTextureRenderTarget2D
---@param DisplayImage UTexture
---@param WindowTitle FText
---@param bAverageColorOnDrag boolean
---@param bUseImplicitGamma boolean
function UCompositingPickerAsyncTask:OpenCompositingPicker(PickerTarget, DisplayImage, WindowTitle, bAverageColorOnDrag, bUseImplicitGamma) end


---@class UCompositingPostProcessPass : UCompositingElementTransform
---@field RenderScale float
---@field PostProcessPasses TArray<UComposurePostProcessPassPolicy>
local UCompositingPostProcessPass = {}



---@class UCompositingTonemapPass : UCompositingElementTransform
---@field ColorGradingSettings FColorGradingSettings
---@field FilmStockSettings FFilmStockSettings
---@field ChromaticAberration float
---@field TonemapPolicy UComposureTonemapperPassPolicy
local UCompositingTonemapPass = {}



---@class UComposureBlueprintLibrary : UBlueprintFunctionLibrary
local UComposureBlueprintLibrary = {}

---@param UVMapSettings FComposureUVMapSettings
---@param Material UMaterialInstanceDynamic
function UComposureBlueprintLibrary:SetUVMapSettingsToMaterialParameters(UVMapSettings, Material) end
---@param In FVector2D
---@param Out FVector2D
function UComposureBlueprintLibrary:InvertUVDisplacementMapEncodingParameters(In, Out) end
---@param ChromaticAberrationAmount float
---@param RedGreenUVFactors FVector2D
function UComposureBlueprintLibrary:GetRedGreenUVFactorsFromChromaticAberration(ChromaticAberrationAmount, RedGreenUVFactors) end
---@param PostMoveSettings FComposurePostMoveSettings
---@param HorizontalFOVAngle float
---@param AspectRatio float
---@param ProjectionMatrix FMatrix
function UComposureBlueprintLibrary:GetProjectionMatrixFromPostMoveSettings(PostMoveSettings, HorizontalFOVAngle, AspectRatio, ProjectionMatrix) end
---@param PlayerCameraManager APlayerCameraManager
---@param DisplayGamma float
function UComposureBlueprintLibrary:GetPlayerDisplayGamma(PlayerCameraManager, DisplayGamma) end
---@param PostMoveSettings FComposurePostMoveSettings
---@param AspectRatio float
---@param CropingUVTransformationMatrix FMatrix
---@param UncropingUVTransformationMatrix FMatrix
function UComposureBlueprintLibrary:GetCroppingUVTransformationMatrixFromPostMoveSettings(PostMoveSettings, AspectRatio, CropingUVTransformationMatrix, UncropingUVTransformationMatrix) end
---@param WorldContextObject UObject
function UComposureBlueprintLibrary:CreatePlayerCompositingTarget(WorldContextObject) end
---@param SrcCamera UCameraComponent
---@param DstCaptureComponent USceneCaptureComponent2D
function UComposureBlueprintLibrary:CopyCameraSettingsToSceneCapture(SrcCamera, DstCaptureComponent) end


---@class UComposureCompositingTargetComponent : UActorComponent
---@field DisplayTexture UTexture
local UComposureCompositingTargetComponent = {}

---@param DisplayTexture UTexture
function UComposureCompositingTargetComponent:SetDisplayTexture(DisplayTexture) end
function UComposureCompositingTargetComponent:GetDisplayTexture() end


---@class UComposureGameSettings : UObject
---@field StaticVideoPlateDebugImage FSoftObjectPath
---@field bSceneCapWarnOfMissingCam boolean
---@field FallbackCompositingTexture FSoftObjectPath
---@field FallbackCompositingTextureObj UTexture
local UComposureGameSettings = {}



---@class UComposureLensBloomPass : UComposurePostProcessPass
---@field Settings FLensBloomSettings
---@field TonemapperReplacingMID UMaterialInstanceDynamic
local UComposureLensBloomPass = {}

---@param Material UMaterialInstanceDynamic
function UComposureLensBloomPass:SetTonemapperReplacingMaterial(Material) end
function UComposureLensBloomPass:BloomToRenderTarget() end


---@class UComposureLensBloomPassPolicy : UComposurePostProcessPassPolicy
---@field Settings FLensBloomSettings
---@field ReplacementMaterial UMaterialInterface
---@field BloomIntensityParamName FName
---@field TonemapperReplacmentMID UMaterialInstanceDynamic
local UComposureLensBloomPassPolicy = {}



---@class UComposurePlayerCompositingCameraModifier : UCameraModifier
---@field Target TScriptInterface<IComposurePlayerCompositingInterface>
local UComposurePlayerCompositingCameraModifier = {}



---@class UComposurePlayerCompositingTarget : UObject
---@field PlayerCameraManager APlayerCameraManager
---@field PlayerCameraModifier UComposurePlayerCompositingCameraModifier
---@field ReplaceTonemapperMID UMaterialInstanceDynamic
local UComposurePlayerCompositingTarget = {}

---@param RenderTarget UTextureRenderTarget2D
function UComposurePlayerCompositingTarget:SetRenderTarget(RenderTarget) end
---@param PlayerCameraManager APlayerCameraManager
function UComposurePlayerCompositingTarget:SetPlayerCameraManager(PlayerCameraManager) end
function UComposurePlayerCompositingTarget:GetPlayerCameraManager() end


---@class UComposurePostProcessBlendable : UObject
---@field Target UComposurePostProcessPass
local UComposurePostProcessBlendable = {}



---@class UComposurePostProcessPass : USceneComponent
---@field SceneCapture USceneCaptureComponent2D
---@field BlendableInterface UComposurePostProcessBlendable
---@field SetupMaterial UMaterialInterface
---@field TonemapperReplacement UMaterialInterface
local UComposurePostProcessPass = {}

---@param Material UMaterialInterface
function UComposurePostProcessPass:SetSetupMaterial(Material) end
---@param RenderTarget UTextureRenderTarget2D
function UComposurePostProcessPass:SetOutputRenderTarget(RenderTarget) end
function UComposurePostProcessPass:GetSetupMaterial() end
function UComposurePostProcessPass:GetOutputRenderTarget() end


---@class UComposurePostProcessPassPolicy : UObject
local UComposurePostProcessPassPolicy = {}

---@param SceneCapture USceneCaptureComponent2D
---@param TonemapperOverride UMaterialInterface
function UComposurePostProcessPassPolicy:SetupPostProcess(SceneCapture, TonemapperOverride) end


---@class UComposurePostProcessingPassProxy : UComposurePostProcessPass
---@field SetupMID UMaterialInstanceDynamic
local UComposurePostProcessingPassProxy = {}

---@param PrePassInput UTexture
---@param PostProcessPass UComposurePostProcessPassPolicy
function UComposurePostProcessingPassProxy:Execute(PrePassInput, PostProcessPass) end


---@class UComposureTonemapperPass : UComposurePostProcessPass
---@field ColorGradingSettings FColorGradingSettings
---@field FilmStockSettings FFilmStockSettings
---@field ChromaticAberration float
local UComposureTonemapperPass = {}

function UComposureTonemapperPass:TonemapToRenderTarget() end


---@class UComposureTonemapperPassPolicy : UComposurePostProcessPassPolicy
---@field ColorGradingSettings FColorGradingSettings
---@field FilmStockSettings FFilmStockSettings
---@field ChromaticAberration float
local UComposureTonemapperPassPolicy = {}



---@class UEXRFileCompositingOutput : UCompositingElementOutput
---@field OutputDirectiory FDirectoryPath
---@field FilenameFormat FString
---@field OutputFrameRate FFrameRate
---@field Compression EExrCompressionOptions
local UEXRFileCompositingOutput = {}



---@class UMediaTextureCompositingInput : UCompositingMediaInput
---@field MediaSource UMediaTexture
local UMediaTextureCompositingInput = {}



---@class UMovieSceneComposureExportInitializer : UObject
local UMovieSceneComposureExportInitializer = {}

---@param CompShotElement ACompositingElement
---@param SceneCapture USceneCaptureComponent2D
---@param BuffersToExport TArray<FString>
function UMovieSceneComposureExportInitializer:ExportSceneCaptureBuffers(CompShotElement, SceneCapture, BuffersToExport) end


---@class UMovieSceneComposureExportSection : UMovieSceneSection
local UMovieSceneComposureExportSection = {}


---@class UMovieSceneComposureExportTrack : UMovieSceneTrack
---@field Pass FMovieSceneComposureExportPass
---@field Sections TArray<UMovieSceneSection>
local UMovieSceneComposureExportTrack = {}



---@class UMovieSceneComposurePostMoveSettingsSection : UMovieSceneSection
---@field Pivot FMovieSceneFloatChannel
---@field Translation FMovieSceneFloatChannel
---@field RotationAngle FMovieSceneFloatChannel
---@field Scale FMovieSceneFloatChannel
local UMovieSceneComposurePostMoveSettingsSection = {}



---@class UMovieSceneComposurePostMoveSettingsTrack : UMovieScenePropertyTrack
local UMovieSceneComposurePostMoveSettingsTrack = {}


---@class UMultiPassChromaKeyer : UCompositingElementTransform
---@field KeyColors TArray<FLinearColor>
---@field KeyerMaterial FCompositingMaterial
---@field DefaultWhiteTexture UTexture
local UMultiPassChromaKeyer = {}



---@class UMultiPassDespill : UCompositingElementTransform
---@field KeyColors TArray<FLinearColor>
---@field KeyerMaterial FCompositingMaterial
---@field DefaultWhiteTexture UTexture
local UMultiPassDespill = {}



---@class UPlayerCompOutputCameraModifier : UCameraModifier
---@field Owner UPlayerViewportCompositingOutput
local UPlayerCompOutputCameraModifier = {}



---@class UPlayerViewportCompositingOutput : UColorConverterOutputPass
---@field PlayerIndex int32
---@field ActiveCamModifier UPlayerCompOutputCameraModifier
---@field TonemapperBaseMat UMaterialInterface
---@field PreTonemapBaseMat UMaterialInterface
---@field ViewportOverrideMID UMaterialInstanceDynamic
local UPlayerViewportCompositingOutput = {}



---@class URenderTargetCompositingOutput : UCompositingElementOutput
---@field RenderTarget UTextureRenderTarget2D
local URenderTargetCompositingOutput = {}



