---@meta

---@class ULyricYaml : UBlueprintFunctionLibrary
local ULyricYaml = {}

---@param Yaml FString
function ULyricYaml:YamlToStruct(Yaml) end
---@param Yaml FString
function ULyricYaml:YamlToJson(Yaml) end
---@param Struct UStruct
function ULyricYaml:UStructToYaml(Struct) end
---@param Json FString
function ULyricYaml:JsonToYaml(Json) end
---@param Yaml FString
function ULyricYaml:IsValidYaml(Yaml) end


