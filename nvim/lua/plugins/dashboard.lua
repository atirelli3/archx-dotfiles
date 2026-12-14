-- Start screen: a mochi.nvim view: the TIIR3 art, a nav bar and live tiles (projects, files, PRs, Docker / K8s); replaces the Snacks dashboard.

local figlet = table.concat({
  "", "",
  "  __________________ _____",
  " /_  __/  _/  _/ __ \\__  /",
  "  / /  / / / // /_/ //_ <⠀",
  " / / _/ /_/ // _, _/__/ /⠀",
  "/_/ /___/___/_/ |_/____/⠀⠀",
}, "\n")
local big = [[
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⢤⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣸⠸⡆⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡏⠀⣿⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣷⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣷⡀⠘⣇⣀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⠘⡄⠀⠀⠀⠀⠀⠀⣀⣴⣶⣿⣿⣿⣿⡆⠀⠙⢿⣿⣿⣿⣶⣦⣄⣀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⠀⢳⡀⠀⠀⣠⣴⣿⣿⣿⣿⣿⣿⣿⡟⠇⠀⢠⣦⠹⢿⣿⣿⣿⣿⣿⣿⣦⣀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠐⢸⣇⠀⠙⢀⣾⡿⠿⣛⣛⣭⣭⣥⣤⣤⡍⢄⠀⢼⠅⣾⣦⣿⣿⣿⣿⣿⣿⣿⣿⣷⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢻⠄⠰⢛⣥⣶⣿⣿⣿⣿⣿⣿⣿⣿⣿⣎⣋⠴⣶⣦⣍⡻⣿⣿⣿⣿⣿⣿⣿⣿⣯⡢⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣰⣿⣿⣿⣿⣿⣿⣿⢻⣿⡿⣿⣿⡏⢻⡆⣌⢻⣯⡁⢻⣿⣿⣿⣿⣿⣿⣿⣿⣿⣇⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⣷⣾⣿⣿⣿⣿⣿⣿⣿⡇⢸⣿⡇⣿⣿⡇⢸⡇⢿⣆⠻⡇⣼⣿⣿⣿⣿⣿⣧⢿⣿⣿⣿⡆⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣰⣿⣿⣿⣿⣸⣿⢸⣿⣿⣿⡇⡆⣿⡇⢻⣿⡇⠀⡇⣈⠻⣧⡙⢿⣿⣿⢹⣿⣿⣿⠸⣿⣿⣿⣷⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢰⣿⣿⣿⢿⡇⣿⣿⢸⣿⣿⣿⡇⡇⢿⡇⢸⣿⣷⠀⠇⣿⣶⡙⣷⣾⣿⣿⢸⣿⡟⢿⡄⣿⣿⣿⣿⡄⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⣿⢻⣿⣿⢸⡇⣿⣿⠘⡟⣿⣿⡇⡇⢸⡇⠀⣋⣥⢀⡆⣿⣿⣦⡈⢿⣿⣿⣼⣿⠧⠠⠡⢻⣿⣿⣿⡇⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣼⡇⣿⣿⣿⣿⡇⢿⣿⠃⡇⣿⣿⣷⠀⣅⣆⠘⠉⠁⠀⢁⣈⢛⠛⠃⢸⣿⣿⣿⣿⡆⢃⠀⢸⣿⣿⣿⡆⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣿⠁⣿⢸⣿⢿⡇⢸⣛⠀⠹⠘⡇⣿⣸⣼⢏⣠⣆⠸⠅⠀⢙⣀⣾⡇⢸⣿⣿⢹⣿⠃⠀⠀⠈⢸⣿⣿⡇⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣿⠀⣿⠸⣿⠈⣧⢀⠙⠁⠀⠆⣿⣼⣿⣿⣿⣿⣶⣶⣶⣾⣿⣿⣿⡇⢸⢹⡇⣿⣿⠀⢶⣭⠃⢸⣿⢻⣷⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠹⡄⢉⠀⢿⡔⠹⠀⣶⣦⠇⠂⣸⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡇⠈⣼⣿⣿⡟⣰⣦⣻⡷⢸⣿⣾⡏⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⡖⠂⠀⠸⡌⣧⣷⠁⢹⣧⣖⠻⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡇⢠⣿⣿⣿⡇⢿⡝⣿⠇⣌⣿⡟⣿⡆⠐⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢰⠏⠀⡐⣰⣷⢠⢹⣿⡇⢸⣿⣿⣷⣌⢻⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡇⣼⣿⣿⣿⢁⣨⠄⠋⠀⣿⣿⡇⠿⢿⡀⠂⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣰⠇⢀⡜⣱⣿⡿⠈⢸⣿⣇⠀⣿⣿⣿⣿⣿⠿⠿⠿⠿⣿⣿⣿⣿⣿⣿⡿⢠⣿⢏⣿⡏⣘⠋⠀⠄⣇⢳⣿⣿⠀⠂⢻⡀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣰⠏⣠⡿⢃⣾⣿⠇⠼⢸⣿⣿⢰⠘⢿⣿⣿⣿⣦⣿⣿⣷⣾⣿⣿⣿⣿⣿⠃⢸⣿⢸⣿⣿⣿⠀⠀⠀⢸⢸⣿⣿⡄⡀⠀⢿⡀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣴⣷⣾⠟⢁⣿⣿⡟⡘⣼⢸⣿⣿⢸⠈⠀⡙⢿⣿⣿⣧⣤⣿⣿⣿⣿⣿⣿⠇⡆⣸⡇⣿⣿⣿⣿⠀⣦⢠⠈⠘⣿⣿⡇⠻⠀⠀⢻⡀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣸⣿⡿⠃⢠⣾⣿⡟⠀⣸⣿⢸⣿⣿⢸⠀⢸⣿⡦⡙⢿⣿⣿⣿⣿⣿⣿⠿⢋⣠⡆⡿⢸⣿⣿⣿⣿⠀⠛⠈⣿⡆⣿⣿⣿⡸⣦⠀⠀⢻⡄⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣠⣾⣟⠟⠀⠀⢀⣾⣿⡟⠀⣴⣿⠁⣿⣿⣿⢸⢀⣿⣿⢡⣿⣦⠙⠿⠟⠛⠉⣤⣴⢁⣿⢠⢇⣿⡟⢸⣭⣴⣶⢀⢣⣿⡇⢿⣿⣿⡇⢿⡆⠰⠀⢻⣄
⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣶⣿⣿⡇⠀⢠⣿⣿⣿⢃⣼⣿⡏⣎⣿⣿⣿⢸⢁⣿⠏⣼⣿⣿⡀⢸⣿⡇⠀⢿⡏⡾⠟⡈⣼⣿⢱⣿⣿⣿⣿⠈⢸⣿⢷⢸⣿⣿⣿⠸⣷⡀⠂⠀⢿
⠀⠀⠀⠀⠀⠀⠀⢀⣴⣿⡿⠋⣽⠄⣰⣿⣿⡟⠑⠿⣿⡿⠀⣾⡟⢹⣿⢸⢸⡟⢠⣿⣿⣿⠀⢸⣿⠁⠀⠈⢁⣶⣇⣠⣿⡏⣾⣿⣿⣿⣿⡄⠘⣿⠘⠀⢿⣿⣿⡆⣿⣷⡈⠀⠈
⠀⠀⠀⠀⠀⠀⣠⣾⣿⠟⠀⠀⡟⣸⣿⡿⢫⣾⣿⣷⡿⠁⣽⠟⡡⣸⣿⢸⡞⠀⣈⣿⣿⡇⣸⢸⡿⠀⢸⠀⢸⡿⢸⣿⡿⢸⣿⣿⡿⠟⠛⣃⠀⣿⡇⡆⠸⣿⣿⣿⠘⣿⡧⠐⠀
⠀⠀⠀⠀⢀⣴⣿⡿⠃⠀⠀⣰⣿⣿⡿⢡⣄⠻⠿⠟⢡⣴⠏⣼⡇⣿⡇⠀⣰⢃⣿⡿⣿⠁⡇⣾⡇⠀⠞⣠⣾⢃⣿⣿⢃⣿⢟⣵⡖⢋⣉⡉⡉⣹⡷⢀⠀⣿⣿⣿⣇⠻⣷⣄⠀
⠀⠀⠀⢀⣾⣿⠟⠀⠀⢀⣾⣿⠿⠍⣠⣍⢻⠶⢋⣴⠿⢡⣾⣿⠁⣿⡇⢸⡏⣸⣿⢃⡟⣸⢀⡿⢃⢰⣿⣿⢸⣿⣿⠋⢈⣁⣸⣿⣿⣷⣶⡾⢟⡘⢿⣶⣶⣶⣶⣮⣭⣤⡹⣿⣆
⠀⠀⢠⣿⣿⠏⣠⣽⣰⣿⡋⣤⣶⡌⣿⡟⢠⣾⡇⠁⣠⣿⡿⠁⡀⣿⡇⣿⢡⣿⠏⡾⢀⣹⡸⢁⣠⣿⣿⡏⢈⣿⡟⠀⣛⡻⠁⠙⠌⠛⢯⣴⣿⠟⣈⠻⢦⡶⢶⣶⠖⣢⣍⠸⣿
⠀⢠⣿⣿⠏⠀⢿⣿⡇⣿⣇⢸⣿⡇⣿⢻⣿⢏⠀⣰⣿⠟⡰⢃⡄⣿⢡⡏⣾⢏⣼⡣⠟⣫⣴⣿⡿⠟⣉⠄⣼⣿⢡⣼⠟⠀⠀⢀⣤⢀⣴⠟⣥⣾⣿⣿⣶⣤⣤⣶⣾⣿⣿⣿⡄
⢀⣾⣿⠟⣠⣾⡾⢿⡇⠹⣿⢸⡟⣠⣦⣾⢃⢮⣾⡿⢋⠔⣠⣾⡧⣿⢸⠟⢃⡾⠋⢀⠾⣿⣿⢿⣰⡿⢏⣤⣿⠃⠜⡁⠀⠀⢠⠞⣁⡾⢁⣼⣿⣿⣿⣿⣿⠿⠿⣿⣿⣿⡿⣿⣿]]
local small = [[
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡐⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⠀⠀⠀⠀⠀⣀⡇⢃⣀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢈⢂⢀⣤⣶⣿⠿⡇⢀⢽⢿⣿⣶⣄⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠘⠀⣪⣿⣾⣿⣿⡧⡪⢭⢻⣿⣿⣿⣷⡀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣴⣾⣿⢿⣿⣹⣿⣧⠃⢯⢧⣿⣿⣿⢿⣿⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⣸⣿⣿⣿⢺⣿⠁⡏⢿⠀⣷⠳⣿⣿⡟⢸⣿⡇⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠇⢿⣿⠿⠀⣿⣤⣇⣩⠀⢍⡅⣿⣿⠖⠘⣿⡇⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠤⢸⣸⢨⡀⢺⣿⣿⣷⣿⣿⡇⣹⣿⣐⣇⣿⡗⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⡔⢁⣍⢷⡸⣾⣽⣿⣿⣿⣿⣿⣇⣿⡟⡃⠃⣿⠿⡄⠀⠀
⠀⠀⠀⠀⠀⠀⠀⣜⡴⣼⠧⢸⡧⢻⣿⣍⣯⣽⣿⣿⢹⢻⣷⢀⢠⣿⡆⠐⡄⠀
⠀⠀⠀⠀⠀⠀⣼⠏⣼⡏⣼⣸⡿⢰⣯⡻⣿⣿⠿⢣⡘⡿⡿⠘⣰⢸⣷⣅⠐⡄
⠀⠀⠀⠀⣠⣾⠁⣼⣟⣼⢇⣿⡟⣸⣹⡿⢰⠆⠿⡞⢹⢳⣿⡇⢿⠾⣿⣼⡄⠸
⠀⠀⢠⣾⠋⢸⣾⠫⣾⢏⣜⣬⡇⡃⣿⡇⣸⢰⢠⢷⡏⡿⡟⠷⢸⡀⣿⣧⢷⠀
⠀⣠⡟⣁⡴⣛⢡⣝⡂⢪⡾⢹⢳⣹⣻⣸⠇⣴⠟⡿⠩⠼⠷⣖⣮⢶⣒⣻⢮⢧
⢠⡿⣠⣿⢻⢿⣘⡟⣡⠟⢢⣸⠸⡫⢓⣵⣟⡭⣸⠳⠋⢀⢦⢎⣾⣿⣶⢶⣿⣧]]
local function nlines(s) return #vim.split(s, "\n") end
local function crop_top(s, max)
  local lines = vim.split(s, "\n", { plain = true })
  if #lines <= max then return s end
  return table.concat(vim.list_slice(lines, #lines - max + 1), "\n")
end

-- Merges two multi-line blocks into one row per line, gap spaces apart; the shorter block is
-- vertically centered against the taller one.
local function side_by_side(a, b, gap)
  local function lines_and_width(s)
    local ls = vim.split(s, "\n", { plain = true })
    local w = 0
    for _, l in ipairs(ls) do w = math.max(w, vim.fn.strdisplaywidth(l)) end
    return ls, w
  end
  local la, wa = lines_and_width(a)
  local lb, wb = lines_and_width(b)
  local h = math.max(#la, #lb)
  local offa, offb = math.floor((h - #la) / 2), math.floor((h - #lb) / 2)
  local sep = string.rep(" ", gap)
  local function pad(l, w) return l .. string.rep(" ", w - vim.fn.strdisplaywidth(l)) end
  local out = {}
  for i = 1, h do
    local ra = (i > offa and i <= offa + #la) and la[i - offa] or ""
    local rb = (i > offb and i <= offb + #lb) and lb[i - offb] or ""
    out[i] = pad(ra, wa) .. sep .. pad(rb, wb)
  end
  return table.concat(out, "\n")
end
local big_h, small_h = side_by_side(big, figlet, 2), side_by_side(small, figlet, 2)

local TILE_W, MAX_LINES, PROJECT_ROWS, PR_ROWS, TIMEOUT_MS = 36, 8, 4, 4, 5000
local TILE_ROWS, CHROME_ROWS, INNER = MAX_LINES + 3, 8, TILE_W - 4

-- The art and what fits under it: "tiles" (nav + tiles), "nav", or "art" alone, cropped.
local function pick(rows)
  local function fits(art, extra) return nlines(art) + extra <= rows end
  if fits(big_h, CHROME_ROWS + TILE_ROWS) then return big_h, "tiles" end
  if fits(small_h, CHROME_ROWS + TILE_ROWS) then return small_h, "tiles" end
  if fits(big_h, CHROME_ROWS + 2) then return big_h, "nav" end
  if fits(small_h, CHROME_ROWS + 2) then return small_h, "nav" end
  return crop_top(small_h, math.max(rows - 3, 1)), "art"
end

-- mochi, required on first use.
local m = setmetatable({}, { __index = function(_, k) return require("mochi")[k] end })

local function ic(n) return vim.fn.nr2char(n) end

local TILES = {
  { id = "projects", key = "p", title = "Recent projects", short = "Projects", icon = ic(0xf07c) },
  { id = "files", key = "r", title = "Recent files", short = "Recent", icon = ic(0xf15c) },
  { id = "prs", key = "v", title = "Pull requests", short = "PRs", icon = ic(0xea64) },
  { id = "docker", key = "d", title = "Docker / K8s", short = "Docker", icon = ic(0xf308) },
}
local TILE_KEYS = {}
for _, t in ipairs(TILES) do TILE_KEYS[t.key] = true end

local LOADING = { rows = {}, msg = "loading…" }

-- LazyVim's menu entries without the tile keys; "section" entries (session) resolve to their action or drop out.
local function menu_items()
  local items = {}
  for _, item in ipairs(LazyVim.opts("snacks.nvim").dashboard.preset.keys) do
    if item.section then
      local section = Snacks.dashboard.sections[item.section]
      item = section and section(item)
    end
    local ex = type(item and item.action) == "string" and item.action:sub(1, 1) == ":"
    if item and item.key and not TILE_KEYS[item.key] and item.enabled ~= false and (ex or type(item.action) == "function") then
      items[#items + 1] = item
    end
  end
  return items
end

-- Runs a menu entry: a function, or an ex command written ":cmd".
local function run(item)
  if type(item.action) == "function" then return item.action() end
  vim.cmd(item.action:sub(2))
end

-- ── text helpers ─────────────────────────────────────────────────────────

local function clean(s) return (tostring(s):gsub("%c", " ")) end

local function fit(s, w)
  if vim.fn.strdisplaywidth(s) <= w then return s end
  repeat s = vim.fn.strcharpart(s, 0, vim.fn.strchars(s) - 1) until s == "" or vim.fn.strdisplaywidth(s) < w
  return s .. "…"
end

local function ago(ts)
  if not ts then return "" end
  local d = os.time() - ts
  if d < 3600 then return math.max(math.floor(d / 60), 1) .. "m" end
  if d < 86400 then return math.floor(d / 3600) .. "h" end
  if d < 86400 * 30 then return math.floor(d / 86400) .. "d" end
  return math.floor(d / (86400 * 30)) .. "mo"
end

local function joined(segs)
  local out = {}
  for i, s in ipairs(segs) do
    if i > 1 then out[#out + 1] = { " " } end
    out[#out + 1] = s
  end
  return out
end

local function seg_width(segs)
  local w = 0
  for _, s in ipairs(segs) do w = w + vim.fn.strdisplaywidth(s[1]) end
  return w
end

-- ── data: every loader calls done({ rows, msg, err }) once ───────────────

-- The tile content for a loader that threw.
local function error_result(err)
  vim.notify("start screen: " .. tostring(err), vim.log.levels.ERROR)
  return { rows = {}, msg = "error: " .. fit(clean((tostring(err):gsub("^.-:%d+: ", ""))), INNER - 7), err = true }
end

-- Why a command failed: its first stderr line, or a fallback.
local function why(r, fallback)
  if r.code == 124 then return "timed out" end
  local line = clean((r.stderr or ""):match("[^\n]+") or "")
  return line ~= "" and fit(line, INNER) or fallback
end

-- Runs argv without a shell, calls done({ code, stdout, stderr }); code 127 = not installed.
-- A failed spawn or a throw inside done goes to onerr.
local function sh(argv, done, onerr)
  local function finish(r)
    if r.signal and r.signal ~= 0 and r.code == 0 then r.code = 128 + r.signal end
    local ok, err = pcall(done, r)
    if not ok then onerr(err) end
  end
  if vim.fn.executable(argv[1]) ~= 1 then return finish({ code = 127, stdout = "", stderr = "" }) end
  local ok, err = pcall(vim.system, argv, { text = true, timeout = TIMEOUT_MS }, vim.schedule_wrap(finish))
  if not ok then onerr(err) end
end

local function git_argv(root, ...)
  return { "git", "--no-optional-locks", "-c", "core.fsmonitor=false", "-c", "log.showSignature=false", "-C", root, ... }
end

local function parse_status(out)
  local branch, ahead, dirty = "?", 0, 0
  for line in out:gmatch("[^\n]+") do
    if line:sub(1, 1) ~= "#" then
      dirty = dirty + 1
    else
      branch = line:match("^# branch%.head (.+)") or branch
      ahead = tonumber(line:match("^# branch%.ab %+(%d+)")) or ahead
    end
  end
  return branch, ahead, dirty
end

local function project_row(root, status, ts)
  local branch, ahead, dirty = parse_status(status)
  local state = {}
  if dirty > 0 then state[#state + 1] = { "● " .. dirty, "MochiWarn" } end
  if ahead > 0 then state[#state + 1] = { "↑" .. ahead, "MochiOk" } end
  if #state == 0 then state[1] = { "✓", "MochiOk" } end
  return {
    key = root,
    open = function() Snacks.picker.files({ cwd = root }) end,
    l1 = { icon = ic(0xf07c), icon_hl = "MochiTitle", text = clean(vim.fs.basename(root)), hl = "MochiStrong", right = { { ago(ts), "MochiMuted" } } },
    l2 = { icon = ic(0xe0a0), icon_hl = "MochiAccent", text = clean(branch), hl = "MochiAccent", right = joined(state) },
  }
end

local function load_projects(done)
  local function fail(err) done(error_result(err)) end
  local roots, seen = {}, { [vim.uv.os_homedir()] = true }
  for _, f in ipairs(vim.v.oldfiles) do
    local root = vim.fs.root(f, ".git")
    if root and not seen[root] and vim.uv.fs_stat(root) then
      seen[root] = true
      roots[#roots + 1] = root
      if #roots == PROJECT_ROWS then break end
    end
  end
  if #roots == 0 then return done({ rows = {}, msg = "no git projects yet" }) end
  local rows, pending = {}, #roots
  local function settle(i, row)
    rows[i] = row
    pending = pending - 1
    if pending > 0 then return end
    local list = {}
    for k = 1, #roots do
      if rows[k] then list[#list + 1] = rows[k] end
    end
    done(#list > 0 and { rows = list } or { rows = {}, msg = "git unavailable", err = true })
  end
  for i, root in ipairs(roots) do
    sh(git_argv(root, "status", "--porcelain=v2", "--branch"), function(s)
      if s.code ~= 0 then return settle(i, false) end
      sh(git_argv(root, "log", "-1", "--format=%ct"), function(l)
        settle(i, project_row(root, s.stdout, tonumber(vim.trim(l.stdout))))
      end, fail)
    end, fail)
  end
end

local function file_icon(path)
  local ok, icons = pcall(require, "mini.icons")
  if not ok then return ic(0xf15b), nil end
  return icons.get("file", path)
end

local function load_files(done)
  local rows, seen = {}, {}
  for _, f in ipairs(vim.v.oldfiles) do
    local st = not seen[f] and not f:find("/.git/", 1, true) and not vim.startswith(f, vim.env.VIMRUNTIME) and vim.uv.fs_stat(f)
    if st and st.type == "file" then
      seen[f] = true
      local icon, hl = file_icon(f)
      local dir = fit(clean(vim.fs.basename(vim.fs.dirname(f))), 10)
      rows[#rows + 1] = {
        key = f,
        open = function() vim.cmd.edit({ args = { f }, magic = { file = false } }) end,
        l1 = { icon = icon, icon_hl = hl, text = clean(vim.fs.basename(f)), hl = "MochiText", right = joined({ { dir, "MochiMuted" }, { ago(st.mtime.sec), "MochiMuted" } }) },
      }
      if #rows == MAX_LINES then break end
    end
  end
  done(#rows > 0 and { rows = rows } or { rows = {}, msg = "no recent files" })
end

local PR_QUERY = ([[{ viewer { pullRequests(first: %d, states: OPEN, orderBy: {field: UPDATED_AT, direction: DESC}) {
  nodes { number title url repository { nameWithOwner } reviewDecision
    commits(last: 1) { nodes { commit { statusCheckRollup { state } } } } } } } }]]):format(PR_ROWS)
local CI = {
  SUCCESS = { "✓", "MochiOk" }, FAILURE = { "✗", "MochiErr" }, ERROR = { "✗", "MochiErr" },
  PENDING = { "●", "MochiWarn" }, EXPECTED = { "●", "MochiWarn" },
}
local REVIEW = {
  APPROVED = { "approved", "MochiOk" }, CHANGES_REQUESTED = { "changes", "MochiErr" }, REVIEW_REQUIRED = { "review", "MochiWarn" },
}

local function pr_row(n)
  local last = n.commits and n.commits.nodes and n.commits.nodes[1]
  local rollup = last and last.commit.statusCheckRollup
  local ci = CI[rollup and rollup.state] or { "○", "MochiMuted" }
  local review = REVIEW[n.reviewDecision]
  return {
    key = n.url,
    keep = true,
    open = function()
      if not tostring(n.url):match("^https://") then return end
      local _, err = vim.ui.open(n.url)
      if err then vim.notify(err, vim.log.levels.WARN) end
    end,
    l1 = { icon = ci[1], icon_hl = ci[2], text = "#" .. n.number .. " " .. clean(n.title), hl = "MochiStrong" },
    l2 = { icon = " ", text = clean(n.repository.nameWithOwner), hl = "MochiMuted", right = review and { review } or {} },
  }
end

local function load_prs(done)
  sh({ "gh", "api", "graphql", "-f", "query=" .. PR_QUERY }, function(r)
    if r.code == 127 then return done({ rows = {}, msg = "gh not installed", err = true }) end
    if r.code ~= 0 then
      local login = (r.stderr or ""):find("auth login", 1, true)
      return done({ rows = {}, msg = login and "run: gh auth login" or why(r, "gh failed"), err = true })
    end
    local ok, data = pcall(vim.json.decode, r.stdout, { luanil = { object = true, array = true } })
    local nodes = ok and type(data) == "table" and vim.tbl_get(data, "data", "viewer", "pullRequests", "nodes")
    if not nodes then return done({ rows = {}, msg = "unexpected gh reply", err = true }) end
    local rows = {}
    for _, n in ipairs(nodes) do rows[#rows + 1] = pr_row(n) end
    done(#rows > 0 and { rows = rows } or { rows = {}, msg = "no open pull requests" })
  end, function(err) done(error_result(err)) end)
end

local function docker_result(r)
  if r.code == 127 then return { rows = {}, msg = "docker not installed", err = true } end
  if r.code ~= 0 then return { rows = {}, msg = why(r, "docker failed"), err = true } end
  local rows = {}
  for line in r.stdout:gmatch("[^\n]+") do
    local name, status = line:match("^(.-)|(.*)$")
    if name then
      local up = (clean(status):gsub("^Up ", ""))
      rows[#rows + 1] = {
        key = "docker:" .. name,
        open = function()
          if vim.fn.executable("lazydocker") ~= 1 then
            return vim.notify("lazydocker not installed", vim.log.levels.WARN)
          end
          Snacks.terminal("lazydocker")
        end,
        l1 = { icon = "●", icon_hl = "MochiOk", text = clean(name), hl = "MochiText", right = { { fit(up, 14), "MochiMuted" } } },
      }
    end
  end
  return #rows > 0 and { rows = rows } or { rows = {}, msg = "no containers running" }
end

-- done({ row }) with the current kubectl context and its pods, or done({}) without a cluster.
local function load_kube(done, fail)
  sh({ "kubectl", "config", "current-context" }, function(c)
    if c.code ~= 0 then return done({}) end
    local context = clean(vim.trim(c.stdout))
    sh({ "kubectl", "get", "pods", "-A", "--no-headers", "--request-timeout=3s" }, function(p)
      local right = { { "unreachable", "MochiErr" } }
      if p.code == 0 then
        local total, running = 0, 0
        for line in p.stdout:gmatch("[^\n]+") do
          total = total + 1
          if line:find("%sRunning%s") then running = running + 1 end
        end
        right = { { running .. "/" .. total .. " pods", "MochiMuted" } }
      end
      done({
        row = {
          key = "k8s",
          open = function() Snacks.terminal("k9s") end,
          l1 = { icon = "⎈", icon_hl = "MochiInfo", text = context, hl = "MochiText", right = right },
        },
      })
    end, fail)
  end, fail)
end

local function load_docker(done)
  local function fail(err) done(error_result(err)) end
  local docker, kube
  local function finish()
    if not (docker and kube) then return end
    local rows = { kube.row }
    vim.list_extend(rows, docker.rows)
    if docker.err and kube.row then
      rows[#rows + 1] = { key = "docker:error", l1 = { icon = "●", icon_hl = "MochiErr", text = docker.msg, hl = "MochiErr" } }
    end
    done({ rows = vim.list_slice(rows, 1, MAX_LINES), msg = docker.msg, err = docker.err })
  end
  sh({ "docker", "ps", "--format", "{{.Names}}|{{.Status}}" }, function(r)
    docker = docker_result(r)
    finish()
  end, fail)
  load_kube(function(k)
    kube = k
    finish()
  end, fail)
end

local LOADERS = { projects = load_projects, files = load_files, prs = load_prs, docker = load_docker }

-- ── view ─────────────────────────────────────────────────────────────────

-- The art on a canvas: each line centred on its own, spaces left blank.
local function Art(text)
  local lines = vim.split(text, "\n", { plain = true })
  local width = 0
  for _, line in ipairs(lines) do width = math.max(width, vim.fn.strdisplaywidth(line)) end
  return m.canvas({
    width = width,
    height = #lines,
    draw = function(ctx)
      for y, line in ipairs(lines) do
        local x = math.floor((width - vim.fn.strdisplaywidth(line)) / 2)
        for _, ch in ipairs(vim.fn.split(line, "\\zs")) do
          if ch ~= " " then ctx:set(x, y - 1, ch, "Title") end
          x = x + vim.fn.strdisplaywidth(ch)
        end
      end
    end,
  })
end

local function Greeting()
  local hour = tonumber(os.date("%H"))
  local hello = hour < 12 and "Good morning" or hour < 18 and "Good afternoon" or "Good evening"
  return m.flex({
    justify = "center",
    m.inline({
      m.inline(hello .. ", ", "MochiMuted"),
      m.inline(vim.env.USER or "", "MochiTitle"),
      m.inline("  ·  " .. os.date("%a %b %d") .. "  ·  ⚡ " .. require("lazy").stats().count .. " plugins", "MochiMuted"),
    }),
  })
end

-- One nav button: icon, label and a key chip; lit while its tile has the focus or the pointer is on it.
local function NavButton(icon, text, key, press, lit, hover)
  local pointed = m.signal(false)
  local on = function() return (lit and lit()) or pointed() end
  return m.button({
    on_press = press,
    on_hover = function(h)
      pointed(h)
      if h and hover then hover() end
    end,
    style = function() return on() and "MochiKey" or "MochiSurface" end,
    padding_left = 1,
    m.inline(icon .. text .. " "),
    m.inline(" " .. key .. " ", function() return on() and "MochiSelected" or "MochiKey" end),
  })
end

local function Nav(ctx, items, with_tiles, press)
  local buttons = {}
  if with_tiles then
    for i, t in ipairs(TILES) do
      local focus = function() ctx.set_focus(i) end
      buttons[#buttons + 1] = NavButton(t.icon .. " ", t.short, t.key, focus, function() return ctx.focus() == i end, focus)
    end
  end
  for j, item in ipairs(items) do
    local focus = function() ctx.set_focus(#TILES + j) end
    buttons[#buttons + 1] = NavButton(item.icon or "", item.desc, item.key, function() press(item) end, function() return ctx.focus() == (#TILES + j) end, focus)
  end
  return m.flex({ wrap = true, justify = "center", gap = { 1, 2 }, buttons })
end

-- One line of a tile row: marker icon, text cut to fit, right-hand segments.
local function Line(l)
  local right = l.right or {}
  local room = INNER - 2 - seg_width(right) - 1
  local parts = {}
  for _, s in ipairs(right) do parts[#parts + 1] = m.inline(s[1], s[2]) end
  return m.flex({
    justify = "between",
    m.inline({ m.inline((l.icon or " ") .. " ", l.icon_hl), m.inline(fit(l.text, room), l.hl) }),
    m.inline(parts),
  })
end

local function Row(ctx, i, item, index)
  local row = item()
  local on = function() return ctx.focus() == i and ctx.sel() == index() end
  return m.button({
    width = "full",
    on_press = function() ctx.activate(row) end,
    on_hover = function(h)
      if not h then return end
      ctx.set_focus(i)
      ctx.sel(index())
    end,
    style = function() return on() and "MochiSelected" or nil end,
    m.block({ Line(row.l1), row.l2 and Line(row.l2) or nil }),
  })
end

local function Tile(ctx, i)
  local t = TILES[i]
  local data = ctx.data[t.id]
  return m.block({
    basis = TILE_W,
    grow = 0,
    height = TILE_ROWS - 2,
    border = "rounded",
    border_style = function() return ctx.focus() == i and "MochiTitle" or "MochiBorder" end,
    padding = { 0, 1 },
    m.flex({
      justify = "between",
      m.inline({ m.inline(t.icon .. " ", "MochiTitle"), m.inline(t.title, "MochiStrong") }),
      m.inline(function() return #data().rows > 0 and tostring(#data().rows) or "" end, "MochiMuted"),
    }),
    m.show(
      function() return #data().rows == 0 end,
      m.block({ m.inline(function() return data().msg or "" end, function() return data().err and "MochiErr" or "MochiMuted" end) })
    ),
    m.each(
      function() return data().rows end,
      function(item, index) return Row(ctx, i, item, index) end,
      { key = function(r) return r.key end }
    ),
  })
end

-- The tiles that fit side by side, the focused one always among them. Freezes at the last
-- tile-focus position once focus moves onto a nav item (focus > #TILES).
local function Tiles(ctx, n)
  local tiles = {}
  for i = 1, #TILES do
    local shown = function()
      local f = math.min(ctx.focus(), #TILES)
      local first = math.max(1, f - n + 1)
      return i >= first and i < first + n
    end
    tiles[i] = m.show(shown, Tile(ctx, i))
  end
  return m.flex({ justify = "center", gap = 2, tiles })
end

local function Screen(ctx, header, tier, n, items, press)
  local column = {
    direction = "column",
    justify = "center",
    padding = { 0, 2 },
    height = function() return ctx.view:rows() end,
    m.flex({ justify = "center", Art(header) }),
  }
  if tier ~= "art" then
    column[#column + 1] = m.block({ margin_top = 1, Greeting() })
    column[#column + 1] = m.block({ margin_top = 1, Nav(ctx, items, tier == "tiles", press) })
  end
  if tier == "tiles" then column[#column + 1] = m.block({ margin_top = 1, Tiles(ctx, n) }) end
  return m.flex(column)
end

-- Deletes the startup buffer once something else is showing, so it never lingers as a [No Name] tab.
local function drop_empty(buf)
  if not vim.api.nvim_buf_is_valid(buf) or buf == vim.api.nvim_get_current_buf() or vim.fn.bufwinid(buf) ~= -1 then return end
  local empty = vim.api.nvim_buf_get_name(buf) == "" and not vim.bo[buf].modified and vim.api.nvim_buf_line_count(buf) == 1
    and vim.api.nvim_buf_get_lines(buf, 0, 1, false)[1] == ""
  if empty then vim.api.nvim_buf_delete(buf, {}) end
end

-- Fills the float: the view, its state, keys and events, the first render.
local function setup(win, items, startup_buf)
  local view = Mochi.view(win, { hide_cursor = true, snap = false, press_key = false })
  local data = {}
  for _, t in ipairs(TILES) do data[t.id] = m.signal(LOADING) end
  local ctx = { view = view, focus = m.signal(1), sel = m.signal(1), data = data }
  local closed, drawn, tier_on, loaded = false, nil, "art", false

  local function close()
    if closed then return end
    closed = true
    local ok, err = pcall(view.destroy, view)
    win:close()
    vim.schedule(function() drop_empty(startup_buf) end)
    if not ok then error(err, 0) end
  end
  local function press(item)
    close()
    if tier_on ~= "art" then run(item) end
  end
  function ctx.set_focus(i)
    if ctx.focus() == i then return end
    ctx.focus(i)
    ctx.sel(1)
  end
  function ctx.activate(row)
    if not row.open then return end
    if not row.keep then close() end
    row.open()
  end

  local function put(id, d)
    if not closed then data[id](d) end
  end
  local function load_all()
    for _, t in ipairs(TILES) do
      local ok, err = pcall(LOADERS[t.id], function(d) put(t.id, d) end)
      if not ok then put(t.id, error_result(err)) end
    end
  end

  local function render()
    local header, tier = pick(vim.o.lines)
    local n = math.max(1, math.min(#TILES, math.floor((vim.o.columns - 4) / (TILE_W + 2))))
    local key = header .. tier .. n
    if closed or key == drawn then return end
    view:render(Screen(ctx, header, tier, n, items, press))
    drawn, tier_on = key, tier
    if tier == "tiles" and not loaded then
      loaded = true
      load_all()
    end
  end

  local function on_tiles(fn)
    return function()
      if tier_on == "tiles" then fn() end
    end
  end
  local function move_focus(d) ctx.set_focus((ctx.focus() - 1 + d) % (#TILES + #items) + 1) end
  local function move_row(d)
    if ctx.focus() > #TILES then return end
    local count = #data[TILES[ctx.focus()].id]().rows
    if count > 0 then ctx.sel(math.min(math.max(ctx.sel() + d, 1), count)) end
  end
  -- Enter on a tile row opens it; Enter on a focused nav item runs it, same as its hotkey.
  local function open_row()
    if ctx.focus() > #TILES then return press(items[ctx.focus() - #TILES]) end
    local row = data[TILES[ctx.focus()].id]().rows[ctx.sel()]
    if row then ctx.activate(row) end
  end

  for _, item in ipairs(items) do win:map("n", item.key, function() press(item) end) end
  for i, t in ipairs(TILES) do
    win:map("n", t.key, function()
      if tier_on == "tiles" then ctx.set_focus(i) elseif tier_on == "art" then close() end
    end)
  end
  for lhs, fn in pairs({
    ["<Tab>"] = function() move_focus(1) end,
    ["<Right>"] = function() move_focus(1) end,
    ["<S-Tab>"] = function() move_focus(-1) end,
    ["<Left>"] = function() move_focus(-1) end,
    j = function() move_row(1) end,
    ["<Down>"] = function() move_row(1) end,
    k = function() move_row(-1) end,
    ["<Up>"] = function() move_row(-1) end,
    ["<CR>"] = open_row,
  }) do
    win:map("n", lhs, on_tiles(fn))
  end
  win:on("VimResized", function() vim.schedule(render) end)
  win:on("BufEnter", function()
    if vim.bo.buftype == "" and vim.api.nvim_get_current_win() ~= win.win then close() end
  end)
  render()
end

-- Opens the screen as a full-screen float; a failure closes the float again and is raised.
local function open()
  local items = menu_items()
  local startup_buf = vim.api.nvim_get_current_buf()
  local win = Mochi.window({ position = "float", width = 0, height = 0, border = "none", backdrop = false, enter = true })
  local ok, err = pcall(setup, win, items, startup_buf)
  if not ok then
    pcall(win.close, win)
    error(err, 0)
  end
end

-- Whether Neovim started on one empty buffer with nothing to edit.
local function started_empty()
  if vim.fn.argc() > 0 then return false end
  local buf = vim.api.nvim_get_current_buf()
  return vim.api.nvim_buf_get_name(buf) == ""
    and vim.bo[buf].buftype == ""
    and not vim.bo[buf].modified
    and vim.api.nvim_buf_line_count(buf) == 1
    and vim.api.nvim_buf_get_lines(buf, 0, 1, false)[1] == ""
end

-- Opens the screen on a bare start in a real UI; a failure is reported, not swallowed.
local function open_if_empty()
  if #vim.api.nvim_list_uis() == 0 or not started_empty() then return end
  local ok, err = pcall(open)
  if not ok then vim.notify("start screen: " .. tostring(err), vim.log.levels.WARN) end
end

return {
  {
    "kawre/mochi.nvim",
    version = "*",
    lazy = false,
    priority = 1000,
    config = function()
      vim.api.nvim_create_user_command("Dashboard", open, {})
      if vim.v.vim_did_enter == 1 then
        open_if_empty()
      else
        vim.api.nvim_create_autocmd("VimEnter", { once = true, callback = open_if_empty })
      end
    end,
  },
}
