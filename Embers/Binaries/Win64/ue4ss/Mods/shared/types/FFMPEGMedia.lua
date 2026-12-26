---@meta

---@class FEmbersRecordOptions
---@field Resolution FIntPoint
---@field FrameRate int32
---@field Crf int32
---@field Bitrate int32
---@field Preset FString
---@field Tune FString
---@field Soundfont FString
---@field SamplesPerPixel float
local FEmbersRecordOptions = {}



---@class UEmbersFFFunctionLibrary : UBlueprintFunctionLibrary
local UEmbersFFFunctionLibrary = {}

function UEmbersFFFunctionLibrary:StopRecord() end
---@param OutPath FString
---@param Options FEmbersRecordOptions
function UEmbersFFFunctionLibrary:StartRecord(OutPath, Options) end
---@param VideoPath FString
---@param AudioPath FString
---@param OutPath FString
function UEmbersFFFunctionLibrary:CombineAudioVideo(VideoPath, AudioPath, OutPath) end


---@class UEmbersFFViewportClient : UGameViewportClient
---@field DeviceNum FString
---@field H264Crf FString
---@field RenderOptions FEmbersRecordOptions
---@field DeviceIndex int32
---@field ProgressFunc UFunction
---@field FinishFunc UFunction
local UEmbersFFViewportClient = {}



