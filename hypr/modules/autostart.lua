--oooooooooooooooooo--
-- Auto Start Module
--oooooooooooooooooo--

hl.on('hyprland.start', function ()
    hl.exec_cmd('awww-daemon')
    hl.exec_cmd('awww img "$(cat "$HOME/.config/wallpaper.txt")"')
    hl.exec_cmd('quickshell')
end)
