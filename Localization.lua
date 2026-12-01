local ADDON, ns = ...

ns.locales = ns.locales or {}

local locale = (GetLocale and GetLocale()) or "zhCN"
ns.strings = ns.locales[locale] or ns.locales.zhCN or {}
ns.missing = ns.missing or {}

local function isCJK(text)
	return text:find("[\228-\233]") ~= nil
end

local function noteMissing(text)
	if type(text) ~= "string" or text == "" then
		return
	end
	if isCJK(text) then
		return
	end
	if text:find("^%s*$") or text:find("^%d+$") then
		return
	end
	if text:find("^Interface\\") or text:find("^https?://") then
		return
	end
	ns.missing[text] = true
end

local translateLine

local function lookup(text)
	local value = ns.strings[text]
	if value ~= nil then
		return value
	end

	-- |cAARRGGBB prefix
	local prefix, rest = text:match("^(|c%x%x%x%x%x%x%x%x)(.+)$")
	if prefix then
		local translated = lookup(rest)
		if translated ~= rest then
			return prefix .. translated
		end
	end

	-- |r suffix
	if text:sub(-2) == "|r" then
		local body = text:sub(1, -3)
		local translated = lookup(body)
		if translated ~= body then
			return translated .. "|r"
		end
	end

	-- |T...|t texture markup prefix
	local markup, visible = text:match("^(|T.-|t%s*)(.+)$")
	if markup then
		local translated = lookup(visible)
		if translated ~= visible then
			return markup .. translated
		end
	end

	return text
end

translateLine = function(text)
	local translated = lookup(text)
	if translated ~= text then
		return translated
	end

	local number, rest = text:match("^Prio #(%d+): (.+)$")
	if number then
		return "优先级 #" .. number .. "：" .. ns.Translate(rest)
	end

	rest = text:match("^Category: (.+)$")
	if rest then
		return "分类：" .. ns.Translate(rest)
	end

	rest = text:match("^Current Profile: (.+)$")
	if rest then
		return "当前配置：" .. rest
	end

	number = text:match("^(%d+) config variables will be applied$")
	if number then
		return "将应用 " .. number .. " 项配置"
	end

	local classFile = text:match("^(.+) Color$")
	if classFile and ns.classColors and ns.classColors[classFile] then
		return ns.classColors[classFile] .. "颜色"
	end

	-- "When you have this option checked, <subject> will be hidden<context>."
	local hidingSubject, hidingContext = text:match("^When you have this option checked, (.+) will be hidden(.-)%.$")
	if hidingSubject and ns.hidingSubjects and ns.hidingSubjects[hidingSubject] then
		local contexts = {
			[""] = "将被隐藏。",
			[" during an instance (Dungeon, Raid, PvP, Arena, Scenario) in combat"] = "将在副本（地下城、团队副本、PvP、竞技场、场景战役）的战斗中被隐藏。",
			[" during an instance (Dungeon, Raid, PvP, Arena, Scenario) out of combat"] = "将在副本（地下城、团队副本、PvP、竞技场、场景战役）的非战斗状态中被隐藏。",
			[" during challenge mode (Mythic+) in combat"] = "将在挑战模式（史诗+）的战斗中被隐藏。",
			[" during challenge mode (Mythic+) out of combat"] = "将在挑战模式（史诗+）的非战斗状态中被隐藏。",
			[" during skyriding"] = "将在驭空飞行期间被隐藏。",
			[" in combat"] = "将在战斗中被隐藏。",
		}
		local contextText = contexts[hidingContext]
		if contextText then
			return ns.hidingSubjects[hidingSubject] .. contextText
		end
	end

	-- Tips built with "base." .. ".\nNOTE: ..." style suffixes.
	if text:sub(-1) == "." then
		local body = text:sub(1, -2)
		local translatedBody = lookup(body)
		if translatedBody ~= body then
			local last = translatedBody:sub(-3)
			if last == "。" or last == "！" or last == "？" then
				return translatedBody
			end
			return translatedBody .. "。"
		end
	end

	return text
end

function ns.Translate(text)
	if type(text) ~= "string" or text == "" then
		return text
	end

	local translated = translateLine(text)
	if translated ~= text then
		return translated
	end

	if text:find("\n", 1, true) then
		local parts = {}
		local changed = false
		for line in (text .. "\n"):gmatch("(.-)\n") do
			local translatedLine = translateLine(line)
			if translatedLine ~= line then
				changed = true
			end
			parts[#parts + 1] = translatedLine
		end
		if changed then
			return table.concat(parts, "\n")
		end
	end

	noteMissing(text)
	return text
end
