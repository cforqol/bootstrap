# ~/.bashrc — loader only. Settings live in ~/.bash.d, the drop-in directory for
# bash: .d is the Unix convention for fragments, same as /etc/profile.d.
#
# `dots` links _user/.bash.d to ~/.bash.d, so the modules arrive as symlinks.
# Not `find -type f`: find reports a symlink as type l, and a file-type test
# matches nothing — the shell would come up bare with no error.
#
# The .bashrc_ prefix is not decoration: vim's filetype.vim matches `.bashrc*` as
# a prefix, so every module gets shell syntax highlighting and ALE with no editor
# configuration. The numeric suffix is the load order.

BASHRC_DIR="$HOME/.bash.d"

__bash_source_modules() {
  local dir=$1 file
  [ -d "$dir" ] || return 0
  for file in "$dir"/.bashrc_*; do
    [ -f "$file" ] && . "$file"
  done
  return 0
}

__bash_source_modules "$BASHRC_DIR"

# `$-` contains i exactly when bash is interactive.
case $- in
  *i*) __bash_source_modules "$BASHRC_DIR/interactive" ;;
esac

unset -f __bash_source_modules
unset BASHRC_DIR

# Marker, not a guard: lets .bash_profile tell whether .profile already chained here.
__BASHRC_LOADED=1
