---@enum ERequestContentType
local ERequestContentType = {
    x_www_form_urlencoded_url = 0,
    x_www_form_urlencoded_body = 1,
    json = 2,
    binary = 3,
    ERequestContentType_MAX = 4,
}

---@enum ERequestStatus
local ERequestStatus = {
    NotStarted = 0,
    Processing = 1,
    Failed = 2,
    Failed_ConnectionError = 3,
    Succeeded = 4,
    ERequestStatus_MAX = 5,
}

---@enum ERequestVerb
local ERequestVerb = {
    GET = 0,
    POST = 1,
    PUT = 2,
    DEL = 3,
    CUSTOM = 4,
    ERequestVerb_MAX = 5,
}

---@enum EVaJson
local EVaJson = {
    None = 0,
    Null = 1,
    String = 2,
    Number = 3,
    Boolean = 4,
    Array = 5,
    Object = 6,
    EVaJson_MAX = 7,
}

