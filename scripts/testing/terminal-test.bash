# Startdatei für eine interaktive Bash im visuellen Terminaltest.
# Beispiel: bash --rcfile ./scripts/testing/terminal-test.bash -i
unset HISTFILE
PS1='\[\e[01;32m\]\u@\h\[\e[00m\]:\[\e[01;34m\]\w\[\e[00m\]\$ '
printf '%s\n' 'Ubuntu Desktop – Ptyxis-Ansicht' \
    'ABCDEFGHIJKLMNOPQRSTUVWXYZ abcdefghijklmnopqrstuvwxyz' \
    '0123456789  !?@#%&*()[]{}/\|<>+-=' \
    'ÄÖÜ äöü ß  Grüße aus dem Terminal' \
    'Kurz.' \
    'Die längere Zeile dient zur Kontrolle von Zeichenbreite und Innenabstand.'
for color in {30..37} {90..97}; do
    printf '\033[%sm %3d \033[0m' "$color" "$color"
    if (( color == 37 || color == 97 )); then
        printf '\n'
    fi
done
(
    test_dir=$(mktemp -d) || exit
    trap 'rm -- "$test_dir/Notizen.txt" "$test_dir/start.sh"; rmdir -- "$test_dir/Bilder" "$test_dir"' EXIT
    mkdir -- "$test_dir/Bilder"
    touch -- "$test_dir/Notizen.txt" "$test_dir/start.sh"
    chmod u+x -- "$test_dir/start.sh"
    LC_ALL=C ls --color=always -1 -- "$test_dir"
)
cd -- "$HOME"
