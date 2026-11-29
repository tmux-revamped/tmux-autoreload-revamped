# shellcheck shell=bash

_autoreload_revamped_reply() {
  local words
  words=$(compgen "$@") || :
  IFS=$'\n' read -r -d '' -a COMPREPLY <<<"${words}" || :
}

_autoreload_revamped() {
  local cur prev
  cur="${COMP_WORDS[COMP_CWORD]}"
  prev="${COMP_WORDS[COMP_CWORD - 1]}"

  case "${prev}" in
  --theme)
    _autoreload_revamped_reply -W "kodougu catppuccin-mocha catppuccin-latte dracula nord gruvbox tokyo-night mono" -- "${cur}" || :
    return
    ;;
  --quiet)
    _autoreload_revamped_reply -W "0 1" -- "${cur}" || :
    return
    ;;
  --discover)
    _autoreload_revamped_reply -W "0 1" -- "${cur}" || :
    return
    ;;
  --atomic)
    _autoreload_revamped_reply -W "0 1" -- "${cur}" || :
    return
    ;;
  --validate)
    _autoreload_revamped_reply -W "0 1" -- "${cur}" || :
    return
    ;;
  --defer)
    _autoreload_revamped_reply -W "0 1" -- "${cur}" || :
    return
    ;;
  --selective)
    _autoreload_revamped_reply -W "0 1" -- "${cur}" || :
    return
    ;;
  --flash)
    _autoreload_revamped_reply -W "0 1" -- "${cur}" || :
    return
    ;;
  --notify)
    _autoreload_revamped_reply -W "0 1" -- "${cur}" || :
    return
    ;;
  --files | --entrypoints | --interval | --backup-dir)
    return
    ;;
  *) ;;
  esac

  _autoreload_revamped_reply -W "apply watch reload pause resume toggle status doctor version help --json --theme --files --entrypoints --interval --quiet --discover --atomic --validate --defer --selective --flash --notify --backup-dir" -- "${cur}" || :
}

complete -F _autoreload_revamped autoreload-revamped
