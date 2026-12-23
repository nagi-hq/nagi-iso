# shellcheck shell=bash
# Keyboard layouts for menu.sh and engine.sh. The desktop (XKB) and the disk password prompt at boot (console keymaps)
# name and define layouts differently.

# Layouts whose letters, numbers and the symbols in valid_disk_password sit on the same keys in the console keymap.
# shortcut: every other layout gets us at boot; add one here after comparing its keys.
declare -A CONSOLE_KEYMAPS=([be]=be-latin1 [br]=br-abnt2 [ca]=cf [ch]=sg-latin1 [cz]=cz-us-qwertz [de]=de [dk]=dk [ee]=et
  [es]=es [fi]='fi' [fr]=fr [gb]=uk [hr]=croat [hu]=hu [ie]=ie [is]=is-latin1 [it]=it [jp]=jp106 [latam]=la-latin1 [nl]=nl
  [no]=no [pl]=pl [pt]=pt-latin1 [se]=sv-latin1 [si]=slovene [tr]=trq [us]=us)
# Layouts that can't type every letter from a to z.
NOT_LATIN=" af am ara az bd bg brai bt by custom eg et ge gn gr il in iq ir kg kh kz la lk ma mk mn mv my np pk rs ru sy th tj tz ua uz "

# valid_disk_password <password>: only keys that are the same on the desktop and at boot.
valid_disk_password() {
  local LC_ALL=C allowed='^[A-Za-z0-9 .,:!?+=_-]{8,}$'  # in other languages, A-Z also matches letters like ü
  [[ $1 =~ $allowed ]]
}

console_keymap() { echo "${CONSOLE_KEYMAPS[$1]:-us}"; }

# desktop_layouts <layout>: passwords and commands need Latin letters, so the others get us first (Super+Space switches).
desktop_layouts() { if [[ $NOT_LATIN == *" $1 "* ]]; then echo "us,$1"; else echo "$1"; fi; }

# set_layout <home> <layout>: COSMIC applies a change to this file right away.
set_layout() {
  local file=$1/.config/cosmic/com.system76.CosmicComp/v1/xkb_config
  runuser -u "$(stat -c %U "$file")" -- sed -i "s/layout: \"[^\"]*\"/layout: \"$(desktop_layouts "$2")\"/" "$file"
}
