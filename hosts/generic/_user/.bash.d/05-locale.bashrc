# shellcheck shell=bash
# Locale. Loads first; nothing else in these modules sets LANG.

# Only decide when the system has not. A login manager or ssh already exports
# LANG, and overriding it here would fight them.
case "${LANG:-}" in
  ''|C|POSIX)
    # Prefer a Japanese UTF-8 locale when one is generated. Setting LANG to a
    # locale that was never built floods every setlocale() caller with "cannot
    # change locale" warnings, so check first.
    if locale -a 2>/dev/null | grep -qix 'ja_JP\.utf-\?8'; then
      export LANG=ja_JP.UTF-8
    else
      export LANG=C.UTF-8
    fi
    ;;
esac

# Bytewise collation: globs, sort and comm behave identically on every machine.
# The cost is that ls orders kana and kanji by codepoint instead of 五十音順.
# Comment this out if locale-aware sorting matters more than deterministic globs.
export LC_COLLATE=C

# LC_ALL stays unset: it overrides every category and hides a broken LANG.
# LC_ALL=C is the escape hatch for a single bytewise session.

# Bridge to the CJK fork in .vimrc, which reads g:vim_cjk (default 0) and needs
# one line changed to look at this:
#   let g:vim_cjk = get(g:, 'vim_cjk', str2nr($VIM_CJK))
export VIM_CJK=1
