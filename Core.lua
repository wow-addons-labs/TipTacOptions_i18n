local ADDON, ns = ...

local OPTIONS_ADDON = "TipTacOptions"
local applied = false

ns.popupContext = ns.popupContext or 0
ns.missing = ns.missing or {}
ns.errors = ns.errors or {}

-- Lua functions cannot hold fields, so wrap markers must live on tables
-- (option/dropdown tables) or in this weak-keyed set, never on the function.
local wrappedFunctions = setmetatable({}, { __mode = "k" })

local function addPopupContext(delta)
	ns.popupContext = (ns.popupContext or 0) + delta
	if ns.popupContext < 0 then
		ns.popupContext = 0
	end
end

function ns.TranslateDropDownLabel(dropDown)
	if not dropDown then
		return
	end

	local label = dropDown.label or dropDown
	if type(label.GetText) ~= "function" or type(label.SetText) ~= "function" then
		return
	end

	local text = label:GetText()
	if type(text) ~= "string" or text == "" then
		return
	end

	local translated = ns.Translate(text)
	if translated ~= text then
		label:SetText(translated)
	end
end

function ns.WrapSelectValue(dropDown)
	local original = dropDown and dropDown.selectValueFunc
	if type(original) ~= "function" or wrappedFunctions[original] then
		return
	end

	-- init functions re-assign selectValueFunc every time a menu opens,
	-- so wrap by identity instead of a one-shot flag on the dropdown.
	local wrapped = function(dd, entry, index)
		original(dd, entry, index)
		ns.TranslateDropDownLabel(dd)
	end
	wrappedFunctions[wrapped] = true
	dropDown.selectValueFunc = wrapped
end

local function translateList(option)
	if type(option.list) ~= "table" or option.media then
		return
	end

	local translatedList = {}
	for text, value in pairs(option.list) do
		if type(text) == "string" then
			local translatedText = ns.Translate(text)
			if translatedText ~= text and translatedList[translatedText] ~= nil then
				-- Never lose a choice because two English labels became identical.
				translatedText = text
			end
			if type(value) == "table" and type(value.tip) == "string" then
				value.tip = ns.Translate(value.tip)
			end
			translatedList[translatedText] = value
		else
			translatedList[text] = value
		end
	end
	option.list = translatedList
end

local function applyToOption(option)
	if type(option) ~= "table" then
		return
	end

	if type(option.label) == "string" then
		option.label = ns.Translate(option.label)
	end
	if type(option.tip) == "string" then
		option.tip = ns.Translate(option.tip)
	end

	translateList(option)

	if option.type == "TextOnly" and type(option.get) == "function" and not option.__ttiGetWrapped then
		local originalGet = option.get
		local wrapped = function(...)
			local value = originalGet(...)
			if type(value) == "string" then
				return ns.Translate(value)
			end
			return value
		end
		option.get = wrapped
		option.__ttiGetWrapped = true
	end

	if type(option.init) == "function" and not option.__ttiInitWrapped and not option.media then
		local originalInit = option.init

		-- Profile names are chosen by the user and must never be translated.
		local layouts = _G.TipTacLayouts
		local isProfileInit = layouts and (
			originalInit == layouts.SwitchProfile_Init or
			originalInit == layouts.CopyProfile_Init or
			originalInit == layouts.DeleteProfile_Init
		)

		local wrapped = function(dropDown, list)
			originalInit(dropDown, list)

			if type(list) == "table" then
				for _, entry in ipairs(list) do
					if type(entry) == "table" then
						if not isProfileInit and type(entry.text) == "string" then
							entry.text = ns.Translate(entry.text)
						end
						if type(entry.tip) == "string" then
							entry.tip = ns.Translate(entry.tip)
						end
					end
				end

				-- The dropdown library appends an English "No items" header itself
				-- right after this call, so provide the translated header first.
				if #list == 0 then
					list[1] = { text = ns.Translate("No items"), header = true }
				end
			end

			ns.TranslateDropDownLabel(dropDown)
			ns.WrapSelectValue(dropDown)
		end
		option.init = wrapped
		option.__ttiInitWrapped = true
	end

	if option.type == "Button" and type(option.click) == "function" and not option.__ttiClickWrapped then
		local originalClick = option.click
		local wrapped = function(...)
			addPopupContext(1)
			local ok, err = pcall(originalClick, ...)
			addPopupContext(-1)
			if not ok then
				error(err)
			end
		end
		option.click = wrapped
		option.__ttiClickWrapped = true
	end
end

local function localizeHeader(frame)
	if not frame.header or type(frame.header.GetText) ~= "function" then
		return
	end

	local text = frame.header:GetText()
	if type(text) == "string" then
		text = text:gsub("TipTac Forever Options", ns.Translate("TipTac Forever Options"))
		text = text:gsub("TipTac Options", ns.Translate("TipTac Options"))
		frame.header:SetText(text)
	end
end

local function localizeSearchBox(frame)
	local searchBox = frame.searchBox
	if not searchBox then
		return
	end

	if searchBox.Instructions then
		searchBox.Instructions:SetText(ns.Translate("Search all Categories"))
	end

	searchBox:SetScript("OnEnter", function(self)
		if not GameTooltip then
			return
		end
		GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
		GameTooltip:AddLine(ns.Translate("Search all Categories"), 1, 1, 1)
		GameTooltip:AddLine(ns.Translate("Label and tooltip of options will be searched"), nil, nil, nil, 1)
		GameTooltip:Show()
	end)
	searchBox:SetScript("OnLeave", function()
		if GameTooltip then
			GameTooltip:Hide()
		end
	end)
end

local function localizeButtons(frame)
	for _, buttonName in ipairs({ "btnAnchor", "btnReset", "btnMisc", "btnClose" }) do
		local button = frame[buttonName]
		if button and type(button.GetText) == "function" and type(button.SetText) == "function" then
			local text = button:GetText()
			if type(text) == "string" then
				button:SetText(ns.Translate(text))
			end
		end
	end
end

local function overrideTooltip(button, title, tip)
	if not button or type(button.SetScript) ~= "function" then
		return
	end

	-- Replace the upstream English OnEnter instead of appending to it,
	-- otherwise the English lines stay visible above the translated ones.
	button:SetScript("OnEnter", function(self)
		if not GameTooltip then
			return
		end
		GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
		GameTooltip:ClearLines()
		GameTooltip:AddLine(ns.Translate(title), 1, 1, 1)
		GameTooltip:AddLine(ns.Translate(tip), nil, nil, nil, 1)
		GameTooltip:Show()
	end)
end

local function localizeTooltips(frame)
	overrideTooltip(frame.btnAnchor, "Anchor", "Click to toggle visibility of TipTac's anchor to set the position for default anchored tooltips.")
	overrideTooltip(frame.btnReset, "Defaults", "Reset options of current page to default settings.")
	overrideTooltip(frame.btnMisc, "Misc", "Report bugs or request features.")
end

local function hookMiscMenu(frame)
	local button = frame.btnMisc
	local menu = button and button.dropDownMenu
	if not menu or type(menu.initialize) ~= "function" or menu.__ttiWrapped then
		return
	end

	local originalInitialize = menu.initialize
	local originalAddButton = UIDropDownMenu_AddButton
	if type(originalAddButton) ~= "function" then
		return
	end

	local wrappedInitialize = function(self, level, menuList)
		local function translateInfo(info, infoLevel, ...)
			if type(info) == "table" then
				if type(info.text) == "string" then
					info.text = ns.Translate(info.text)
				end

				if type(info.func) == "function" and not wrappedFunctions[info.func] then
					local originalFunc = info.func
					local wrappedFunc = function(...)
						addPopupContext(1)
						local ok, err = pcall(originalFunc, ...)
						addPopupContext(-1)
						if not ok then
							error(err)
						end
					end
					wrappedFunctions[originalFunc] = true
					info.func = wrappedFunc
				end
			end

			return originalAddButton(info, infoLevel, ...)
		end

		UIDropDownMenu_AddButton = translateInfo
		local ok, err = pcall(originalInitialize, self, level, menuList)
		UIDropDownMenu_AddButton = originalAddButton
		if not ok then
			error(err)
		end
	end

	menu.initialize = wrappedInitialize
	menu.__ttiWrapped = true
end

local function hookFactory(frame)
	local factory = frame.factory
	if not factory or type(factory.BuildOptionsPage) ~= "function" or factory.__ttiBuildWrapped then
		return
	end

	local originalBuildOptionsPage = factory.BuildOptionsPage
	factory.BuildOptionsPage = function(self, options, ...)
		if type(options) == "table" then
			for _, option in ipairs(options) do
				if type(option) == "table" then
					if type(option.label) == "string" then
						option.label = ns.Translate(option.label)
					end
					if type(option.tip) == "string" then
						option.tip = ns.Translate(option.tip)
					end
				end
			end
		end

		return originalBuildOptionsPage(self, options, ...)
	end
	factory.__ttiBuildWrapped = true
end

local function hookPopup()
	local lib = LibStub and LibStub:GetLibrary("LibFroznFunctions-1.0", true)
	if not lib or type(lib.ShowPopupWithTextAndEditBox) ~= "function" then
		return
	end
	if lib.__ttiPopupWrapped then
		return
	end

	local originalShowPopup = lib.ShowPopupWithTextAndEditBox
	local wrapped = function(self, data)
		if ns.popupContext > 0 and type(data) == "table" then
			if type(data.prompt) == "string" then
				data.prompt = ns.Translate(data.prompt)
			end
			if type(data.acceptButtonText) == "string" then
				data.acceptButtonText = ns.Translate(data.acceptButtonText)
			end
			if type(data.cancelButtonText) == "string" then
				data.cancelButtonText = ns.Translate(data.cancelButtonText)
			end
		end
		return originalShowPopup(self, data)
	end
	lib.ShowPopupWithTextAndEditBox = wrapped
	lib.__ttiPopupWrapped = true
end

local function localizeDropDownGlobals()
	if AzDropDown and type(AzDropDown.selectValueText) == "string" then
		AzDropDown.selectValueText = ns.Translate(AzDropDown.selectValueText)
	end
end

local function refreshChrome(frame)
	localizeHeader(frame)
	localizeSearchBox(frame)
	localizeButtons(frame)
	localizeTooltips(frame)
end

local function hookFrameRefresh(frame)
	if type(frame.HookScript) ~= "function" or frame.__ttiShowHooked then
		return
	end
	frame.__ttiShowHooked = true
	frame:HookScript("OnShow", function(self)
		refreshChrome(self)
	end)
end

local function apply(frame)
	if applied or type(frame) ~= "table" then
		return
	end

	local options = frame.options
	if type(options) ~= "table" then
		return
	end

	applied = true

	-- Never let one unexpected option abort the whole overlay: categories,
	-- page labels, window chrome and buttons must still be localized.
	local function safeApplyToOption(option)
		local ok, err = pcall(applyToOption, option)
		if not ok then
			ns.errors[#ns.errors + 1] = tostring(err)
		end
	end

	for _, category in ipairs(options) do
		if type(category) == "table" then
			if type(category.category) == "string" then
				category.category = ns.Translate(category.category)
			end
			if type(category.enabled) == "table" then
				safeApplyToOption(category.enabled)
			end
			if type(category.options) == "table" then
				for _, option in ipairs(category.options) do
					safeApplyToOption(option)
				end
			end
		end
	end

	localizeDropDownGlobals()
	refreshChrome(frame)
	hookFrameRefresh(frame)
	hookFactory(frame)
	hookMiscMenu(frame)
	hookPopup()

	if frame:IsShown() then
		if type(frame.BuildCategoryList) == "function" then
			frame:BuildCategoryList()
		end
		if type(frame.BuildCategoryPage) == "function" then
			frame:BuildCategoryPage()
		end
	end
end

local eventFrame = CreateFrame("Frame")
eventFrame:RegisterEvent("ADDON_LOADED")
eventFrame:RegisterEvent("PLAYER_LOGIN")
eventFrame:SetScript("OnEvent", function(self, event, addonName)
	if event == "ADDON_LOADED" and addonName == OPTIONS_ADDON then
		local frame = _G[OPTIONS_ADDON]
		if frame then
			local ok, err = pcall(apply, frame)
			if not ok then
				print("|cffff5555TipTacOptions_i18n|r: " .. tostring(err))
			end
		end
	elseif event == "PLAYER_LOGIN" then
		self:UnregisterEvent("PLAYER_LOGIN")
		local frame = _G[OPTIONS_ADDON]
		if frame then
			local ok, err = pcall(apply, frame)
			if not ok then
				print("|cffff5555TipTacOptions_i18n|r: " .. tostring(err))
			end
		end
	end
end)

-- If this addon is loaded manually after TipTacOptions already exists.
if _G[OPTIONS_ADDON] then
	local ok, err = pcall(apply, _G[OPTIONS_ADDON])
	if not ok then
		print("|cffff5555TipTacOptions_i18n|r: " .. tostring(err))
	end
end

local function printStatus()
	local frame = _G[OPTIONS_ADDON]
	print("|cff33ff99TipTacOptions_i18n|r 状态")
	print("  TipTacOptions: " .. (frame and "已加载" or "未加载"))
	print("  options: " .. (frame and type(frame.options) == "table" and tostring(#frame.options) or "无"))
	if frame then
		local parts = {}
		for _, name in ipairs({ "btnAnchor", "btnReset", "btnMisc", "btnClose" }) do
			local button = frame[name]
			if button and type(button.GetText) == "function" then
				parts[#parts + 1] = name .. "=" .. tostring(button:GetText())
			end
		end
		print("  按钮: " .. table.concat(parts, ", "))
	end
	if #ns.errors > 0 then
		print("  错误: " .. tostring(#ns.errors))
		for index = 1, math.min(#ns.errors, 5) do
			print("    " .. ns.errors[index])
		end
	end
end

SLASH_TIPTACOPTIONS_I18N1 = "/ttzh"
SlashCmdList["TIPTACOPTIONS_I18N"] = function(msg)
	msg = (msg or ""):lower():match("^%s*(.-)%s*$")
	if msg == "missing" then
		local list = {}
		for text in pairs(ns.missing) do
			list[#list + 1] = text
		end
		table.sort(list)

		print(("|cff33ff99TipTacOptions_i18n|r 未翻译字符串：%d"):format(#list))
		for index = 1, math.min(#list, 80) do
			print("  " .. list[index])
		end
	elseif msg == "status" then
		printStatus()
	else
		print("|cff33ff99TipTacOptions_i18n|r 命令：/ttzh missing、/ttzh status")
	end
end
