---@meta

---@class FDiacriticReplacement
---@field Replacement FString
---@field Pattern FString
local FDiacriticReplacement = {}



---@class FRegexResult
---@field SearchString FString
---@field Pattern FString
---@field SubResult TMap<int32, FString>
local FRegexResult = {}



---@class URegularExpressionBlueprintsBPLibrary : UBlueprintFunctionLibrary
local URegularExpressionBlueprintsBPLibrary = {}

---@param In FString
function URegularExpressionBlueprintsBPLibrary:SimpleMatchSpecificWholeWord(In) end
function URegularExpressionBlueprintsBPLibrary:SimpleMatchFormattedPrice() end
function URegularExpressionBlueprintsBPLibrary:SimpleMatchFormattedNumber() end
function URegularExpressionBlueprintsBPLibrary:SimpleMatchAnyWholeWord() end
function URegularExpressionBlueprintsBPLibrary:SimpleMatchAnyWholeNumber() end
function URegularExpressionBlueprintsBPLibrary:ResetLog() end
---@param String FString
function URegularExpressionBlueprintsBPLibrary:ReplaceDiacritics(String) end
---@param SearchString FString
---@param Pattern FString
function URegularExpressionBlueprintsBPLibrary:RegularExpression(SearchString, Pattern) end
---@param text FString
---@param PrintToScreen boolean
---@param PrintToLog boolean
---@param TextColor FLinearColor
---@param Scale float
---@param Duration float
---@param Key FName
---@param CountOccurrences boolean
function URegularExpressionBlueprintsBPLibrary:PrintStringPlus(text, PrintToScreen, PrintToLog, TextColor, Scale, Duration, Key, CountOccurrences) end
---@param RegularExpressionResult TArray<FRegexResult>
---@param PrintToScreen boolean
---@param PrintToLog boolean
---@param TextColor FLinearColor
---@param Duration float
function URegularExpressionBlueprintsBPLibrary:PrintRegularExpressionResult(RegularExpressionResult, PrintToScreen, PrintToLog, TextColor, Duration) end
---@param In FString
function URegularExpressionBlueprintsBPLibrary:Optional(In) end
---@param In FString
function URegularExpressionBlueprintsBPLibrary:Not(In) end
function URegularExpressionBlueprintsBPLibrary:MatchWordCharacter() end
function URegularExpressionBlueprintsBPLibrary:MatchUppercaseCharacter() end
---@param In FString
function URegularExpressionBlueprintsBPLibrary:MatchOneOrMoreWithLotsOfGroups(In) end
---@param In FString
function URegularExpressionBlueprintsBPLibrary:MatchOneOrMoreWithFewerGroups(In) end
function URegularExpressionBlueprintsBPLibrary:MatchNumberCharacter() end
function URegularExpressionBlueprintsBPLibrary:MatchLowercaseCharacter() end
---@param In FString
function URegularExpressionBlueprintsBPLibrary:MatchLiteral(In) end
function URegularExpressionBlueprintsBPLibrary:MatchAnything() end
function URegularExpressionBlueprintsBPLibrary:MatchAnyCaseCharacter() end
---@param In FString
---@param Occurrences boolean
---@param MinOccurrences int32
---@param MaxOccurrences int32
function URegularExpressionBlueprintsBPLibrary:List(In, Occurrences, MinOccurrences, MaxOccurrences) end
---@param String FString
---@param PerWord boolean
function URegularExpressionBlueprintsBPLibrary:InitialCapitals(String, PerWord) end
---@param In FString
function URegularExpressionBlueprintsBPLibrary:Discard(In) end
---@param A FString
---@param B FString
function URegularExpressionBlueprintsBPLibrary:Concat_StrOrStr(A, B) end
---@param In FString
function URegularExpressionBlueprintsBPLibrary:CaptureOne(In) end
---@param In FString
function URegularExpressionBlueprintsBPLibrary:CaptureAll(In) end


