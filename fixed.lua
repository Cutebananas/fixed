local owner = "Deni210"
local repo = "Hydroxide-Wave-Fix"
local branch = "revision" -- Change this to "main" if "revision" doesn't exist

local function webImport(file)
    -- This builds the link. I removed "/src/" to match the standard Hydroxide layout.
    local url = ("https://raw.githubusercontent.com/%s/%s/%s/%s.lua"):format(owner, repo, branch, file)
    
    print("Attempting to load: " .. url) -- Check your F9 console for this link!

    local success, content = pcall(function()
        return game:HttpGet(url)
    end)

    if success and content and not content:find("404") then
        local func, err = loadstring(content, file .. ".lua")
        if func then
            return func()
        else
            warn("Syntax error in " .. file .. ": " .. tostring(err))
        end
    else
        warn("Failed to fetch: " .. file .. " (Check if the link above is valid)")
    end
end

webImport("init")
webImport("ui/main")
