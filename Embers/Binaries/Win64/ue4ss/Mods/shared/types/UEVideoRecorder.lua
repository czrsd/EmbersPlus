---@meta

---@class AVideoRecordActor : AActor
local AVideoRecordActor = {}

function AVideoRecordActor:StopRecord() end
---@param Filename FString
---@param Width int32
---@param Height int32
---@param Format VideoFormat
---@param FPS FPS
---@param Codec Codec
---@param cq int32
---@param Preset PresetNV
function AVideoRecordActor:StartRecordNV(Filename, Width, Height, Format, FPS, Codec, cq, Preset) end
---@param Filename FString
---@param Width int32
---@param Height int32
---@param Format VideoFormat
---@param FPS FPS
---@param Codec Codec
---@param Crf int32
---@param Preset Preset
function AVideoRecordActor:StartRecord(Filename, Width, Height, Format, FPS, Codec, Crf, Preset) end
---@param Filename FString
function AVideoRecordActor:Screenshot(Filename) end
function AVideoRecordActor:IsEncodingFinished() end
---@param enable boolean
function AVideoRecordActor:CaptureGUI(enable) end


---@class UVideoRecordGameViewportClient : UGameViewportClient
local UVideoRecordGameViewportClient = {}


