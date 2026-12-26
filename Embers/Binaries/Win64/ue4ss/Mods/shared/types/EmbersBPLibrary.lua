---@meta

---@class FColorStop
---@field Location FVector2D
---@field Color FColor
local FColorStop = {}



---@class UEmbersFunctionLibrary : UBlueprintFunctionLibrary
local UEmbersFunctionLibrary = {}

---@param ss TArray<FString>
function UEmbersFunctionLibrary:Weave(ss) end
---@param Range FIntPoint
---@param ViewportPoint FVector2D
---@param FOV float
---@param AspectRatio float
function UEmbersFunctionLibrary:ViewportPointGetPianoKey(Range, ViewportPoint, FOV, AspectRatio) end
---@param S FLinearColor
---@param L FLinearColor
function UEmbersFunctionLibrary:SrgbToLinearColor(S, L) end
---@param FixedFrameRate float
function UEmbersFunctionLibrary:SetFixedFrameRate(FixedFrameRate) end
---@param RGB FLinearColor
---@param Hex FString
function UEmbersFunctionLibrary:RGBToHex(RGB, Hex) end
---@param ResX int32
---@param ResY int32
---@param WindowMode EWindowMode::Type
function UEmbersFunctionLibrary:ResizeFrame(ResX, ResY, WindowMode) end
---@param inString FString
---@param Suffix FString
---@param CaseSensitive boolean
---@param Success boolean
function UEmbersFunctionLibrary:RemoveFromEnd(inString, Suffix, CaseSensitive, Success) end
---@param CmdLine FString
---@param Tokens TArray<FString>
---@param Switches TArray<FString>
function UEmbersFunctionLibrary:ParseCommandLine(CmdLine, Tokens, Switches) end
---@param Path FString
function UEmbersFunctionLibrary:MakeDirectory(Path) end
---@param L FLinearColor
---@param S FLinearColor
function UEmbersFunctionLibrary:LinearToSRGB(L, S) end
---@param at int32
---@param IndexArray TArray<int32>
function UEmbersFunctionLibrary:IntRemoveAtSwap(at, IndexArray) end
---@param Max int32
---@param IndexArray TArray<int32>
function UEmbersFunctionLibrary:IntIndexArray(Max, IndexArray) end
---@param dividend int64
---@param divisor int64
---@param modulus int64
function UEmbersFunctionLibrary:Int64Modulus(dividend, divisor, modulus) end
---@param Hex FString
---@param RGB FLinearColor
function UEmbersFunctionLibrary:HexToRGB(Hex, RGB) end
---@param VPClientName FString
function UEmbersFunctionLibrary:GetViewportClientName(VPClientName) end
---@param Array TArray<FString>
---@param Min int32
---@param Max int32
---@param Sub TArray<FString>
function UEmbersFunctionLibrary:GetSubArray(Array, Min, Max, Sub) end
function UEmbersFunctionLibrary:GetSoundfonts() end
function UEmbersFunctionLibrary:GetColorUnderCursor() end
---@param Stops TArray<FColorStop>
---@param Resolution FIntPoint
function UEmbersFunctionLibrary:GenerateGradient(Stops, Resolution) end
---@param Path FString
function UEmbersFunctionLibrary:FilepathMd5(Path) end
---@param InputString FString
---@param Key FString
function UEmbersFunctionLibrary:Encrypt(InputString, Key) end
---@param Color FColor
function UEmbersFunctionLibrary:EncodeColorToFloat(Color) end
---@param Message FString
---@param ID FString
function UEmbersFunctionLibrary:EmberAuth(Message, ID) end
---@param Object UObject
function UEmbersFunctionLibrary:DestroyObject(Object) end
---@param Path FString
function UEmbersFunctionLibrary:DeleteFile(Path) end
---@param InputString FString
---@param Key FString
function UEmbersFunctionLibrary:Decrypt64(InputString, Key) end
---@param InputString FString
---@param Key FString
function UEmbersFunctionLibrary:Decrypt(InputString, Key) end
---@param Float float
function UEmbersFunctionLibrary:DecodeFloatToColor(Float) end
---@param WorldContextObject UObject
---@param ISM UInstancedStaticMeshComponent
---@param Offset float
function UEmbersFunctionLibrary:CullNoteIsm(WorldContextObject, ISM, Offset) end
---@param InFileNames TArray<FString>
---@param Filename FString
function UEmbersFunctionLibrary:ConcatFilesTemp(InFileNames, Filename) end
---@param InFileNames TArray<FString>
---@param RenderFileName FString
---@param OutScriptContent FString
function UEmbersFunctionLibrary:ConcatFilesScript(InFileNames, RenderFileName, OutScriptContent) end
---@param C TArray<FColor>
---@param L TArray<FLinearColor>
function UEmbersFunctionLibrary:ColorArrayToLinear(C, L) end


---@class UEmbersStyleSaveLibrary : UBlueprintFunctionLibrary
local UEmbersStyleSaveLibrary = {}

---@param Style FStyle
---@param Json FString
function UEmbersStyleSaveLibrary:StyleToJson(Style, Json) end
---@param StyleSet FStyleSet
---@param Json FString
function UEmbersStyleSaveLibrary:StylesetToJson(StyleSet, Json) end
---@param StyleSet FStyleSet
---@param Success boolean
function UEmbersStyleSaveLibrary:StyleSetToFolder(StyleSet, Success) end
---@param StyleName FString
---@param Set FString
---@param Exists boolean
function UEmbersStyleSaveLibrary:StyleExists(StyleName, Set, Exists) end
---@param Style FStyle
---@param Set FString
---@param Success boolean
function UEmbersStyleSaveLibrary:SaveStyle(Style, Set, Success) end
---@param StyleName FString
---@param Set FString
---@param NewName FString
---@param Success boolean
function UEmbersStyleSaveLibrary:RenameStyle(StyleName, Set, NewName, Success) end
---@param Json FString
---@param StyleSet FStyleSet
---@param OutString FString
function UEmbersStyleSaveLibrary:JsonToStyleset(Json, StyleSet, OutString) end
---@param Json FString
---@param Style FStyle
---@param OutString FString
function UEmbersStyleSaveLibrary:JsonToStyle(Json, Style, OutString) end
---@param Path FString
---@param Success boolean
function UEmbersStyleSaveLibrary:ImportStyle(Path, Success) end
---@param StyleName FString
---@param Set FString
---@param Style FStyle
function UEmbersStyleSaveLibrary:GetStyleFromPath(StyleName, Set, Style) end
---@param StyleSets TArray<FStyleSet>
---@param Styles TArray<FStyle>
function UEmbersStyleSaveLibrary:GetAllStyles(StyleSets, Styles) end
---@param FolderName FString
---@param StyleSet FStyleSet
function UEmbersStyleSaveLibrary:FolderToStyleSet(FolderName, StyleSet) end
---@param Style FStyle
---@param FolderPath FString
---@param Success boolean
function UEmbersStyleSaveLibrary:ExportStyle(Style, FolderPath, Success) end
---@param Left FStyle
---@param Right FStyle
function UEmbersStyleSaveLibrary:EqualEqual_FStyleFStyle(Left, Right) end
---@param StyleName FString
---@param Set FString
---@param Success boolean
function UEmbersStyleSaveLibrary:DuplicateStyle(StyleName, Set, Success) end
---@param StyleName FString
---@param Set FString
---@param Success boolean
function UEmbersStyleSaveLibrary:DeleteStyle(StyleName, Set, Success) end


