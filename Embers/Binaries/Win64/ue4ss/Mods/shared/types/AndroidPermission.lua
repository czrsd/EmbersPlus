---@meta

---@class UAndroidPermissionCallbackProxy : UObject
---@field OnPermissionsGrantedDynamicDelegate FAndroidPermissionCallbackProxyOnPermissionsGrantedDynamicDelegate
local UAndroidPermissionCallbackProxy = {}



---@class UAndroidPermissionFunctionLibrary : UBlueprintFunctionLibrary
local UAndroidPermissionFunctionLibrary = {}

---@param permission FString
function UAndroidPermissionFunctionLibrary:CheckPermission(permission) end
---@param Permissions TArray<FString>
function UAndroidPermissionFunctionLibrary:AcquirePermissions(Permissions) end


