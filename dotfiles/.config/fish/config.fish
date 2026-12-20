if status is-interactive

    # Set aliases
    alias nos="nh os switch ~/nixos-config"
    alias nosr="nos -H nixberry --target-host cody@nixberry --elevation-strategy=empty-password --flake ~/nixos-config"
    alias wumf="wakeonlan 00:4e:01:b2:89:04"
    alias db="nixos-rebuild dry-build --show-trace --flake ~/nixos-config"
    alias ls="ls --color=auto --group-directories-first"
    alias la="ls --color=auto -a --group-directories-first"

    # Allow vim keybinds
    fish_vi_key_bindings
    
    # View manuals in neovim
    set -gx MANPAGER "nvim +Man!" 

    # Remove the fish greeting
    set -g fish_greeting ""
    
    # Remove the autocomplete 
    set -g fish_autosuggestion_enabled 0

    # Prevent the shortening of the working directory
    set -g fish_prompt_pwd_dir_length 0

    # Add the user made scripts to the path
    fish_add_path -g ~/.local/bin

    # Enable direnv
    direnv hook fish | source

end
