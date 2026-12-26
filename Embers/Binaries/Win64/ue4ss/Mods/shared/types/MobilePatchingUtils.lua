---@meta

---@class UMobileInstalledContent : UObject
local UMobileInstalledContent = {}

---@param PakOrder int32
---@param MountPoint FString
function UMobileInstalledContent:Mount(PakOrder, MountPoint) end
function UMobileInstalledContent:GetInstalledContentSize() end
function UMobileInstalledContent:GetDiskFreeSpace() end


---@class UMobilePatchingLibrary : UBlueprintFunctionLibrary
local UMobilePatchingLibrary = {}

---@param RemoteManifestURL FString
---@param CloudURL FString
---@param InstallDirectory FString
---@param OnSucceeded FRequestContentOnSucceeded
---@param OnFailed FRequestContentOnFailed
function UMobilePatchingLibrary:RequestContent(RemoteManifestURL, CloudURL, InstallDirectory, OnSucceeded, OnFailed) end
function UMobilePatchingLibrary:HasActiveWiFiConnection() end
function UMobilePatchingLibrary:GetSupportedPlatformNames() end
---@param InstallDirectory FString
function UMobilePatchingLibrary:GetInstalledContent(InstallDirectory) end
function UMobilePatchingLibrary:GetActiveDeviceProfileName() end


---@class UMobilePendingContent : UMobileInstalledContent
local UMobilePendingContent = {}

---@param OnSucceeded FStartInstallOnSucceeded
---@param OnFailed FStartInstallOnFailed
function UMobilePendingContent:StartInstall(OnSucceeded, OnFailed) end
function UMobilePendingContent:GetTotalDownloadedSize() end
function UMobilePendingContent:GetRequiredDiskSpace() end
function UMobilePendingContent:GetInstallProgress() end
function UMobilePendingContent:GetDownloadStatusText() end
function UMobilePendingContent:GetDownloadSpeed() end
function UMobilePendingContent:GetDownloadSize() end


