# devroot's `dev` function: bare `dev` cds to the devroot. Its output is static, so it is
# generated once; delete the cache file after moving the devroot.
if [[ -x "$HOME/dev/root/bin/dev" ]]; then
  _devroot_init="${XDG_CACHE_HOME:-$HOME/.cache}/zsh/devroot.zsh"
  if [[ ! -s "$_devroot_init" ]]; then
    mkdir -p "${_devroot_init:h}"
    "$HOME/dev/root/bin/dev" init zsh >"$_devroot_init"
  fi
  source "$_devroot_init"
  unset _devroot_init
fi
