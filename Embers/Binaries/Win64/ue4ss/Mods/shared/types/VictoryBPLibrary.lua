---@meta

---@class AVictoryISM : AActor
---@field Mesh UInstancedStaticMeshComponent
local AVictoryISM = {}



---@class AVictoryPC : APlayerController
local AVictoryPC = {}

---@param Sound USoundBase
---@param VolumeMultiplier float
---@param PitchMultiplier float
---@param StartTime float
function AVictoryPC:VictoryPlaySpeechSound(Sound, VolumeMultiplier, PitchMultiplier, StartTime) end
function AVictoryPC:VictoryPC_GetMyIP_SendRequest() end
---@param YourIP FString
function AVictoryPC:VictoryPC_GetMyIP_DataReceived(YourIP) end
---@param VictorySubtitles TArray<FSubtitleCue>
---@param CueDuration float
function AVictoryPC:Subtitles_CPPDelegate(VictorySubtitles, CueDuration) end
---@param VictorySubtitles TArray<FVictorySubtitleCue>
---@param CueDuration float
function AVictoryPC:OnVictorySubtitlesQueued(VictorySubtitles, CueDuration) end


---@class FLevelStreamInstanceInfo
---@field PackageName FName
---@field PackageNameToLoad FName
---@field Location FVector
---@field Rotation FRotator
---@field bShouldBeLoaded boolean
---@field bShouldBeVisible boolean
---@field bShouldBlockOnLoad boolean
---@field LODIndex int32
local FLevelStreamInstanceInfo = {}



---@class FVictoryInput
---@field ActionName FString
---@field Key FKey
---@field KeyAsString FString
---@field bShift boolean
---@field bCtrl boolean
---@field bAlt boolean
---@field bCmd boolean
local FVictoryInput = {}



---@class FVictoryInputAxis
---@field AxisName FString
---@field KeyAsString FString
---@field Key FKey
---@field Scale float
local FVictoryInputAxis = {}



---@class FVictorySubtitleCue
---@field SubtitleText FText
---@field Time float
local FVictorySubtitleCue = {}



---@class UTKMathFunctionLibrary : UBlueprintFunctionLibrary
local UTKMathFunctionLibrary = {}

---@param RadVector FVector
function UTKMathFunctionLibrary:VectorRadiansToDegrees(RadVector) end
---@param DegVector FVector
function UTKMathFunctionLibrary:VectorDegreesToRadians(DegVector) end
---@param SphereOrigin FVector
---@param SphereRadius float
---@param BoxOrigin FVector
---@param BoxExtent FVector
function UTKMathFunctionLibrary:SphereBoxIntersection(SphereOrigin, SphereRadius, BoxOrigin, BoxExtent) end
---@param PlaneNormal FVector
---@param planePoint FVector
---@param Point FVector
function UTKMathFunctionLibrary:SignedDistancePlanePoint(PlaneNormal, planePoint, Point) end
---@param A FVector
---@param Size float
function UTKMathFunctionLibrary:SetVectorLength(A, Size) end
---@param Target UPrimitiveComponent
---@param Offset FVector
---@param BoneName FName
function UTKMathFunctionLibrary:SetCenterOfMassOffset(Target, Offset, BoneName) end
---@param A int32
---@param Multiple int32
---@param skipSelf boolean
function UTKMathFunctionLibrary:RoundToUpperMultiple(A, Multiple, skipSelf) end
---@param A int32
---@param Multiple int32
function UTKMathFunctionLibrary:RoundToNearestMultiple(A, Multiple) end
---@param A int32
---@param Multiple int32
---@param skipSelf boolean
function UTKMathFunctionLibrary:RoundToLowerMultiple(A, Multiple, skipSelf) end
---@param LineOrigin FVector
---@param LineDirection FVector
---@param Point FVector
function UTKMathFunctionLibrary:ProjectPointOnLine(LineOrigin, LineDirection, Point) end
---@param LinePoint1 FVector
---@param LinePoint2 FVector
---@param Point FVector
function UTKMathFunctionLibrary:PointOnWhichSideOfLineSegment(LinePoint1, LinePoint2, Point) end
---@param A FVector2D
function UTKMathFunctionLibrary:NegateVector2D(A) end
---@param A int32
function UTKMathFunctionLibrary:NegateInt(A) end
---@param A float
function UTKMathFunctionLibrary:NegateFloat(A) end
---@param IntersectionPoint FVector
---@param LinePoint1 FVector
---@param LineDir1 FVector
---@param LinePoint2 FVector
---@param LineDir2 FVector
function UTKMathFunctionLibrary:LineToLineIntersection(IntersectionPoint, LinePoint1, LineDir1, LinePoint2, LineDir2) end
---@param InBox FBox
---@param start FVector
---@param End FVector
---@param Extent FVector
---@param HitLocation FVector
---@param HitNormal FVector
---@param HitTime float
function UTKMathFunctionLibrary:LineExtentBoxIntersection(InBox, start, End, Extent, HitLocation, HitNormal, HitTime) end
---@param X int32
function UTKMathFunctionLibrary:IsPowerOfTwo(X) end
---@param Point FVector
---@param BoxOrigin FVector
---@param BoxExtent FVector
function UTKMathFunctionLibrary:IsPointInsideBox(Point, BoxOrigin, BoxExtent) end
---@param A int32
---@param Multiple int32
function UTKMathFunctionLibrary:IsMultipleOf(A, Multiple) end
---@param LineStart FVector
---@param LineDir FVector
---@param LineLength float
---@param SphereOrigin FVector
---@param SphereRadius float
function UTKMathFunctionLibrary:IsLineInsideSphere(LineStart, LineDir, LineLength, SphereOrigin, SphereRadius) end
---@param A float
function UTKMathFunctionLibrary:IsEvenNumber(A) end
---@param A FVector
---@param GRID float
function UTKMathFunctionLibrary:GridSnap(A, GRID) end
---@param Target UPrimitiveComponent
---@param Point FVector
---@param BoneName FName
---@param DrawDebugInfo boolean
function UTKMathFunctionLibrary:GetVelocityAtPoint(Target, Point, BoneName, DrawDebugInfo) end
---@param VariableName FString
function UTKMathFunctionLibrary:GetConsoleVariableInt(VariableName) end
---@param VariableName FString
function UTKMathFunctionLibrary:GetConsoleVariableFloat(VariableName) end
---@param Velocity FVector
---@param SpeedUnit ESpeedUnit
function UTKMathFunctionLibrary:ConvertPhysicsLinearVelocity(Velocity, SpeedUnit) end
---@param WorldContextObject UObject
---@param CurrentAnchor FAnchors
---@param Offsets FMargin
---@param TargetAnchor FAnchors
---@param ConvertedOffsets FMargin
function UTKMathFunctionLibrary:ConvertAnchorToAnchor(WorldContextObject, CurrentAnchor, Offsets, TargetAnchor, ConvertedOffsets) end
---@param closestPointLine1 FVector
---@param closestPointLine2 FVector
---@param LinePoint1 FVector
---@param lineVec1 FVector
---@param LinePoint2 FVector
---@param lineVec2 FVector
function UTKMathFunctionLibrary:ClosestPointsOnTwoLines(closestPointLine1, closestPointLine2, LinePoint1, lineVec1, LinePoint2, lineVec2) end
---@param Line1Start FVector
---@param Line1End FVector
---@param Line2Start FVector
---@param Line2End FVector
---@param LinePoint1 FVector
---@param LinePoint2 FVector
function UTKMathFunctionLibrary:ClosestPointsOfLineSegments(Line1Start, Line1End, Line2Start, Line2End, LinePoint1, LinePoint2) end
---@param SphereOrigin FVector
---@param SphereRadius float
---@param LineOrigin FVector
---@param LineDir FVector
function UTKMathFunctionLibrary:ClosestPointOnSphereToLine(SphereOrigin, SphereRadius, LineOrigin, LineDir) end
---@param Point FVector
---@param LineStart FVector
---@param LineEnd FVector
function UTKMathFunctionLibrary:ClosestPointOnLineSeqment(Point, LineStart, LineEnd) end
---@param pointA1 FVector
---@param pointA2 FVector
---@param pointB1 FVector
---@param pointB2 FVector
function UTKMathFunctionLibrary:AreLineSegmentsCrossing(pointA1, pointA2, pointB1, pointB2) end


---@class UVictoryBPFunctionLibrary : UBlueprintFunctionLibrary
local UVictoryBPFunctionLibrary = {}

---@param WorldContextObject UObject
function UVictoryBPFunctionLibrary:WorldType__InPIEWorld(WorldContextObject) end
---@param WorldContextObject UObject
function UVictoryBPFunctionLibrary:WorldType__InGameInstanceWorld(WorldContextObject) end
---@param WorldContextObject UObject
function UVictoryBPFunctionLibrary:WorldType__InEditorWorld(WorldContextObject) end
---@param ChildWidget UWidget
---@param PossibleParent UWidget
function UVictoryBPFunctionLibrary:WidgetIsChildOf(ChildWidget, PossibleParent) end
---@param ChildWidget UWidget
---@param WidgetClass TSubclassOf<UUserWidget>
function UVictoryBPFunctionLibrary:WidgetGetParentOfClass(ChildWidget, WidgetClass) end
---@param ParentWidget UWidget
---@param ChildWidgets TArray<UUserWidget>
---@param WidgetClass TSubclassOf<UUserWidget>
---@param bImmediateOnly boolean
function UVictoryBPFunctionLibrary:WidgetGetChildrenOfClass(ParentWidget, ChildWidgets, WidgetClass, bImmediateOnly) end
---@param WorldContextObject UObject
---@param CurrentlyRenderedActors TArray<AActor>
---@param MinRecentTime float
function UVictoryBPFunctionLibrary:Visibility__GetRenderedActors(WorldContextObject, CurrentlyRenderedActors, MinRecentTime) end
---@param WorldContextObject UObject
---@param CurrentlyNotRenderedActors TArray<AActor>
---@param MinRecentTime float
function UVictoryBPFunctionLibrary:Visibility__GetNotRenderedActors(WorldContextObject, CurrentlyNotRenderedActors, MinRecentTime) end
---@param WorldContextObject UObject
---@param ViewportPosition FVector2D
---@param OutWorldOrigin FVector
---@param OutWorldDirection FVector
function UVictoryBPFunctionLibrary:ViewportPositionDeproject(WorldContextObject, ViewportPosition, OutWorldOrigin, OutWorldDirection) end
---@param ThePC APlayerController
---@param PosX float
---@param PosY float
function UVictoryBPFunctionLibrary:Viewport__SetMousePosition(ThePC, PosX, PosY) end
---@param ThePC APlayerController
---@param PosX float
---@param PosY float
function UVictoryBPFunctionLibrary:Viewport__GetMousePosition(ThePC, PosX, PosY) end
---@param ThePC APlayerController
---@param PosX float
---@param PosY float
function UVictoryBPFunctionLibrary:Viewport__GetCenterOfViewport(ThePC, PosX, PosY) end
---@param ThePC APlayerController
---@param RenderTheWorld boolean
function UVictoryBPFunctionLibrary:Viewport__EnableWorldRendering(ThePC, RenderTheWorld) end
---@param SoundClassObject USoundClass
---@param NewVolume float
function UVictoryBPFunctionLibrary:VictorySoundVolumeChange(SoundClassObject, NewVolume) end
---@param IntArray TArray<int32>
---@param IntArrayRef TArray<int32>
function UVictoryBPFunctionLibrary:VictorySortIntArray(IntArray, IntArrayRef) end
---@param FloatArray TArray<float>
---@param FloatArrayRef TArray<float>
function UVictoryBPFunctionLibrary:VictorySortFloatArray(FloatArray, FloatArrayRef) end
---@param Delta float
function UVictoryBPFunctionLibrary:VictorySimulateMouseWheel(Delta) end
---@param ThePC APlayerController
---@param Key FKey
---@param EventType EInputEvent
function UVictoryBPFunctionLibrary:VictorySimulateKeyPress(ThePC, Key, EventType) end
---@param SectionName FString
---@param VariableName FString
---@param Value FVector2D
function UVictoryBPFunctionLibrary:VictorySetCustomConfigVar_Vector2D(SectionName, VariableName, Value) end
---@param SectionName FString
---@param VariableName FString
---@param Value FVector
function UVictoryBPFunctionLibrary:VictorySetCustomConfigVar_Vector(SectionName, VariableName, Value) end
---@param SectionName FString
---@param VariableName FString
---@param Value FString
function UVictoryBPFunctionLibrary:VictorySetCustomConfigVar_String(SectionName, VariableName, Value) end
---@param SectionName FString
---@param VariableName FString
---@param Value FRotator
function UVictoryBPFunctionLibrary:VictorySetCustomConfigVar_Rotator(SectionName, VariableName, Value) end
---@param SectionName FString
---@param VariableName FString
---@param Value int32
function UVictoryBPFunctionLibrary:VictorySetCustomConfigVar_Int(SectionName, VariableName, Value) end
---@param SectionName FString
---@param VariableName FString
---@param Value float
function UVictoryBPFunctionLibrary:VictorySetCustomConfigVar_Float(SectionName, VariableName, Value) end
---@param SectionName FString
---@param VariableName FString
---@param Value FLinearColor
function UVictoryBPFunctionLibrary:VictorySetCustomConfigVar_Color(SectionName, VariableName, Value) end
---@param SectionName FString
---@param VariableName FString
---@param Value boolean
function UVictoryBPFunctionLibrary:VictorySetCustomConfigVar_Bool(SectionName, VariableName, Value) end
---@param ToRemove FVictoryInputAxis
function UVictoryBPFunctionLibrary:VictoryRemoveAxisKeyBind(ToRemove) end
---@param ToRemove FVictoryInput
function UVictoryBPFunctionLibrary:VictoryRemoveActionKeyBind(ToRemove) end
---@param Original FVictoryInputAxis
---@param NewBinding FVictoryInputAxis
function UVictoryBPFunctionLibrary:VictoryReBindAxisKey(Original, NewBinding) end
---@param Original FVictoryInput
---@param NewBinding FVictoryInput
function UVictoryBPFunctionLibrary:VictoryReBindActionKey(Original, NewBinding) end
---@param CompToUpdate UPrimitiveComponent
---@param NewAngularDamping float
function UVictoryBPFunctionLibrary:VictoryPhysics_UpdateAngularDamping(CompToUpdate, NewAngularDamping) end
function UVictoryBPFunctionLibrary:VictoryPaths__WindowsNoEditorDir() end
function UVictoryBPFunctionLibrary:VictoryPaths__Win64Dir_BinaryLocation() end
function UVictoryBPFunctionLibrary:VictoryPaths__ScreenShotsDir() end
function UVictoryBPFunctionLibrary:VictoryPaths__SavedDir() end
function UVictoryBPFunctionLibrary:VictoryPaths__LogsDir() end
function UVictoryBPFunctionLibrary:VictoryPaths__GameRootDirectory() end
function UVictoryBPFunctionLibrary:VictoryPaths__ConfigDir() end
---@param WorldContextObject UObject
---@param MapFolderOffOfContent FString
---@param LevelName FString
---@param InstanceNumber int32
---@param Location FVector
---@param Rotation FRotator
---@param Success boolean
function UVictoryBPFunctionLibrary:VictoryLoadLevelInstance(WorldContextObject, MapFolderOffOfContent, LevelName, InstanceNumber, Location, Rotation, Success) end
---@param WorldContextObject UObject
---@param Out TArray<AVictoryISM>
function UVictoryBPFunctionLibrary:VictoryISM_GetAllVictoryISMActors(WorldContextObject, Out) end
---@param WorldContextObject UObject
---@param ActorClass TSubclassOf<AActor>
---@param CreatedISMActors TArray<AVictoryISM>
---@param DestroyOriginalActors boolean
---@param MinCountToCreateISM int32
function UVictoryBPFunctionLibrary:VictoryISM_ConvertToVictoryISMActors(WorldContextObject, ActorClass, CreatedISMActors, DestroyOriginalActors, MinCountToCreateISM) end
---@param ProcessId int32
function UVictoryBPFunctionLibrary:VictoryIsApplicationRunning(ProcessId) end
---@param Int int32
---@param Add int32
---@param IntOut int32
function UVictoryBPFunctionLibrary:VictoryIntPlusEquals(Int, Add, IntOut) end
---@param Int int32
---@param Sub int32
---@param IntOut int32
function UVictoryBPFunctionLibrary:VictoryIntMinusEquals(Int, Sub, IntOut) end
---@param KeyEvent FKeyEvent
function UVictoryBPFunctionLibrary:VictoryGetVictoryInputAxis(KeyEvent) end
---@param KeyEvent FKeyEvent
function UVictoryBPFunctionLibrary:VictoryGetVictoryInput(KeyEvent) end
---@param SoundClassObject USoundClass
function UVictoryBPFunctionLibrary:VictoryGetSoundVolume(SoundClassObject) end
---@param SectionName FString
---@param VariableName FString
---@param IsValid boolean
function UVictoryBPFunctionLibrary:VictoryGetCustomConfigVar_Vector2D(SectionName, VariableName, IsValid) end
---@param SectionName FString
---@param VariableName FString
---@param IsValid boolean
function UVictoryBPFunctionLibrary:VictoryGetCustomConfigVar_Vector(SectionName, VariableName, IsValid) end
---@param SectionName FString
---@param VariableName FString
---@param IsValid boolean
function UVictoryBPFunctionLibrary:VictoryGetCustomConfigVar_String(SectionName, VariableName, IsValid) end
---@param SectionName FString
---@param VariableName FString
---@param IsValid boolean
function UVictoryBPFunctionLibrary:VictoryGetCustomConfigVar_Rotator(SectionName, VariableName, IsValid) end
---@param SectionName FString
---@param VariableName FString
---@param IsValid boolean
function UVictoryBPFunctionLibrary:VictoryGetCustomConfigVar_Int(SectionName, VariableName, IsValid) end
---@param SectionName FString
---@param VariableName FString
---@param IsValid boolean
function UVictoryBPFunctionLibrary:VictoryGetCustomConfigVar_Float(SectionName, VariableName, IsValid) end
---@param SectionName FString
---@param VariableName FString
---@param IsValid boolean
function UVictoryBPFunctionLibrary:VictoryGetCustomConfigVar_Color(SectionName, VariableName, IsValid) end
---@param SectionName FString
---@param VariableName FString
---@param IsValid boolean
function UVictoryBPFunctionLibrary:VictoryGetCustomConfigVar_Bool(SectionName, VariableName, IsValid) end
---@param ProcessId int32
function UVictoryBPFunctionLibrary:VictoryGetApplicationName(ProcessId) end
---@param Bindings TArray<FVictoryInputAxis>
function UVictoryBPFunctionLibrary:VictoryGetAllAxisKeyBindings(Bindings) end
---@param Key FKey
---@param ActionBindings TArray<FVictoryInput>
---@param AxisBindings TArray<FVictoryInputAxis>
function UVictoryBPFunctionLibrary:VictoryGetAllAxisAndActionMappingsForKey(Key, ActionBindings, AxisBindings) end
---@param Bindings TArray<FVictoryInput>
function UVictoryBPFunctionLibrary:VictoryGetAllActionKeyBindings(Bindings) end
---@param Float float
---@param Add float
---@param FloatOut float
function UVictoryBPFunctionLibrary:VictoryFloatPlusEquals(Float, Add, FloatOut) end
---@param Float float
---@param Sub float
---@param FloatOut float
function UVictoryBPFunctionLibrary:VictoryFloatMinusEquals(Float, Sub, FloatOut) end
---@param ProcessId int32
---@param FullPathOfProgramToRun FString
---@param CommandlineArgs TArray<FString>
---@param Detach boolean
---@param Hidden boolean
---@param Priority int32
---@param OptionalWorkingDirectory FString
function UVictoryBPFunctionLibrary:VictoryCreateProc(ProcessId, FullPathOfProgramToRun, CommandlineArgs, Detach, Hidden, Priority, OptionalWorkingDirectory) end
---@param String FString
---@param ToAppend FString
---@param Result FString
---@param AppendNewline boolean
function UVictoryBPFunctionLibrary:VictoryAppendInline(String, ToAppend, Result, AppendNewline) end
---@param Seconds float
---@param TrimZeroes boolean
function UVictoryBPFunctionLibrary:Victory_SecondsToHoursMinutesSeconds(Seconds, TrimZeroes) end
---@param ToClipboard FString
function UVictoryBPFunctionLibrary:Victory_SaveStringToOSClipboard(ToClipboard) end
---@param FullFilePath FString
---@param Width int32
---@param Height int32
---@param ImagePixels TArray<FLinearColor>
---@param SaveAsBMP boolean
---@param SRGB boolean
---@param ErrorString FString
function UVictoryBPFunctionLibrary:Victory_SavePixels(FullFilePath, Width, Height, ImagePixels, SaveAsBMP, SRGB, ErrorString) end
---@param FullFilePath FString
---@param ImageFormat EJoyImageFormats
---@param IsValid boolean
---@param Width int32
---@param Height int32
---@param OutPixels TArray<FLinearColor>
function UVictoryBPFunctionLibrary:Victory_LoadTexture2D_FromFile_Pixels(FullFilePath, ImageFormat, IsValid, Width, Height, OutPixels) end
---@param FullFilePath FString
---@param ImageFormat EJoyImageFormats
---@param IsValid boolean
---@param Width int32
---@param Height int32
function UVictoryBPFunctionLibrary:Victory_LoadTexture2D_FromFile(FullFilePath, ImageFormat, IsValid, Width, Height) end
---@param FromClipboard FString
function UVictoryBPFunctionLibrary:Victory_GetStringFromOSClipboard(FromClipboard) end
---@param T2D UTexture2D
---@param TextureWidth int32
---@param TextureHeight int32
---@param PixelArray TArray<FLinearColor>
function UVictoryBPFunctionLibrary:Victory_GetPixelsArrayFromT2D(T2D, TextureWidth, TextureHeight, PixelArray) end
---@param T2D UTexture2D
---@param X int32
---@param Y int32
---@param PixelColor FLinearColor
function UVictoryBPFunctionLibrary:Victory_GetPixelFromT2D(T2D, X, Y, PixelColor) end
function UVictoryBPFunctionLibrary:Victory_GetGRHIAdapterName() end
---@param DeviceDescription FString
---@param Provider FString
---@param DriverVersion FString
---@param DriverDate FString
function UVictoryBPFunctionLibrary:Victory_GetGPUInfo(DeviceDescription, Provider, DriverVersion, DriverDate) end
function UVictoryBPFunctionLibrary:Victory_GetGPUBrand() end
---@param Pixels TArray<FLinearColor>
---@param ImageHeight int32
---@param X int32
---@param Y int32
---@param FoundColor FLinearColor
function UVictoryBPFunctionLibrary:Victory_Get_Pixel(Pixels, ImageHeight, X, Y, FoundColor) end
---@param HorizontalFOV float
---@param AspectRatio float
function UVictoryBPFunctionLibrary:VerticalFOV(HorizontalFOV, AspectRatio) end
---@param Current FVector2D
---@param Target FVector2D
---@param deltaTime float
---@param InterpSpeed float
function UVictoryBPFunctionLibrary:Vector2DInterpTo_Constant(Current, Target, deltaTime, InterpSpeed) end
---@param Current FVector2D
---@param Target FVector2D
---@param deltaTime float
---@param InterpSpeed float
function UVictoryBPFunctionLibrary:Vector2DInterpTo(Current, Target, deltaTime, InterpSpeed) end
---@param UTCTime FDateTime
---@param LocalTime FDateTime
function UVictoryBPFunctionLibrary:UTCToLocal(UTCTime, LocalTime) end
---@param LevelInstance ULevelStreamingDynamic
function UVictoryBPFunctionLibrary:UnloadStreamingLevel(LevelInstance) end
---@param Actor AActor
---@param InVector FVector
function UVictoryBPFunctionLibrary:TransformVectorToActorSpaceAngle(Actor, InVector) end
---@param Actor AActor
---@param InVector FVector
function UVictoryBPFunctionLibrary:TransformVectorToActorSpace(Actor, InVector) end
---@param WorldContextObject UObject
---@param TraceOwner AActor
---@param TraceStart FVector
---@param TraceEnd FVector
---@param OutImpactPoint FVector
---@param OutImpactNormal FVector
---@param ClosestSocketName FName
---@param SocketLocation FVector
---@param IsValid boolean
function UVictoryBPFunctionLibrary:Traces__CharacterMeshTrace___ClosestSocket(WorldContextObject, TraceOwner, TraceStart, TraceEnd, OutImpactPoint, OutImpactNormal, ClosestSocketName, SocketLocation, IsValid) end
---@param TraceOwner AActor
---@param TraceStart FVector
---@param TraceEnd FVector
---@param OutImpactPoint FVector
---@param OutImpactNormal FVector
---@param ClosestBoneName FName
---@param ClosestBoneLocation FVector
---@param IsValid boolean
function UVictoryBPFunctionLibrary:Traces__CharacterMeshTrace___ClosestBone(TraceOwner, TraceStart, TraceEnd, OutImpactPoint, OutImpactNormal, ClosestBoneName, ClosestBoneLocation, IsValid) end
---@param TraceStart FVector
---@param TraceEnd FVector
---@param Mesh USkeletalMeshComponent
---@param TraceRotation FRotator
---@param TraceLength float
---@param Socket FName
---@param DrawTraceData boolean
---@param TraceDataColor FLinearColor
---@param TraceDataThickness float
function UVictoryBPFunctionLibrary:TraceData__GetTraceDataFromSkeletalMeshSocket(TraceStart, TraceEnd, Mesh, TraceRotation, TraceLength, Socket, DrawTraceData, TraceDataColor, TraceDataThickness) end
---@param TraceStart FVector
---@param TraceEnd FVector
---@param TheCharacter AActor
---@param TraceRotation FRotator
---@param TraceLength float
---@param Socket FName
---@param DrawTraceData boolean
---@param TraceDataColor FLinearColor
---@param TraceDataThickness float
function UVictoryBPFunctionLibrary:TraceData__GetTraceDataFromCharacterSocket(TraceStart, TraceEnd, TheCharacter, TraceRotation, TraceLength, Socket, DrawTraceData, TraceDataColor, TraceDataThickness) end
---@param text FText
---@param UseDotForThousands boolean
function UVictoryBPFunctionLibrary:Text_ToInt(text, UseDotForThousands) end
---@param text FText
---@param UseDotForThousands boolean
function UVictoryBPFunctionLibrary:Text_ToFloat(text, UseDotForThousands) end
---@param text FText
function UVictoryBPFunctionLibrary:Text_IsNumeric(text) end
---@param Target FString
function UVictoryBPFunctionLibrary:StringIsEmpty(Target) end
---@param TheFloat float
---@param TheString FString
---@param Precision int32
---@param IncludeLeadingZero boolean
function UVictoryBPFunctionLibrary:StringConversion__GetFloatAsStringWithPrecision(TheFloat, TheString, Precision, IncludeLeadingZero) end
---@param OutputStrings TArray<FString>
---@param InputString FString
---@param Separator FString
---@param Limit int32
---@param bTrimElements boolean
function UVictoryBPFunctionLibrary:String__ExplodeString(OutputStrings, InputString, Separator, Limit, bTrimElements) end
---@param A FString
---@param B FString
function UVictoryBPFunctionLibrary:String__CombineStrings_Multi(A, B) end
---@param StringFirst FString
---@param StringSecond FString
---@param Separator FString
---@param StringFirstLabel FString
---@param StringSecondLabel FString
function UVictoryBPFunctionLibrary:String__CombineStrings(StringFirst, StringSecond, Separator, StringFirstLabel, StringSecondLabel) end
---@param WorldContextObject UObject
---@param ActorClass TSubclassOf<AActor>
---@param Level FName
---@param Location FVector
---@param Rotation FRotator
---@param SpawnEvenIfColliding boolean
function UVictoryBPFunctionLibrary:SpawnActorIntoLevel(WorldContextObject, ActorClass, Level, Location, Rotation, SpawnEvenIfColliding) end
---@param Target AActor
---@param NewTeamId uint8
function UVictoryBPFunctionLibrary:SetGenericTeamId(Target, NewTeamId) end
---@param Component UActorComponent
---@param Seconds float
function UVictoryBPFunctionLibrary:SetComponentTickRate(Component, Seconds) end
---@param PostProcessVolume APostProcessVolume
---@param Intensity float
function UVictoryBPFunctionLibrary:SetBloomIntensity(PostProcessVolume, Intensity) end
---@param WorldContextObject UObject
---@param MapName FString
---@param bSkipNotifyPlayers boolean
function UVictoryBPFunctionLibrary:ServerTravel(WorldContextObject, MapName, bSkipNotifyPlayers) end
---@param WorldContextObject UObject
---@param SelectedActors TArray<AActor>
---@param AnchorPoint FVector2D
---@param DraggedPoint FVector2D
---@param ClassFilter TSubclassOf<AActor>
function UVictoryBPFunctionLibrary:Selection_SelectionBox(WorldContextObject, SelectedActors, AnchorPoint, DraggedPoint, ClassFilter) end
function UVictoryBPFunctionLibrary:seedRandWithTime() end
function UVictoryBPFunctionLibrary:seedRandWithEntropy() end
---@param Seed int32
function UVictoryBPFunctionLibrary:seedRand(Seed) end
---@param OriginalFileName FString
---@param NewName FString
---@param NewAbsoluteFolderPath FString
---@param HighResolution boolean
function UVictoryBPFunctionLibrary:ScreenShots_Rename_Move_Most_Recent(OriginalFileName, NewName, NewAbsoluteFolderPath, HighResolution) end
---@param FileNames TArray<FString>
function UVictoryBPFunctionLibrary:SaveGameObject_GetAllSaveSlotFileNames(FileNames) end
function UVictoryBPFunctionLibrary:Rendering__UnFreezeGameRendering() end
function UVictoryBPFunctionLibrary:Rendering__FreezeGameRendering() end
---@param WorldContextObject UObject
---@param LevelInstanceInfo FLevelStreamInstanceInfo
function UVictoryBPFunctionLibrary:RemoveFromStreamingLevels(WorldContextObject, LevelInstanceInfo) end
---@param WorldContextObject UObject
---@param WidgetClass TSubclassOf<UUserWidget>
function UVictoryBPFunctionLibrary:RemoveAllWidgetsOfClass(WorldContextObject, WidgetClass) end
---@param PreviousTime FString
---@param MilliSeconds float
---@param Seconds float
---@param Minutes float
---@param Hours float
function UVictoryBPFunctionLibrary:RealWorldTime__GetTimePassedSincePreviousTime(PreviousTime, MilliSeconds, Seconds, Minutes, Hours) end
---@param PreviousTime1 FString
---@param PreviousTime2 FString
---@param MilliSeconds float
---@param Seconds float
---@param Minutes float
---@param Hours float
function UVictoryBPFunctionLibrary:RealWorldTime__GetDifferenceBetweenTimes(PreviousTime1, PreviousTime2, MilliSeconds, Seconds, Minutes, Hours) end
---@param MilliSeconds int32
---@param Seconds int32
---@param Minutes int32
---@param Hours12 int32
---@param Hours24 int32
---@param Day int32
---@param Month int32
---@param Year int32
function UVictoryBPFunctionLibrary:RealWorldTime__GetCurrentOSTime(MilliSeconds, Seconds, Minutes, Hours12, Hours24, Day, Month, Year) end
function UVictoryBPFunctionLibrary:RandInt_uniDis_MT() end
function UVictoryBPFunctionLibrary:RandInt_uniDis() end
---@param iMin int32
---@param iMax int32
function UVictoryBPFunctionLibrary:RandInt_MINMAX_uniDis_MT(iMin, iMax) end
---@param iMin int32
---@param iMax int32
function UVictoryBPFunctionLibrary:RandInt_MINMAX_uniDis(iMin, iMax) end
function UVictoryBPFunctionLibrary:RandFloat_uniDis_MT() end
function UVictoryBPFunctionLibrary:RandFloat_uniDis() end
---@param iMin float
---@param iMax float
function UVictoryBPFunctionLibrary:RandFloat_MINMAX_uniDis_MT(iMin, iMax) end
---@param iMin float
---@param iMax float
function UVictoryBPFunctionLibrary:RandFloat_MINMAX_uniDis(iMin, iMax) end
---@param fBias float
function UVictoryBPFunctionLibrary:RandBool_Bernoulli_MT(fBias) end
---@param fBias float
function UVictoryBPFunctionLibrary:RandBool_Bernoulli(fBias) end
---@param WorldLocation FVector
function UVictoryBPFunctionLibrary:ProjectWorldToScreenPosition(WorldLocation) end
---@param Plane FPlane
---@param Point FVector
---@param Distance float
function UVictoryBPFunctionLibrary:PointDistanceToPlane(Plane, Point, Distance) end
---@param FilePath FString
---@param AttachToComponent USceneComponent
---@param AttachPointName FName
---@param Location FVector
---@param LocationType EAttachLocation::Type
---@param bStopWhenAttachedToDestroyed boolean
---@param VolumeMultiplier float
---@param PitchMultiplier float
---@param StartTime float
---@param AttenuationSettings USoundAttenuation
function UVictoryBPFunctionLibrary:PlaySoundAttachedFromFile(FilePath, AttachToComponent, AttachPointName, Location, LocationType, bStopWhenAttachedToDestroyed, VolumeMultiplier, PitchMultiplier, StartTime, AttenuationSettings) end
---@param WorldContextObject UObject
---@param FilePath FString
---@param Location FVector
---@param VolumeMultiplier float
---@param PitchMultiplier float
---@param StartTime float
---@param AttenuationSettings USoundAttenuation
function UVictoryBPFunctionLibrary:PlaySoundAtLocationFromFile(WorldContextObject, FilePath, Location, VolumeMultiplier, PitchMultiplier, StartTime, AttenuationSettings) end
---@param ThePC APlayerController
---@param PlayerID int32
function UVictoryBPFunctionLibrary:PlayerState_GetPlayerID(ThePC, PlayerID) end
---@param ThePC APlayerController
---@param ControllerId int32
function UVictoryBPFunctionLibrary:PlayerController_GetControllerID(ThePC, ControllerId) end
---@param TheCharacter AActor
---@param HeightOffset float
---@param InterpSpeed float
function UVictoryBPFunctionLibrary:Physics__UpdateCharacterCameraToRagdollLocation(TheCharacter, HeightOffset, InterpSpeed) end
---@param TheCharacter AActor
---@param SetToFallingMovementMode boolean
---@param HeightAboveRBMesh float
---@param InitLocation FVector
---@param InitRotation FRotator
function UVictoryBPFunctionLibrary:Physics__LeaveRagDoll(TheCharacter, SetToFallingMovementMode, HeightAboveRBMesh, InitLocation, InitRotation) end
---@param TheCharacter AActor
function UVictoryBPFunctionLibrary:Physics__IsRagDoll(TheCharacter) end
---@param TheCharacter AActor
---@param InitLocation FVector
---@param InitRotation FRotator
function UVictoryBPFunctionLibrary:Physics__InitializeVictoryRagDoll(TheCharacter, InitLocation, InitRotation) end
---@param TheCharacter AActor
---@param RagdollLocation FVector
function UVictoryBPFunctionLibrary:Physics__GetLocationofRagDoll(TheCharacter, RagdollLocation) end
---@param TheCharacter AActor
function UVictoryBPFunctionLibrary:Physics__EnterRagDoll(TheCharacter) end
---@param Widths TArray<int32>
---@param Heights TArray<int32>
---@param RefreshRates TArray<int32>
---@param IncludeRefreshRates boolean
function UVictoryBPFunctionLibrary:OptionsMenu__GetDisplayAdapterScreenResolutions(Widths, Heights, RefreshRates, IncludeRefreshRates) end
---@param Windows_ boolean
---@param Mac boolean
---@param Linux boolean
---@param IOS boolean
---@param Android boolean
---@param Android_ARM boolean
---@param Android_Vulkan boolean
---@param PS4 boolean
---@param XboxOne boolean
---@param HTML5 boolean
---@param Apple boolean
function UVictoryBPFunctionLibrary:OperatingSystem__GetCurrentPlatform(Windows_, Mac, Linux, IOS, Android, Android_ARM, Android_Vulkan, PS4, XboxOne, HTML5, Apple) end
---@param TheURL FString
function UVictoryBPFunctionLibrary:Open_URL_In_Web_Browser(TheURL) end
---@param A FVector2D
---@param B FVector2D
---@param ErrorTolerance float
function UVictoryBPFunctionLibrary:NotEqual_Vector2DVector2D(A, B, ErrorTolerance) end
---@param SceneComp USceneComponent
---@param NewMobility EComponentMobility::Type
function UVictoryBPFunctionLibrary:Mobility__SetSceneCompMobility(SceneComp, NewMobility) end
---@param IntArray TArray<int32>
---@param IndexOfMinValue int32
---@param MinValue int32
function UVictoryBPFunctionLibrary:MinOfIntArray(IntArray, IndexOfMinValue, MinValue) end
---@param FloatArray TArray<float>
---@param IndexOfMinValue int32
---@param MinValue float
function UVictoryBPFunctionLibrary:MinOfFloatArray(FloatArray, IndexOfMinValue, MinValue) end
---@param IntArray TArray<int32>
---@param IndexOfMaxValue int32
---@param MaxValue int32
function UVictoryBPFunctionLibrary:MaxOfIntArray(IntArray, IndexOfMaxValue, MaxValue) end
---@param FloatArray TArray<float>
---@param IndexOfMaxValue int32
---@param MaxValue float
function UVictoryBPFunctionLibrary:MaxOfFloatArray(FloatArray, IndexOfMaxValue, MaxValue) end
---@param Value float
---@param InRangeA float
---@param InRangeB float
---@param OutRangeA float
---@param OutRangeB float
function UVictoryBPFunctionLibrary:MapRangeClamped(Value, InRangeA, InRangeB, OutRangeA, OutRangeB) end
function UVictoryBPFunctionLibrary:Loops_ResetBPRunawayCounter() end
---@param ImagePath FString
---@param IsValid boolean
---@param OutWidth int32
---@param OutHeight int32
function UVictoryBPFunctionLibrary:LoadTexture2D_FromFileByExtension(ImagePath, IsValid, OutWidth, OutHeight) end
---@param FullFilePath FString
function UVictoryBPFunctionLibrary:LoadTexture2D_FromDDSFile(FullFilePath) end
---@param Result FString
---@param FullFilePath FString
function UVictoryBPFunctionLibrary:LoadStringFromFile(Result, FullFilePath) end
---@param StringArray TArray<FString>
---@param ArraySize int32
---@param FullFilePath FString
---@param ExcludeEmptyLines boolean
function UVictoryBPFunctionLibrary:LoadStringArrayFromFile(StringArray, ArraySize, FullFilePath, ExcludeEmptyLines) end
---@param ObjectClass UClass
---@param Path FName
---@param IsValid boolean
function UVictoryBPFunctionLibrary:LoadObjectFromAssetPath(ObjectClass, Path, IsValid) end
---@param PlayerController APlayerController
---@param LightSource AActor
---@param PitchOffset float
---@param YawOffset float
---@param RollOffset float
function UVictoryBPFunctionLibrary:LensFlare__GetLensFlareOffsets(PlayerController, LightSource, PitchOffset, YawOffset, RollOffset) end
---@param KeyEvent FKeyEvent
---@param Key FKey
---@param Ctrl boolean
---@param Shift boolean
---@param Alt boolean
---@param Cmd boolean
---@param Match boolean
function UVictoryBPFunctionLibrary:JoyIsKey(KeyEvent, Key, Ctrl, Shift, Alt, Cmd, Match) end
---@param NewSetting EJoyGraphicsFullScreen::Type
function UVictoryBPFunctionLibrary:JoyGraphicsSettings__FullScreen_Set(NewSetting) end
function UVictoryBPFunctionLibrary:JoyGraphicsSettings__FullScreen_Get() end
---@param Files TArray<FString>
---@param RootFolderFullPath FString
---@param Ext FString
function UVictoryBPFunctionLibrary:JoyFileIO_GetFilesInRootAndAllSubFolders(Files, RootFolderFullPath, Ext) end
---@param Files TArray<FString>
---@param RootFolderFullPath FString
---@param Ext FString
function UVictoryBPFunctionLibrary:JoyFileIO_GetFiles(Files, RootFolderFullPath, Ext) end
---@param Files TArray<FString>
---@param RootFolderFullPath FString
---@param Ext FString
function UVictoryBPFunctionLibrary:JoyFileIO_GetDirectories(Files, RootFolderFullPath, Ext) end
---@param WorldContextObject UObject
---@param WidgetClass TSubclassOf<UUserWidget>
function UVictoryBPFunctionLibrary:IsWidgetOfClassInViewport(WorldContextObject, WidgetClass) end
---@param WorldContextObject UObject
function UVictoryBPFunctionLibrary:IsStandAlone(WorldContextObject) end
---@param Plane FPlane
---@param Point FVector
---@param Tolerance float
function UVictoryBPFunctionLibrary:IsPointOnPlane(Plane, Point, Tolerance) end
---@param String FString
function UVictoryBPFunctionLibrary:IsAlphaNumeric(String) end
---@param Parent UWidget
---@param Index int32
---@param Content UWidget
function UVictoryBPFunctionLibrary:InsertChildAt(Parent, Index, Content) end
---@param VerticalFOV float
---@param AspectRatio float
function UVictoryBPFunctionLibrary:HorizontalFOV(VerticalFOV, AspectRatio) end
---@param LevelInstance ULevelStreamingDynamic
function UVictoryBPFunctionLibrary:HideStreamingLevel(LevelInstance) end
---@param SearchIn FString
---@param SubString FString
---@param SearchCase ESearchCase::Type
---@param SearchDir ESearchDir::Type
function UVictoryBPFunctionLibrary:HasSubstring(SearchIn, SubString, SearchCase, SearchDir) end
function UVictoryBPFunctionLibrary:GraphicsSettings__SetFrameRateToBeUnbound() end
---@param NewValue float
function UVictoryBPFunctionLibrary:GraphicsSettings__SetFrameRateCap(NewValue) end
---@param ParentUserWidget UUserWidget
---@param Name FName
function UVictoryBPFunctionLibrary:GetWidgetFromName(ParentUserWidget, Name) end
---@param WorldContextObject UObject
---@param ViewportPosition FVector2D
---@param TraceChannel ECollisionChannel
---@param bTraceComplex boolean
---@param OutHitResult FHitResult
function UVictoryBPFunctionLibrary:GetViewportPositionHitResultByChannel(WorldContextObject, ViewportPosition, TraceChannel, bTraceComplex, OutHitResult) end
---@param WorldContextObject UObject
---@param ScreenPosition FVector2D
---@param OutViewportPosition FVector2D
function UVictoryBPFunctionLibrary:GetViewportPosition(WorldContextObject, ScreenPosition, OutViewportPosition) end
---@param ParentLocation FVector
---@param ParentRotation FRotator
---@param ChildLocation FVector
function UVictoryBPFunctionLibrary:GetVectorRelativeLocation(ParentLocation, ParentRotation, ChildLocation) end
---@param UnixTimeStamp int32
---@param UTCTime FDateTime
function UVictoryBPFunctionLibrary:GetUTCFromUnixTimeStamp(UnixTimeStamp, UTCTime) end
---@param IsAMD boolean
---@param IsNvidia boolean
---@param IsIntel boolean
---@param IsUnknown boolean
---@param UnknownId int32
function UVictoryBPFunctionLibrary:GetUserDisplayAdapterBrand(IsAMD, IsNvidia, IsIntel, IsUnknown, UnknownId) end
---@param UTCTime FDateTime
function UVictoryBPFunctionLibrary:GetUnixTimeStamp(UTCTime) end
---@param Actor AActor
function UVictoryBPFunctionLibrary:GetTimeInPlay(Actor) end
---@param Target AActor
function UVictoryBPFunctionLibrary:GetTimeAlive(Target) end
---@param Comp UStaticMeshComponent
---@param VertexPositions TArray<FVector>
function UVictoryBPFunctionLibrary:GetStaticMeshVertexLocations(Comp, VertexPositions) end
---@param FilePath FString
function UVictoryBPFunctionLibrary:GetSoundWaveFromFile(FilePath) end
---@param ParentRotation FRotator
---@param ChildRotation FRotator
function UVictoryBPFunctionLibrary:GetRotatorRelativeRotation(ParentRotation, ChildRotation) end
function UVictoryBPFunctionLibrary:GetPlayerUniqueNetID() end
---@param WorldContextObject UObject
---@param PlayerStartName FString
function UVictoryBPFunctionLibrary:GetPlayerStart(WorldContextObject, PlayerStartName) end
---@param Obj UObject
function UVictoryBPFunctionLibrary:GetObjectPath(Obj) end
---@param WorldContextObject UObject
---@param NamesOfLoadedLevels TArray<FString>
function UVictoryBPFunctionLibrary:GetNamesOfLoadedLevels(WorldContextObject, NamesOfLoadedLevels) end
---@param LevelInstance ULevelStreamingDynamic
function UVictoryBPFunctionLibrary:GetLevelInstanceInfo(LevelInstance) end
function UVictoryBPFunctionLibrary:GetHeadMountedDisplayDeviceType() end
---@param Target AActor
function UVictoryBPFunctionLibrary:GetGenericTeamId(Target) end
---@param WorldContextObject UObject
---@param WidgetClass TSubclassOf<UUserWidget>
---@param TopLevelOnly boolean
function UVictoryBPFunctionLibrary:GetFirstWidgetOfClass(WorldContextObject, WidgetClass, TopLevelOnly) end
---@param CollisionComponent UPrimitiveComponent
---@param Point FVector
---@param ClosestPointOnCollision FVector
function UVictoryBPFunctionLibrary:GetDistanceToCollision(CollisionComponent, Point, ClosestPointOnCollision) end
---@param CollisionComponent1 UPrimitiveComponent
---@param CollisionComponent2 UPrimitiveComponent
---@param PointOnSurface1 FVector
---@param PointOnSurface2 FVector
function UVictoryBPFunctionLibrary:GetDistanceBetweenComponentSurfaces(CollisionComponent1, CollisionComponent2, PointOnSurface1, PointOnSurface2) end
---@param Target AActor
function UVictoryBPFunctionLibrary:GetCreationTime(Target) end
---@param ParentComponent USceneComponent
---@param ChildComponent USceneComponent
function UVictoryBPFunctionLibrary:GetComponentRelativeRotation(ParentComponent, ChildComponent) end
---@param ParentComponent USceneComponent
---@param ChildComponent USceneComponent
function UVictoryBPFunctionLibrary:GetComponentRelativeLocation(ParentComponent, ChildComponent) end
function UVictoryBPFunctionLibrary:GetCommandLine() end
---@param WorldContextObject UObject
---@param ActorClass TSubclassOf<AActor>
---@param Center FVector
---@param Radius float
---@param IsValid boolean
function UVictoryBPFunctionLibrary:GetClosestActorOfClassInRadiusOfLocation(WorldContextObject, ActorClass, Center, Radius, IsValid) end
---@param WorldContextObject UObject
---@param ActorClass TSubclassOf<AActor>
---@param ActorCenter AActor
---@param Radius float
---@param IsValid boolean
function UVictoryBPFunctionLibrary:GetClosestActorOfClassInRadiusOfActor(WorldContextObject, ActorClass, ActorCenter, Radius, IsValid) end
---@param Points TArray<FVector>
---@param Center FVector
---@param Extent FVector
function UVictoryBPFunctionLibrary:GetBoxContainingWorldPoints(Points, Center, Extent) end
---@param WorldContextObject UObject
---@param WidgetClass TSubclassOf<UUserWidget>
---@param FoundWidgets TArray<UUserWidget>
---@param TopLevelOnly boolean
function UVictoryBPFunctionLibrary:GetAllWidgetsOfClass(WorldContextObject, WidgetClass, FoundWidgets, TopLevelOnly) end
---@param SkeletalMeshComp USkeletalMeshComponent
---@param StartingBoneName FName
---@param BoneNames TArray<FName>
function UVictoryBPFunctionLibrary:GetAllBoneNamesBelowBone(SkeletalMeshComp, StartingBoneName, BoneNames) end
---@param ParentActor AActor
---@param ChildActor AActor
function UVictoryBPFunctionLibrary:GetActorRelativeRotation(ParentActor, ChildActor) end
---@param ParentActor AActor
---@param ChildActor AActor
function UVictoryBPFunctionLibrary:GetActorRelativeLocation(ParentActor, ChildActor) end
---@param PlayerController APlayerController
function UVictoryBPFunctionLibrary:FlushPressedKeys(PlayerController) end
---@param PC APlayerController
---@param FlashContinuous boolean
---@param MaxFlashCount int32
---@param FlashFrequencyMilliseconds int32
function UVictoryBPFunctionLibrary:FlashGameOnTaskBar(PC, FlashContinuous, MaxFlashCount, FlashFrequencyMilliseconds) end
---@param SaveDirectory FString
---@param JoyfulFileName FString
---@param SaveText FString
---@param AllowOverWriting boolean
function UVictoryBPFunctionLibrary:FileIO__SaveStringTextToFile(SaveDirectory, JoyfulFileName, SaveText, AllowOverWriting) end
---@param SaveDirectory FString
---@param JoyfulFileName FString
---@param SaveText TArray<FString>
---@param AllowOverWriting boolean
function UVictoryBPFunctionLibrary:FileIO__SaveStringArrayToFile(SaveDirectory, JoyfulFileName, SaveText, AllowOverWriting) end
---@param A FVector2D
---@param B FVector2D
---@param ErrorTolerance float
function UVictoryBPFunctionLibrary:EqualEqual_Vector2DVector2D(A, B, ErrorTolerance) end
---@param WorldContextObject UObject
---@param Center FVector
---@param Radius float
---@param NumPoints int32
---@param Thickness float
---@param LineColor FLinearColor
---@param YAxis FVector
---@param ZAxis FVector
---@param Duration float
---@param PersistentLines boolean
function UVictoryBPFunctionLibrary:DrawCircle(WorldContextObject, Center, Radius, NumPoints, Thickness, LineColor, YAxis, ZAxis, Duration, PersistentLines) end
---@param Mesh USkeletalMeshComponent
---@param EndPoint FVector
---@param Socket FName
---@param LineColor FLinearColor
---@param Thickness float
---@param Duration float
function UVictoryBPFunctionLibrary:Draw__Thick3DLineFromSocket(Mesh, EndPoint, Socket, LineColor, Thickness, Duration) end
---@param TheCharacter AActor
---@param EndPoint FVector
---@param Socket FName
---@param LineColor FLinearColor
---@param Thickness float
---@param Duration float
function UVictoryBPFunctionLibrary:Draw__Thick3DLineFromCharacterSocket(TheCharacter, EndPoint, Socket, LineColor, Thickness, Duration) end
---@param StartActor AActor
---@param EndActor AActor
---@param LineColor FLinearColor
---@param Thickness float
---@param Duration float
function UVictoryBPFunctionLibrary:Draw__Thick3DLineBetweenActors(StartActor, EndActor, LineColor, Thickness, Duration) end
---@param Mat UMaterialInterface
---@param Parameter FName
function UVictoryBPFunctionLibrary:DoesMaterialHaveParameter(Mat, Parameter) end
---@param TheSMA AStaticMeshActor
---@param TestPoint FVector
---@param ClosestSurfacePoint FVector
function UVictoryBPFunctionLibrary:DistanceToSurface__DistaceOfPointToMeshSurface(TheSMA, TestPoint, ClosestSurfacePoint) end
---@param TheCharacter AActor
---@param BoneLocations TArray<FVector>
function UVictoryBPFunctionLibrary:Data__GetCharacterBoneLocations(TheCharacter, BoneLocations) end
---@param Width int32
---@param Height int32
---@param ClearColor FLinearColor
---@param Gamma float
function UVictoryBPFunctionLibrary:CreateTextureRenderTarget2D(Width, Height, ClearColor, Gamma) end
---@param WorldContextObject UObject
---@param CompClass TSubclassOf<UPrimitiveComponent>
---@param Name FName
---@param Location FVector
---@param Rotation FRotator
function UVictoryBPFunctionLibrary:CreatePrimitiveComponent(WorldContextObject, CompClass, Name, Location, Rotation) end
---@param Center FVector
---@param Normal FVector
function UVictoryBPFunctionLibrary:CreatePlane(Center, Normal) end
---@param WorldContextObject UObject
---@param TheObjectClass UClass
function UVictoryBPFunctionLibrary:CreateObject(WorldContextObject, TheObjectClass) end
---@param FileToHash FString
---@param FileToStoreHashTo FString
function UVictoryBPFunctionLibrary:CreateMD5Hash(FileToHash, FileToStoreHashTo) end
---@param Source FString
---@param SubString FString
---@param SearchCase ESearchCase::Type
function UVictoryBPFunctionLibrary:CountOccurrancesOfSubString(Source, SubString, SearchCase) end
---@param TheVector FVector
function UVictoryBPFunctionLibrary:Conversions__VectorToRotator(TheVector) end
---@param String FString
---@param ConvertedVector FVector
---@param IsValid boolean
function UVictoryBPFunctionLibrary:Conversions__StringToVector(String, ConvertedVector, IsValid) end
---@param String FString
---@param ConvertedRotator FRotator
---@param IsValid boolean
function UVictoryBPFunctionLibrary:Conversions__StringToRotator(String, ConvertedRotator, IsValid) end
---@param String FString
---@param ConvertedColor FLinearColor
---@param IsValid boolean
function UVictoryBPFunctionLibrary:Conversions__StringToColor(String, ConvertedColor, IsValid) end
---@param TheRotator FRotator
function UVictoryBPFunctionLibrary:Conversions__RotatorToVector(TheRotator) end
---@param Color FLinearColor
---@param ColorAsString FString
function UVictoryBPFunctionLibrary:Conversions__ColorToString(Color, ColorAsString) end
---@param IN_Float float
function UVictoryBPFunctionLibrary:Conversion__FloatToRoundedInteger(IN_Float) end
function UVictoryBPFunctionLibrary:constructRand() end
---@param Target UMeshComponent
---@param Seconds float
---@param bEnableStreaming boolean
---@param CinematicTextureGroups int32
function UVictoryBPFunctionLibrary:Component_PrestreamTextures(Target, Seconds, bEnableStreaming, CinematicTextureGroups) end
---@param MD5HashFile1 FString
---@param MD5HashFile2 FString
function UVictoryBPFunctionLibrary:CompareMD5Hash(MD5HashFile1, MD5HashFile2) end
---@param WorldContextObject UObject
---@param IsValid boolean
---@param ToClone AStaticMeshActor
---@param LocationOffset FVector
---@param RotationOffset FRotator
function UVictoryBPFunctionLibrary:Clone__StaticMeshActor(WorldContextObject, IsValid, ToClone, LocationOffset, RotationOffset) end
function UVictoryBPFunctionLibrary:ClientWindow__GameWindowIsForeGroundInOS() end
---@param TheCharacter ACharacter
---@param NewMaxMoveSpeed float
function UVictoryBPFunctionLibrary:CharacterMovement__SetMaxMoveSpeed(TheCharacter, NewMaxMoveSpeed) end
---@param TheCharacter AActor
function UVictoryBPFunctionLibrary:Character__GetControllerRotation(TheCharacter) end
---@param Target USceneCaptureComponent2D
---@param ImagePath FString
---@param ClearColour FLinearColor
function UVictoryBPFunctionLibrary:CaptureComponent2D_SaveImage(Target, ImagePath, ClearColour) end
---@param Target USceneCaptureComponent2D
---@param Location FVector
---@param OutPixelLocation FVector2D
function UVictoryBPFunctionLibrary:CaptureComponent2D_Project(Target, Location, OutPixelLocation) end
---@param Target ASceneCapture2D
---@param ImagePath FString
---@param ClearColour FLinearColor
function UVictoryBPFunctionLibrary:Capture2D_SaveImage(Target, ImagePath, ClearColour) end
---@param Target ASceneCapture2D
---@param Location FVector
---@param OutPixelLocation FVector2D
function UVictoryBPFunctionLibrary:Capture2D_Project(Target, Location, OutPixelLocation) end
---@param Source FVector
---@param OtherPoints TArray<FVector>
---@param ClosestPoint FVector
function UVictoryBPFunctionLibrary:Calcs__ClosestPointToSourcePoint(Source, OtherPoints, ClosestPoint) end
---@param TargetArray TArray<int32>
---@param bAscendingOrder boolean
---@param VariableName FName
function UVictoryBPFunctionLibrary:Array_Sort(TargetArray, bAscendingOrder, VariableName) end
---@param TargetArray TArray<int32>
---@param Index int32
function UVictoryBPFunctionLibrary:Array_IsValidIndex(TargetArray, Index) end
---@param A FString
---@param B FString
function UVictoryBPFunctionLibrary:AppendMultiple(A, B) end
---@param AnimBPOwner AActor
---@param TheRotation FRotator
---@param Pitch float
---@param Yaw float
function UVictoryBPFunctionLibrary:Animation__GetAimOffsetsFromRotation(AnimBPOwner, TheRotation, Pitch, Yaw) end
---@param AnimBPOwner AActor
---@param Pitch float
---@param Yaw float
function UVictoryBPFunctionLibrary:Animation__GetAimOffsets(AnimBPOwner, Pitch, Yaw) end
---@param WorldContextObject UObject
---@param LevelInstanceInfo FLevelStreamInstanceInfo
function UVictoryBPFunctionLibrary:AddToStreamingLevels(WorldContextObject, LevelInstanceInfo) end
---@param TheActor AActor
---@param AddRot FRotator
function UVictoryBPFunctionLibrary:AddToActorRotation(TheActor, AddRot) end
---@param Target AActor
---@param Seconds float
---@param bEnableStreaming boolean
---@param CinematicTextureGroups int32
function UVictoryBPFunctionLibrary:Actor_PrestreamTextures(Target, Seconds, bEnableStreaming, CinematicTextureGroups) end
---@param ActorToTeleport AActor
---@param DestinationActor AActor
function UVictoryBPFunctionLibrary:Actor__TeleportToActor(ActorToTeleport, DestinationActor) end
---@param ParentActor AActor
---@param ActorsArray TArray<AActor>
function UVictoryBPFunctionLibrary:Actor__GetAttachedActors(ParentActor, ActorsArray) end
---@param TheCharacter AActor
---@param IsValid boolean
function UVictoryBPFunctionLibrary:Accessor__GetPlayerController(TheCharacter, IsValid) end
---@param TheObject UObject
function UVictoryBPFunctionLibrary:Accessor__GetNameAsString(TheObject) end
---@param TheCharacter AActor
---@param IsValid boolean
function UVictoryBPFunctionLibrary:Accessor__GetCharacterSkeletalMesh(TheCharacter, IsValid) end


---@class UVictoryBPHTML : UBlueprintFunctionLibrary
local UVictoryBPHTML = {}

---@param MakeVisible boolean
function UVictoryBPHTML:VictoryHTML5_SetCursorVisible(MakeVisible) end
function UVictoryBPHTML:IsHTML() end


---@class UVictoryTMapComp : UActorComponent
local UVictoryTMapComp = {}

---@param Key FString
function UVictoryTMapComp:String_Vector__Remove(Key) end
---@param Key FString
---@param IsValid boolean
function UVictoryTMapComp:String_Vector__Get(Key, IsValid) end
function UVictoryTMapComp:String_Vector__Clear() end
---@param Key FString
---@param Value FVector
function UVictoryTMapComp:String_Vector__AddPair(Key, Value) end
---@param Key FString
function UVictoryTMapComp:String_String__Remove(Key) end
---@param Key FString
---@param IsValid boolean
function UVictoryTMapComp:String_String__Get(Key, IsValid) end
function UVictoryTMapComp:String_String__Clear() end
---@param Key FString
---@param Value FString
function UVictoryTMapComp:String_String__AddPair(Key, Value) end
---@param Key FString
function UVictoryTMapComp:String_Rotator__Remove(Key) end
---@param Key FString
---@param IsValid boolean
function UVictoryTMapComp:String_Rotator__Get(Key, IsValid) end
function UVictoryTMapComp:String_Rotator__Clear() end
---@param Key FString
---@param Value FRotator
function UVictoryTMapComp:String_Rotator__AddPair(Key, Value) end
---@param Key FString
function UVictoryTMapComp:String_Int__Remove(Key) end
---@param Key FString
---@param IsValid boolean
function UVictoryTMapComp:String_Int__Get(Key, IsValid) end
function UVictoryTMapComp:String_Int__Clear() end
---@param Key FString
---@param Value int32
function UVictoryTMapComp:String_Int__AddPair(Key, Value) end
---@param Key FString
function UVictoryTMapComp:String_Actor__Remove(Key) end
---@param Key FString
---@param IsValid boolean
function UVictoryTMapComp:String_Actor__Get(Key, IsValid) end
function UVictoryTMapComp:String_Actor__Clear() end
---@param Key FString
---@param Value AActor
function UVictoryTMapComp:String_Actor__AddPair(Key, Value) end
---@param Key int32
function UVictoryTMapComp:Int_Vector__Remove(Key) end
---@param Key int32
---@param IsValid boolean
function UVictoryTMapComp:Int_Vector__Get(Key, IsValid) end
function UVictoryTMapComp:Int_Vector__Clear() end
---@param Key int32
---@param Value FVector
function UVictoryTMapComp:Int_Vector__AddPair(Key, Value) end
---@param Key int32
---@param Value float
function UVictoryTMapComp:Int_Float__Remove(Key, Value) end
---@param Key int32
---@param IsValid boolean
function UVictoryTMapComp:Int_Float__Get(Key, IsValid) end
function UVictoryTMapComp:Int_Float__Clear() end
---@param Key int32
---@param Value float
function UVictoryTMapComp:Int_Float__AddPair(Key, Value) end


