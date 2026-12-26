---@meta

---@class UGooglePADFunctionLibrary : UBlueprintFunctionLibrary
local UGooglePADFunctionLibrary = {}

function UGooglePADFunctionLibrary:ShowCellularDataConfirmation() end
---@param Name FString
function UGooglePADFunctionLibrary:RequestRemoval(Name) end
---@param AssetPacks TArray<FString>
function UGooglePADFunctionLibrary:RequestInfo(AssetPacks) end
---@param AssetPacks TArray<FString>
function UGooglePADFunctionLibrary:RequestDownload(AssetPacks) end
---@param State int32
function UGooglePADFunctionLibrary:ReleaseDownloadState(State) end
---@param Location int32
function UGooglePADFunctionLibrary:ReleaseAssetPackLocation(Location) end
---@param State int32
function UGooglePADFunctionLibrary:GetTotalBytesToDownload(State) end
---@param Location int32
function UGooglePADFunctionLibrary:GetStorageMethod(Location) end
---@param Status EGooglePADCellularDataConfirmStatus
function UGooglePADFunctionLibrary:GetShowCellularDataConfirmationStatus(Status) end
---@param State int32
function UGooglePADFunctionLibrary:GetDownloadStatus(State) end
---@param Name FString
---@param State int32
function UGooglePADFunctionLibrary:GetDownloadState(Name, State) end
---@param State int32
function UGooglePADFunctionLibrary:GetBytesDownloaded(State) end
---@param Location int32
function UGooglePADFunctionLibrary:GetAssetsPath(Location) end
---@param Name FString
---@param Location int32
function UGooglePADFunctionLibrary:GetAssetPackLocation(Name, Location) end
---@param AssetPacks TArray<FString>
function UGooglePADFunctionLibrary:CancelDownload(AssetPacks) end


