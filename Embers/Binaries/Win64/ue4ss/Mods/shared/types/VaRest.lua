---@meta

---@class FVaRestCallResponse
---@field Request UVaRestRequestJSON
---@field Callback FVaRestCallResponseCallback
local FVaRestCallResponse = {}



---@class UVaRestJsonObject : UObject
local UVaRestJsonObject = {}

---@param Path FString
---@param bIsRelativeToProjectDir boolean
function UVaRestJsonObject:WriteToFilePath(Path, bIsRelativeToProjectDir) end
---@param FieldName FString
---@param StringValue FString
function UVaRestJsonObject:SetStringField(FieldName, StringValue) end
---@param FieldName FString
---@param StringArray TArray<FString>
function UVaRestJsonObject:SetStringArrayField(FieldName, StringArray) end
---@param FieldName FString
---@param JsonObject UVaRestJsonObject
function UVaRestJsonObject:SetObjectField(FieldName, JsonObject) end
---@param FieldName FString
---@param ObjectArray TArray<UVaRestJsonObject>
function UVaRestJsonObject:SetObjectArrayField(FieldName, ObjectArray) end
---@param FieldName FString
---@param Number float
function UVaRestJsonObject:SetNumberField(FieldName, Number) end
---@param FieldName FString
---@param NumberArray TArray<float>
function UVaRestJsonObject:SetNumberArrayField(FieldName, NumberArray) end
---@param FieldName FString
---@param Number int32
function UVaRestJsonObject:SetIntegerField(FieldName, Number) end
---@param FieldName FString
---@param JsonValue UVaRestJsonValue
function UVaRestJsonObject:SetField(FieldName, JsonValue) end
---@param FieldName FString
---@param InValue boolean
function UVaRestJsonObject:SetBoolField(FieldName, InValue) end
---@param FieldName FString
---@param BoolArray TArray<boolean>
function UVaRestJsonObject:SetBoolArrayField(FieldName, BoolArray) end
---@param FieldName FString
---@param inArray TArray<UVaRestJsonValue>
function UVaRestJsonObject:SetArrayField(FieldName, inArray) end
function UVaRestJsonObject:Reset() end
---@param FieldName FString
function UVaRestJsonObject:RemoveField(FieldName) end
---@param InJsonObject UVaRestJsonObject
---@param Overwrite boolean
function UVaRestJsonObject:MergeJsonObject(InJsonObject, Overwrite) end
---@param FieldName FString
function UVaRestJsonObject:HasField(FieldName) end
---@param FieldName FString
function UVaRestJsonObject:GetStringField(FieldName) end
---@param FieldName FString
function UVaRestJsonObject:GetStringArrayField(FieldName) end
---@param FieldName FString
function UVaRestJsonObject:GetObjectField(FieldName) end
---@param FieldName FString
function UVaRestJsonObject:GetObjectArrayField(FieldName) end
---@param FieldName FString
function UVaRestJsonObject:GetNumberField(FieldName) end
---@param FieldName FString
function UVaRestJsonObject:GetNumberArrayField(FieldName) end
---@param FieldName FString
function UVaRestJsonObject:GetIntegerField(FieldName) end
function UVaRestJsonObject:GetFieldNames() end
---@param FieldName FString
function UVaRestJsonObject:GetField(FieldName) end
---@param FieldName FString
function UVaRestJsonObject:GetBoolField(FieldName) end
---@param FieldName FString
function UVaRestJsonObject:GetBoolArrayField(FieldName) end
---@param FieldName FString
function UVaRestJsonObject:GetArrayField(FieldName) end
function UVaRestJsonObject:EncodeJsonToSingleString() end
function UVaRestJsonObject:EncodeJson() end
---@param JsonString FString
---@param bUseIncrementalParser boolean
function UVaRestJsonObject:DecodeJson(JsonString, bUseIncrementalParser) end


---@class UVaRestJsonValue : UObject
local UVaRestJsonValue = {}

function UVaRestJsonValue:IsNull() end
function UVaRestJsonValue:GetTypeString() end
function UVaRestJsonValue:GetType() end
---@param WorldContextObject UObject
---@param StringValue FString
function UVaRestJsonValue:ConstructJsonValueString(WorldContextObject, StringValue) end
---@param WorldContextObject UObject
---@param JsonObject UVaRestJsonObject
function UVaRestJsonValue:ConstructJsonValueObject(WorldContextObject, JsonObject) end
---@param WorldContextObject UObject
---@param Number float
function UVaRestJsonValue:ConstructJsonValueNumber(WorldContextObject, Number) end
---@param WorldContextObject UObject
---@param InValue boolean
function UVaRestJsonValue:ConstructJsonValueBool(WorldContextObject, InValue) end
---@param WorldContextObject UObject
---@param inArray TArray<UVaRestJsonValue>
function UVaRestJsonValue:ConstructJsonValueArray(WorldContextObject, inArray) end
function UVaRestJsonValue:AsString() end
function UVaRestJsonValue:AsObject() end
function UVaRestJsonValue:AsNumber() end
function UVaRestJsonValue:AsBool() end
function UVaRestJsonValue:AsArray() end


---@class UVaRestLibrary : UBlueprintFunctionLibrary
local UVaRestLibrary = {}

---@param StringToHash FString
function UVaRestLibrary:StringToSha1(StringToHash) end
---@param StringToHash FString
function UVaRestLibrary:StringToMd5(StringToHash) end
---@param Source FString
function UVaRestLibrary:PercentEncode(Source) end
---@param data TArray<uint8>
---@param Dest FString
function UVaRestLibrary:Base64EncodeData(data, Dest) end
---@param Source FString
function UVaRestLibrary:Base64Encode(Source) end
---@param Source FString
---@param Dest TArray<uint8>
function UVaRestLibrary:Base64DecodeData(Source, Dest) end
---@param Source FString
---@param Dest FString
function UVaRestLibrary:Base64Decode(Source, Dest) end


---@class UVaRestRequestJSON : UObject
---@field OnRequestComplete FVaRestRequestJSONOnRequestComplete
---@field OnRequestFail FVaRestRequestJSONOnRequestFail
---@field ResponseSize int32
---@field ResponseContent FString
---@field bIsValidJsonResponse boolean
---@field RequestJsonObj UVaRestJsonObject
---@field ResponseJsonObj UVaRestJsonObject
local UVaRestRequestJSON = {}

---@param Verb ERequestVerb
function UVaRestRequestJSON:SetVerb(Verb) end
---@param URL FString
function UVaRestRequestJSON:SetURL(URL) end
---@param Content FString
function UVaRestRequestJSON:SetStringRequestContent(Content) end
---@param JsonObject UVaRestJsonObject
function UVaRestRequestJSON:SetResponseObject(JsonObject) end
---@param JsonObject UVaRestJsonObject
function UVaRestRequestJSON:SetRequestObject(JsonObject) end
---@param HeaderName FString
---@param HeaderValue FString
function UVaRestRequestJSON:SetHeader(HeaderName, HeaderValue) end
---@param Verb FString
function UVaRestRequestJSON:SetCustomVerb(Verb) end
---@param ContentType ERequestContentType
function UVaRestRequestJSON:SetContentType(ContentType) end
---@param Content TArray<uint8>
function UVaRestRequestJSON:SetBinaryRequestContent(Content) end
---@param ContentType FString
function UVaRestRequestJSON:SetBinaryContentType(ContentType) end
function UVaRestRequestJSON:ResetResponseData() end
function UVaRestRequestJSON:ResetRequestData() end
function UVaRestRequestJSON:ResetData() end
---@param Tag FName
function UVaRestRequestJSON:RemoveTag(Tag) end
---@param URL FString
function UVaRestRequestJSON:ProcessURL(URL) end
---@param Tag FName
function UVaRestRequestJSON:HasTag(Tag) end
function UVaRestRequestJSON:GetURL() end
function UVaRestRequestJSON:GetStatus() end
function UVaRestRequestJSON:GetResponseObject() end
---@param HeaderName FString
function UVaRestRequestJSON:GetResponseHeader(HeaderName) end
---@param bCacheResponseContent boolean
function UVaRestRequestJSON:GetResponseContentAsString(bCacheResponseContent) end
function UVaRestRequestJSON:GetResponseCode() end
function UVaRestRequestJSON:GetRequestObject() end
function UVaRestRequestJSON:GetAllResponseHeaders() end
function UVaRestRequestJSON:ExecuteProcessRequest() end
function UVaRestRequestJSON:Cancel() end
---@param URL FString
---@param Result UVaRestJsonObject
---@param WorldContextObject UObject
---@param LatentInfo FLatentActionInfo
function UVaRestRequestJSON:ApplyURL(URL, Result, WorldContextObject, LatentInfo) end
---@param Tag FName
function UVaRestRequestJSON:AddTag(Tag) end


---@class UVaRestSettings : UObject
---@field bExtendedLog boolean
---@field bUseChunkedParser boolean
local UVaRestSettings = {}



---@class UVaRestSubsystem : UGameInstanceSubsystem
---@field RequestMap TMap<UVaRestRequestJSON, FVaRestCallResponse>
---@field Settings UVaRestSettings
local UVaRestSubsystem = {}

---@param Path FString
---@param bIsRelativeToContentDir boolean
function UVaRestSubsystem:LoadJsonFromFile(Path, bIsRelativeToContentDir) end
function UVaRestSubsystem:GetSettings() end
---@param Verb ERequestVerb
---@param ContentType ERequestContentType
function UVaRestSubsystem:ConstructVaRestRequestExt(Verb, ContentType) end
function UVaRestSubsystem:ConstructVaRestRequest() end
function UVaRestSubsystem:ConstructVaRestJsonObject() end
---@param URL FString
---@param Verb ERequestVerb
---@param ContentType ERequestContentType
---@param VaRestJson UVaRestJsonObject
---@param Callback FCallURLCallback
function UVaRestSubsystem:CallURL(URL, Verb, ContentType, VaRestJson, Callback) end


