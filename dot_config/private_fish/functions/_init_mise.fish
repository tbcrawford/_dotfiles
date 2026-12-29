#!/usr/bin/env fish

function _init_mise -d "Initialize mise with version-aware caching"
    if test "$mise_initialized" = true
        return 0
    end

    if not command -q mise
        return 1
    end

    set -gx MISE_FISH_AUTO_ACTIVATE 0

    set -l cache_file mise_activate.fish

    # `mise activate` hard-codes the PATH of the shell that ran it. Cached, that would reset
    # every later shell to an old PATH and drop directories added since. Leave those lines
    # out of the cache (and the deactivation code mise adds inside an activated shell)...
    _init_cache_ensure -n $cache_file -m "🔧 Generating mise cache..." \
        -g "env -u __MISE_ORIG_PATH -u __MISE_DIFF -u __MISE_SESSION mise activate fish | string match -rv '^set -gx (PATH|__MISE_ORIG_PATH) '" -- mise

    # ...and set both the way mise does, from the live PATH minus mise's own directories.
    set -l mise_data_dir $XDG_DATA_HOME/mise
    set -q MISE_DATA_DIR; and set mise_data_dir $MISE_DATA_DIR
    set -gx __MISE_ORIG_PATH (string match -v -- "$mise_data_dir/*" $PATH)
    set -gx PATH $mise_data_dir/shims $__MISE_ORIG_PATH

    source "$__fish_cache_dir/$cache_file"
    set -g mise_initialized true
end

function reload_mise -d "Reload mise configuration"
    set -e mise_initialized
    _init_cache_invalidate -n mise_activate.fish
    _init_mise
    echo "🔧 Mise configuration reloaded"
end
