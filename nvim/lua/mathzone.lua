-- Общие условия и хелперы для LuaSnip-сниппетов.
-- Использование в файле сниппетов:
--   local mz = require("mathzone")
--   s({ trig = "...", condition = mz.in_mathzone }, ...)

local ls = require("luasnip")
local sn = ls.snippet_node
local i = ls.insert_node

local M = {}

-- Курсор внутри формулы (требует VimTeX)
function M.in_mathzone()
	return vim.fn["vimtex#syntax#in_mathzone"]() == 1
end

-- Курсор внутри комментария (требует VimTeX)
function M.in_comment()
	return vim.fn["vimtex#syntax#in_comment"]() == 1
end

-- Триггер не является частью \команды:
--   буквенный триггер: arr не раскроется в \arr, \leftarr, \rightarr
--   символьный триггер: => не раскроется в \=>, но раскроется в \alpha=>
function M.no_backslash(line_to_cursor, matched_trigger)
	local before = line_to_cursor:sub(1, -#matched_trigger - 1)
	if matched_trigger:match("^%a") then
		return not before:match("\\%a*$")
	end
	return before:sub(-1) ~= "\\"
end

-- Формула и нет обратного слэша перед триггером
function M.math_no_backslash(line_to_cursor, matched_trigger)
	return M.in_mathzone() and M.no_backslash(line_to_cursor, matched_trigger)
end

-- Текст и нет обратного слэша перед триггером
function M.text_no_backslash(line_to_cursor, matched_trigger)
	return not M.in_mathzone() and M.no_backslash(line_to_cursor, matched_trigger)
end

-- Для dynamic_node: подставляет вырезанный (cut_selection_keys) текст как редактируемое поле
function M.get_visual(_, parent)
	if #parent.snippet.env.LS_SELECT_RAW > 0 then
		return sn(nil, i(1, parent.snippet.env.LS_SELECT_RAW))
	else
		return sn(nil, i(1))
	end
end

return M
