# devroot's `dev` function: bare `dev` cds to the devroot. Its output is static, so it is
# generated once; run `_init_cache_invalidate -n devroot.fish` after moving the devroot.
if test -x $HOME/dev/root/bin/dev
    _init_cache_ensure -n devroot.fish -g "$HOME/dev/root/bin/dev init fish" devroot
    source $__fish_cache_dir/devroot.fish
end
