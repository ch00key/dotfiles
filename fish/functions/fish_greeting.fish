function fish_greeting
    if type -q fastfetch
        set random_logo (find ~/.config/fastfetch/logos -type f -name '*.png' 2>/dev/null | shuf -n 1)
        
        if test -n "$random_logo"
            fastfetch --logo-type kitty-direct --logo "$random_logo"
        else
            fastfetch
        end
    end
    
    echo ""
end
