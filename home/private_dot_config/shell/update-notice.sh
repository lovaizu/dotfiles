# The startup command of sbx/spec.yaml sources this file too, so that it
# writes the notice at the path that each new shell prints.
dotfiles_update_notice="$HOME/.local/state/dotfiles/update-failed"
case $- in
*i*)
  if [ -f "$dotfiles_update_notice" ]; then
    cat "$dotfiles_update_notice" >&2
  fi
  ;;
esac
