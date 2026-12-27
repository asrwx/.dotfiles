-- require("themes.builtin")

local term = os.getenv("TERM")

if term == "xterm-kitty" then
    require("themes.catppuccin")
else
    require("themes.zenbones")
end
