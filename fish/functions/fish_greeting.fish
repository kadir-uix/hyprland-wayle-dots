function fish_greeting
    set -l art $__fish_config_dir/greeting.txt
    if command -v fastfetch &> /dev/null
        # file-raw keeps the art's own colors; width and height must match the file.
        fastfetch --logo-type file-raw --logo $art --logo-width 56 --logo-height 23 --key-padding-left 2
    else
        cat $art 2> /dev/null
    end
end
