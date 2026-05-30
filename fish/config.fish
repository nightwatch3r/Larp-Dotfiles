if status is-interactive
    starship init fish | source
    alias nightfetch "fastfetch"

    mkdir -p ~/.cache

    set kitty_state_file ~/.cache/kitty_session_$fish_pid
    if not test -f "$kitty_state_file"
        nightfetch
        touch "$kitty_state_file"
    end
end
