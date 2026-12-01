local ADDON, ns = ...

ns.locales = ns.locales or {}
local L = ns.locales.zhCN or {}
ns.locales.zhCN = L

--------------------------------------------------------------------------------------------------------
-- Categories
--------------------------------------------------------------------------------------------------------
L["Anchors"] = "锚点"
L["Auras"] = "光环"
L["Backdrop"] = "背景"
L["Bars"] = "状态条"
L["BG Color"] = "背景颜色"
L["Classify"] = "分类"
L["Colors"] = "颜色"
L["Fading"] = "淡出"
L["Font"] = "字体"
L["General"] = "常规"
L["Hiding"] = "隐藏"
L["Hyperlink"] = "超链接"
L["Icons"] = "图标"
L["ItemRef"] = "ItemRef"
L["Layouts"] = "布局"
L["Reactions"] = "反应"
L["Talents/AIL"] = "天赋/AIL"

--------------------------------------------------------------------------------------------------------
-- Window chrome, buttons, search, popups
--------------------------------------------------------------------------------------------------------
L["TipTac Forever Options"] = "TipTac Forever 设置"
L["TipTac Options"] = "TipTac 设置"
L["Search all Categories"] = "搜索所有分类"
L["Label and tooltip of options will be searched"] = "将搜索选项的标签和提示"
L["Anchor"] = "锚点"
L["Click to toggle visibility of TipTac's anchor to set the position for default anchored tooltips."] = "点击显示或隐藏 TipTac 的锚点，用于设置默认锚定提示的位置。"
L["Defaults"] = "默认"
L["Reset options of current page to default settings."] = "将当前页面的选项重置为默认设置。"
L["Misc"] = "其他"
L["Report bugs or request features."] = "报告问题或请求新功能。"
L["Close"] = "关闭"
L["Report bug"] = "报告问题"
L["Request feature"] = "请求功能"
L["Cancel"] = "取消"
L["on GitHub (preferred)"] = "在 GitHub 上（推荐）"
L["on CurseForge"] = "在 CurseForge 上"
L["Open this link in your web browser:"] = "在浏览器中打开此链接："
L["Copy this export string with current config:"] = "复制包含当前配置的导出字符串："
L["Paste export string with new config:"] = "粘贴包含新配置的导出字符串："
L["Import"] = "导入"
L["No options found."] = "未找到选项。"
L["No items"] = "无项目"

-- DropDown default text
L["Select Value..."] = "选择数值..."
L["|cff00ff00Select Value..."] = "|cff00ff00选择数值..."

-- Layout / profile status texts
L["Layout Loaded"] = "布局已加载"
L["|cff80ff80Layout Loaded"] = "|cff80ff80布局已加载"
L["Layout Deleted!"] = "布局已删除！"
L["|cffff8080Layout Deleted!"] = "|cffff8080布局已删除！"
L["Pick Layout..."] = "选择布局..."
L["|cff00ff00Pick Layout..."] = "|cff00ff00选择布局..."
L["Delete Layout..."] = "删除布局..."
L["|cffff0000Delete Layout..."] = "|cffff0000删除布局..."
L["Profile Set"] = "配置方案已设置"
L["|cff80ff80Profile Set"] = "|cff80ff80配置方案已设置"
L["Profile Copied"] = "配置方案已复制"
L["|cff80ff80Profile Copied"] = "|cff80ff80配置方案已复制"
L["Pick Profile..."] = "选择配置方案..."
L["|cff00ff00Pick Profile..."] = "|cff00ff00选择配置方案..."
L["Delete Profile..."] = "删除配置方案..."
L["|cffff0000Delete Profile..."] = "|cffff0000删除配置方案..."
L["Profile Deleted"] = "配置方案已删除"
L["|cffff8080Profile Deleted"] = "|cffff8080配置方案已删除"

-- Layout preset names (brand names intentionally stay English)
L["TipTac New Style"] = "TipTac 新样式"
L["TipTac Old Style"] = "TipTac 旧样式"
L["Solid Border"] = "实心边框"

-- Dynamic "Prio #" header suffixes
L["Anchor Overrides During Challenge Mode"] = "挑战模式下锚点覆盖"
L["Anchor Overrides During An Instance"] = "副本中锚点覆盖"
L["Anchor Overrides During Skyriding"] = "驭空飞行期间锚点覆盖"
L["Anchor Overrides For In Combat"] = "战斗中的锚点覆盖"
L["Hide Tips During Challenge Mode"] = "挑战模式下隐藏提示"
L["Hide Tips During An Instance"] = "副本中隐藏提示"
L["Hide Tips During Skyriding"] = "驭空飞行期间隐藏提示"
L["Hide Tips In Combat"] = "战斗中隐藏提示"
L["Hide Tips Out Of Combat"] = "非战斗时隐藏提示"

--------------------------------------------------------------------------------------------------------
-- Dropdown list keys (inline and shared DROPDOWN_* tables)
--------------------------------------------------------------------------------------------------------
L["|cffffa0a0None"] = "|cffffa0a0无"
L["None"] = "无"
L["Outline"] = "描边"
L["Thick Outline"] = "粗描边"
L["Normal Anchor"] = "普通锚点"
L["Mouse Anchor"] = "鼠标锚点"
L["Parent Anchor"] = "父级锚点"
L["Top"] = "顶部"
L["Top Left"] = "左上"
L["Top Right"] = "右上"
L["Bottom"] = "底部"
L["Bottom Left"] = "左下"
L["Bottom Right"] = "右下"
L["Left"] = "左侧"
L["Right"] = "右侧"
L["Center"] = "居中"
L["Middle"] = "中间"
L["Up"] = "向上"
L["Down"] = "向下"
L["Percentage"] = "百分比"
L["Current Only"] = "仅当前值"
L["Values"] = "数值"
L["Values & Percent"] = "数值和百分比"
L["Deficit"] = "差额"
L["Dungeon Score only"] = "仅地下城评分"
L["Dungeon Score + Highest successfull run"] = "地下城评分 + 最高成功通关"
L["Highest successfull run only"] = "仅最高成功通关"
L["|cffffa0a0Do not show"] = "|cffffa0a0不显示"
L["|cffffa0a0Do not show realm"] = "|cffffa0a0不显示服务器"
L["|cffffa0a0Do not show target"] = "|cffffa0a0不显示目标"
L["|cffffa0a0Do nothing"] = "|cffffa0a0不处理"
L["After name"] = "名称之后"
L["Always"] = "始终"
L["Always hide Compare Header"] = "始终隐藏对比标题"
L["Below name/realm"] = "名称/服务器下方"
L["Copy from original tip"] = "复制原提示"
L["Elemental"] = "元素"
L["Elemental (31/30)"] = "元素 (31/30)"
L["Elemental (57/14/0)"] = "元素 (57/14/0)"
L["Hide if icon is shown"] = "图标显示时隐藏"
L["Last line"] = "最后一行"
L["Level only"] = "仅等级"
L["Name + title"] = "名称 + 头衔"
L["Name only"] = "仅名称"
L["Only if icon is not shown"] = "仅当图标未显示时"
L["Repeat to fit tip"] = "重复以填满提示"
L["Show (*) instead"] = "改为显示 (*)"
L["Show map only"] = "仅显示地图"
L["Show map/zone"] = "显示地图/区域"
L["Show map/zone/subzone"] = "显示地图/区域/子区域"
L["Show realm"] = "显示服务器"
L["Show realm in new line"] = "在新行显示服务器"
L["Show zone only"] = "仅显示区域"
L["Show zone/subzone"] = "显示区域/子区域"
L["Stretch to fit tip"] = "拉伸以填满提示"
L["Title + level"] = "头衔 + 等级"
L["Title only"] = "仅头衔"

--------------------------------------------------------------------------------------------------------
-- Notes appended to option tooltips
--------------------------------------------------------------------------------------------------------
L["NOTE: Not available in combat."] = "注意：战斗中不可用。"
L["NOTE: Not available in combat. In this case auras are not filtered"] = "注意：战斗中不可用。此时不会过滤光环。"
L["NOTE: Inspecting other players' talents isn't available in Classic Era. Only own talents (available at level 10) will be shown."] = "注意：经典旧世无法查看其他玩家的天赋。只会显示自己的天赋（10 级可用）。"
L["NOTE: Fallback to the default health bar, if the unit is a secret value."] = "注意：如果单位是隐藏值，则回退到默认生命条。"
L["NOTE: Fallback to the default health bar, if the unit is a secret value and showing a health bar is enabled."] = "注意：如果单位是隐藏值且启用了生命条显示，则回退到默认生命条。"

--------------------------------------------------------------------------------------------------------
-- Full strings built with .. PARENT_MOD_NAME .. at load time
--------------------------------------------------------------------------------------------------------
L["Enable TipTac Unit Tip Appearance"] = "启用 TipTac 单位提示外观"
L["Keep TipTac's Position (e.g. EllesmereUI)"] = "保持 TipTac 的位置（例如 EllesmereUI）"
L["Let TipTac Position Comparison Tooltips"] = "让 TipTac 定位对比提示"
L["Will show a minimap icon for TipTac"] = "为 TipTac 显示小地图图标"
L["Will change the appearance of how unit tips look. Many options in TipTac only work with this setting enabled.\nNOTE: Using this options with a non English client may cause issues!"] = "改变单位提示的外观。TipTac 中的许多选项只有在启用此项后才会生效。\n注意：在非英文客户端使用这些选项可能会出现问题！"
L["When off (default), TipTac leaves the game's own item comparison setting alone.\nWhen on, TipTac applies the option below on login and whenever it is changed here, so changing the game's own setting will be reverted on the next login or reload."] = "关闭时（默认），TipTac 不会改动游戏自带的物品对比设置。\n开启后，TipTac 会在登录时以及每次在此处修改时应用下面的选项，因此在下次登录或重载界面时会还原游戏自带的设置。"
L["Only used if the option above is on. When off, TipTac keeps the game setting \"alwaysCompareItems\" at 0, so item comparison tooltips are only shown while holding Shift. This avoids FPS drops when hovering equippable items, because the game continuously rebuilds the comparison tooltips while they are shown.\nWhen on, comparison tooltips are always shown when hovering equippable items.\n"] = "仅在上一项开启时生效。关闭时，TipTac 会将游戏设置 \"alwaysCompareItems\" 保持为 0，因此只有在按住 Shift 时才会显示物品对比提示。这可以避免悬停可装备物品时帧数下降，因为游戏会在对比提示显示期间不断重建它们。\n开启后，悬停可装备物品时会始终显示对比提示。\n"
L["Tooltips shown by these addons keep the position the addon or the game gives them, instead of being moved by TipTac."] = "这些插件显示的提示会保持插件或游戏给予的位置，而不会被 TipTac 移动。"
L["If another addon (for example EllesmereUI with its tooltip growth direction or movable tooltip position) moves the tooltip after TipTac has positioned it, TipTac moves it back to the position set here. Only applies to Normal and Parent anchors. Leave this off if you want the other addon to decide the position."] = "如果其他插件（例如使用提示增长方向或可移动提示位置的 EllesmereUI）在 TipTac 定位后移动了提示，TipTac 会将其移回此处设置的位置。仅适用于普通锚点和父级锚点。如果你希望由其他插件决定位置，请关闭此项。"
L["When you compare an item with your equipped item, TipTac moves the comparison tooltips next to the item tooltip after it has positioned it, so they don't overlap.\nUncheck this if the comparison tooltips jump around (for example with other tooltip addons that add lines like auction prices), so the game positions them instead."] = "当你将物品与已装备物品进行对比时，TipTac 会在物品提示定位后，将对比提示移动到物品提示旁边，避免它们重叠。\n如果对比提示会跳动（例如与其他会添加拍卖价格等行的提示插件一起使用时），请取消勾选此项，改由游戏来定位它们。"
L["For TipTac to change the GameTooltip font templates, and thus all tooltips in the User Interface, you have to enable this option.\nNOTE: If you have an addon such as ClearFont, it might conflict with this option."] = "要让 TipTac 修改 GameTooltip 字体模板（从而影响界面中的所有提示），必须启用此选项。\n注意：如果你使用了 ClearFont 之类的插件，可能会与此选项冲突。"
L["TipTac's own implementation to simply calculate the GearScore is used here. This is the sum of all item levels weighted by performance per item level above/below base level of first tier set of current expansion, inventory type and item quality. Inventory slots for shirt, tabard and ranged are excluded."] = "此处使用 TipTac 自己的简化 GearScore 计算方式。它会对所有物品等级求和，并根据当前资料片第一阶套装基础等级上下的每点物品等级、物品栏类型和物品品质进行加权。衬衫、战袍和远程武器栏位不计入。"
L["The de-facto standard algorithm from addon TacoTip"] = "来自插件 TacoTip 的事实标准算法"

--------------------------------------------------------------------------------------------------------
-- Class color labels generated from classFile .. " Color"
--------------------------------------------------------------------------------------------------------
ns.classColors = {
	Warrior = "战士",
	Paladin = "圣骑士",
	Hunter = "猎人",
	Rogue = "盗贼",
	Priest = "牧师",
	Deathknight = "死亡骑士",
	Shaman = "萨满祭司",
	Mage = "法师",
	Warlock = "术士",
	Monk = "武僧",
	Druid = "德鲁伊",
	Demonhunter = "恶魔猎手",
	Evoker = "唤魔师",
}
