function nix-switch
    sudo nixos-rebuild switch --flake ~/.dotfiles/ --impure $argv
end

