function start_proxy
{
    python3 -m http.server 18181 --directory $(chezmoi source-directory) 2>/dev/null >/dev/null &
    disown
}
