#!/usr/bin/env bash

# brain.sh: the second brain's mechanical steps, one command each, so any AI (or you) can run them.
#
#   bash System/brain.sh sign-on    Pull the vault and your repos, then print what this machine needs to know
#   bash System/brain.sh status     For the sign-off: pull the vault, fetch your repos, and list what isn't in sync
#   bash System/brain.sh todo       Print this machine's list from Devices.md
#   bash System/brain.sh checkin "PC → Laptop and Mac." "What happened."
#                                   Add a stamped check-in at the top of the log (leave out the text to pipe it in)
#   bash System/brain.sh rotate     Move the check-ins every machine has signed off past into 04 Archive
#
# This machine: the column of the machine table in Devices.md whose "User folder" matches yours.
# Your repos: the Git repos in its "Code folder" (or $REPOS_DIR) with the same GitHub owner as the vault.
# It runs on Windows (Git Bash) and macOS, so it sticks to bash 3.2 and plain awk.

set -u

export GIT_TERMINAL_PROMPT=0

vault="$(cd "$(dirname "$0")/.." && pwd)"

# On Windows, Git gets paths like C:/Users/..., since Git Bash's /c/Users/... breaks when a tool turns off its path conversion (MSYS_NO_PATHCONV)

if command -v cygpath >/dev/null 2>&1; then vault="$(cygpath -m "$vault")"; fi

devices="$vault/Devices.md"

archive_dir="$vault/04 Archive"

tab="$(printf '\t')"

cr="$(printf '\r')"


# Small Helpers

lowercase()
{
    printf '%s' "$1" | tr '[:upper:]' '[:lower:]'
}

now()
{
    date '+%Y-%m-%d %H:%M %Z'
}

line_ending()
{
    # A carriage return if the file uses Windows line endings (CRLF), so new lines can match it

    if grep -q "$cr" "$1" 2>/dev/null; then printf '%s' "$cr"; fi
}

count_lines()
{
    printf '%s\n' "$1" | grep -c .
}


# The Machine Table in Devices.md

machine_row()
{
    # One line per machine for a row of the table, like "User folder": the machine's name, a tab, and the first `code` value in its cell

    awk -F'|' -v want="$1" '
        { sub(/\r$/, "") }

        /^## / { inside = ($0 ~ /^## The machines/); next }

        !inside || $0 !~ /^\|/ { next }

        !have_names {

            for (i = 3; i < NF; i++) { name[i] = $i; gsub(/^[ \t]+|[ \t]+$/, "", name[i]) }

            have_names = 1

            next
        }

        {
            label = $2

            gsub(/^[ \t]+|[ \t]+$/, "", label)

            if (label != want) next

            for (i = 3; i < NF; i++) {

                cell = $i

                tick = index(cell, "`")

                if (tick) { cell = substr(cell, tick + 1); cell = substr(cell, 1, index(cell, "`") - 1) }

                gsub(/^[ \t]+|[ \t]+$/, "", cell)

                print name[i] "\t" cell
            }
        }
    ' "$devices"
}

machine_value()
{
    # One machine's value from a row of the table: machine_value PC "Code folder"

    machine_row "$2" | awk -F'\t' -v me="$1" '$1 == me { print $2; exit }'
}

this_machine()
{
    local home name folder

    if command -v cygpath >/dev/null 2>&1; then home="$(cygpath -w "$HOME")"; else home="$HOME"; fi

    home="$(lowercase "$home")"

    while IFS="$tab" read -r name folder
    do

        if [ -n "$name" ] && [ "$(lowercase "$folder")" = "$home" ]; then printf '%s\n' "$name"; return; fi

    done <<< "$(machine_row 'User folder')"
}

machine_names()
{
    # The names joined with "|", for awk

    machine_row 'User folder' | cut -f1 | paste -s -d '|' -
}

code_folder()
{
    # Where this machine's repos live: $REPOS_DIR, or its "Code folder" row (blank or "none" means it has none)

    local folder="${REPOS_DIR:-}"

    if [ -z "$folder" ] && [ -n "$1" ]; then folder="$(machine_value "$1" 'Code folder')"; fi

    if [ "$(lowercase "$folder")" = 'none' ]; then folder=''; fi

    if [ -n "$folder" ] && command -v cygpath >/dev/null 2>&1; then folder="$(cygpath -m "$folder")"; fi

    printf '%s' "$folder"
}

machine_list()
{
    # The open items under "### <machine>" in Devices.md (checked ones are left out)

    awk -v me="$1" '
        { line = $0; sub(/\r$/, "", line) }

        line ~ /^#/ { inside = (line == "### " me); next }

        inside && line !~ /^[ \t]*$/ && line !~ /^- \[x\]/ { print line }
    ' "$devices"
}


# Your Repos

remote_key()
{
    # The host and owner of a repo's origin: https://github.com/Owner/repo.git and git@github.com:Owner/repo.git both give "github.com/owner"

    local url rest host owner

    url="$(git -C "$1" remote get-url origin 2>/dev/null </dev/null)"

    case "$url" in

        *://*)
            rest="${url#*://}"
            rest="${rest#*@}"
            host="${rest%%/*}"
            owner="${rest#*/}"
            ;;

        *@*:*)
            rest="${url#*@}"
            host="${rest%%:*}"
            owner="${rest#*:}"
            ;;

        *)
            return
            ;;

    esac

    lowercase "$host/${owner%%/*}"
}

list_repos()
{
    # Every Git repo up to two folders deep in the code folder, except the vault itself

    find "$1" -maxdepth 3 -name .git -type d 2>/dev/null | sed 's#/\.git$##' | sort | grep -vxF "$vault"
}

pull_one()
{
    # Prints "up to date", "pulled N new commit(s)", or "FAILED: why"

    local before after output

    before="$(git -C "$1" rev-parse HEAD 2>/dev/null)"

    if ! output="$(git -C "$1" pull --ff-only -q 2>&1 </dev/null)"; then

        printf 'FAILED: %s' "$(printf '%s\n' "$output" | grep -v '^hint:' | grep . | head -n 1)"

        return

    fi

    after="$(git -C "$1" rev-parse HEAD 2>/dev/null)"

    if [ "$before" = "$after" ]; then printf 'up to date'; else printf 'pulled %s new commit(s)' "$(git -C "$1" rev-list --count "$before..$after" 2>/dev/null)"; fi
}

repo_state()
{
    # Prints "clean", or what isn't in sync, like "main: 2 changed, 1 to push"

    local branch porcelain changed untracked counts behind ahead parts=''

    git -C "$1" fetch -q 2>/dev/null </dev/null

    branch="$(git -C "$1" rev-parse --abbrev-ref HEAD 2>/dev/null)"

    porcelain="$(git -C "$1" status --porcelain 2>/dev/null </dev/null)"

    changed=$(printf '%s\n' "$porcelain" | grep -c '^[^?]')

    untracked=$(printf '%s\n' "$porcelain" | grep -c '^??')

    counts="$(git -C "$1" rev-list --left-right --count '@{u}...HEAD' 2>/dev/null </dev/null)"

    if [ "$changed" -gt 0 ]; then parts="$parts, $changed changed"; fi

    if [ "$untracked" -gt 0 ]; then parts="$parts, $untracked untracked"; fi

    if [ -z "$counts" ]; then

        parts="$parts, no upstream branch"

    else

        behind="${counts%%[[:space:]]*}"

        ahead="${counts##*[[:space:]]}"

        if [ "$ahead" -gt 0 ]; then parts="$parts, $ahead to push"; fi

        if [ "$behind" -gt 0 ]; then parts="$parts, $behind to pull"; fi

    fi

    if [ -z "$parts" ]; then printf 'clean'; else printf '%s: %s' "$branch" "${parts#, }"; fi
}

each_repo()
{
    # Runs pull_one or repo_state on each of your repos, counts the quiet ones, and names the rest

    local action="$1" quiet="$2" label="$3" dir key repo name result count=0 notes='' skipped=''

    dir="$(code_folder "$(this_machine)")"

    if [ -z "$dir" ]; then echo 'Repos: none set for this machine (the "Code folder" row in Devices.md)'; return; fi

    if [ ! -d "$dir" ]; then echo "Repos: the code folder isn't there: $dir"; return; fi

    key="$(remote_key "$vault")"

    while read -r repo
    do

        [ -n "$repo" ] || continue

        name="${repo#"$dir"/}"

        if [ -z "$key" ] || [ "$(remote_key "$repo")" != "$key" ]; then skipped="$skipped, $name"; continue; fi

        result="$("$action" "$repo")"

        if [ "$result" = "$quiet" ]; then count=$((count + 1)); else notes="$notes  $name: $result"$'\n'; fi

    done <<< "$(list_repos "$dir")"

    printf 'Repos: %d %s\n' "$count" "$label"

    printf '%s' "$notes"

    if [ -n "$skipped" ]; then printf '  Skipped, not on your GitHub: %s\n' "${skipped#, }"; fi
}


# The Check-in Log in Devices.md

log_entries()
{
    # One line per check-in, newest first: start line, end line, sign-off (1 or 0), machine, and stamp, separated by tabs

    awk '
        { line = $0; sub(/\r$/, "", line) }

        line ~ /^## / { in_log = (line ~ /^## Check-in log/); next }

        !in_log { next }

        line ~ /^- \*\*[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9] / {

            n++

            start[n] = NR

            dot = index(line, "· ")

            stamp[n] = substr(line, 5, dot - 6)

            head = substr(line, dot + length("· "))

            if (index(head, "**")) head = substr(head, 1, index(head, "**") - 1)

            split(head, word, " ")

            machine[n] = word[1]

            signoff[n] = (index(head, "sign-off") > 0)
        }

        n && line !~ /^[ \t]*$/ { last_text = NR }

        END {

            for (i = 1; i <= n; i++) printf "%d\t%d\t%d\t%s\t%s\n", start[i], (i < n ? start[i + 1] - 1 : last_text), signoff[i], machine[i], stamp[i]
        }
    ' "$devices"
}

report_checkins()
{
    # Every check-in since this machine's last one, in full, then each machine's newest sign-off

    local me="$1" entries total mine since start end

    entries="$(log_entries)"

    total="$(count_lines "$entries")"

    if [ "$total" -eq 0 ]; then echo 'No check-ins in Devices.md yet.'; return; fi

    mine="$(awk -F'\t' -v me="$me" '$4 == me { print NR; exit }' <<< "$entries")"

    if [ -n "$mine" ]; then since=$((mine - 1)); elif [ "$total" -gt 5 ]; then since=5; else since=$total; fi

    if [ "$since" -eq 0 ]; then

        printf "Check-ins since the %s's last one: none\n" "${me:-this machine}"

    else

        if [ -n "$mine" ]; then printf "Check-ins since the %s's last one, newest first:\n" "$me"; else echo 'Recent check-ins, newest first:'; fi

        while IFS="$tab" read -r start end _
        do

            sed -n "${start},${end}p" "$devices" | tr -d '\r'

        done <<< "$(printf '%s\n' "$entries" | head -n "$since")"

    fi

    echo

    echo 'Newest sign-offs:'

    awk -F'\t' -v me="$me" -v machines="$(machine_names)" '
        !($4 in newest) { newest[$4] = NR; newest_stamp[$4] = $5 }

        $3 == 1 && !($4 in signed) { signed[$4] = NR; signed_stamp[$4] = $5 }

        END {

            count = split(machines, m, "|")

            for (i = 1; i <= count; i++) {

                name = m[i]

                if (!(name in newest)) { print "  " name ": no check-ins yet"; continue }

                line = "  " name ": " ((name in signed) ? signed_stamp[name] : "no sign-off on record")

                if (name == me) line = line " (this machine)"
                else if (!(name in signed)) line = line " (last check-in " newest_stamp[name] "), so it may have work that is not pushed"
                else if (newest[name] < signed[name]) line = line ", but it checked in after that (" newest_stamp[name] "), so it may have work that is not pushed"

                print line
            }
        }
    ' <<< "$entries"
}

insert_entries()
{
    # Puts new entries above the first dated entry ("- **YYYY-MM-DD") in a file, or at the end if it has none yet

    local file="$1"

    ENTRY="$(printf '%s' "$2" | tr -d '\r')" NL="$(line_ending "$file")" awk '
        function put(   count, part, i) {
            count = split(ENVIRON["ENTRY"], part, "\n")
            for (i = 1; i <= count; i++) printf "%s%s\n", part[i], ENVIRON["NL"]
            done = 1
        }

        { line = $0; sub(/\r$/, "", line) }

        !done && line ~ /^- \*\*[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9] / { put() }

        { print }

        END { if (!done) put() }
    ' "$file" > "$file.tmp" && mv "$file.tmp" "$file"
}

checkin()
{
    # Adds "- **YYYY-MM-DD HH:MM TZ · <route>** <text>" at the top of the check-in log

    local route="${1:-}" text me entry

    if [ -z "$route" ] || { [ $# -lt 2 ] && [ -t 0 ]; }; then

        echo 'Usage: bash System/brain.sh checkin "PC → Laptop and Mac." "What happened."  (or leave out the text and pipe it in)' >&2

        return 1

    fi

    if [ $# -ge 2 ]; then text="$2"; else text="$(cat)"; fi

    if [ -z "$text" ]; then echo 'Nothing to add: give the text, or pipe it in.' >&2; return 1; fi

    me="$(this_machine)"

    case "$route" in

        "$me "*)
            ;;

        *)
            echo "Heads-up: this machine is \"${me:-unknown}\", but the check-in starts with \"${route%% *}\"." >&2
            ;;

    esac

    entry="- **$(now) · $route** $text"

    insert_entries "$devices" "$entry"

    echo "Added to Devices.md: $(printf '%s\n' "$entry" | head -n 1 | cut -c1-120)"
}

rotate()
{
    # Keeps the log back to the oldest of the machines' newest sign-offs (as far back as any sign-on reads), and moves the rest into 04 Archive by month

    local entries total keep first last start end stamp month file archive nl work moved=0

    entries="$(log_entries)"

    total="$(count_lines "$entries")"

    keep="$(awk -F'\t' -v machines="$(machine_names)" '
        BEGIN { count = split(machines, m, "|"); for (i = 1; i <= count; i++) is_machine[m[i]] = 1 }

        ($4 in is_machine) && !($4 in newest) { newest[$4] = NR }

        ($4 in is_machine) && $3 == 1 && !($4 in signed) { signed[$4] = NR }

        END {

            last = 0

            for (name in newest) { anchor = (name in signed) ? signed[name] : newest[name]; if (anchor > last) last = anchor }

            print last
        }
    ' <<< "$entries")"

    keep="${keep:-0}"

    if [ "$keep" -eq 0 ] || [ "$keep" -ge "$total" ]; then echo 'Nothing to rotate: every check-in in the log is still needed.'; return; fi

    work="$(mktemp -d)"

    # Gather the old check-ins by month, newest first

    while IFS="$tab" read -r start end _ _ stamp
    do

        month="${stamp%% *}"

        month="${month%-*}"

        sed -n "${start},${end}p" "$devices" >> "$work/$month"

        moved=$((moved + 1))

    done <<< "$(printf '%s\n' "$entries" | sed -n "$((keep + 1)),\$p")"

    # Add each month's batch to the top of its archive note

    for file in "$work"/*
    do

        month="$(basename "$file")"

        archive="$archive_dir/Check-ins $month.md"

        if [ ! -f "$archive" ]; then

            mkdir -p "$archive_dir"

            nl="$(line_ending "$devices")"

            printf -- "---$nl\ntype: note$nl\ncreated: %s$nl\n---$nl\n**Check-ins from %s,** moved out of [[Devices]] once every machine had signed off past them. Newest first.$nl\n$nl\n" "$(date '+%Y-%m-%d')" "$month" > "$archive"

        fi

        insert_entries "$archive" "$(cat "$file")"

    done

    # Then take them out of Devices.md

    first="$(printf '%s\n' "$entries" | sed -n "$((keep + 1))p" | cut -f1)"

    last="$(printf '%s\n' "$entries" | tail -n 1 | cut -f2)"

    awk -v first="$first" -v last="$last" 'NR < first || NR > last' "$devices" > "$devices.tmp" && mv "$devices.tmp" "$devices"

    rm -rf "$work"

    echo "Moved $moved old check-ins into 04 Archive. Kept the newest $keep."
}


# Commands

sign_on()
{
    local me list

    me="$(this_machine)"

    printf 'Sign-on · %s · %s\n\n' "${me:-unknown machine}" "$(now)"

    printf 'Vault: %s\n' "$(pull_one "$vault")"

    each_repo pull_one 'up to date' 'up to date'

    echo

    if [ -z "$me" ]; then

        echo "This machine's user folder isn't in the machine table in Devices.md yet. If the table still has the example machines, offer \"Set me up\"; otherwise, ask the user before adding a column."

    else

        list="$(machine_list "$me")"

        printf "The %s's list in Devices.md:\n%s\n" "$me" "${list:-  (nothing open)}"

    fi

    echo

    report_checkins "$me"
}

status_all()
{
    local me

    me="$(this_machine)"

    printf 'Status · %s · %s\n\n' "${me:-unknown machine}" "$(now)"

    printf 'Vault: %s; %s\n' "$(pull_one "$vault")" "$(repo_state "$vault")"

    each_repo repo_state 'clean' 'clean and in sync'
}

usage()
{
    awk 'NR > 2 && /^#/ { sub(/^# ?/, ""); print; next } NR > 2 { exit }' "$0"
}

case "${1:-}" in

    sign-on)
        sign_on
        ;;

    status)
        status_all
        ;;

    todo)
        me="$(this_machine)"
        if [ -z "$me" ]; then echo "This machine isn't in the machine table in Devices.md yet."; exit 0; fi
        printf "The %s's list in Devices.md:\n" "$me"
        machine_list "$me"
        ;;

    checkin)
        shift
        checkin "$@"
        ;;

    rotate)
        rotate
        ;;

    *)
        usage
        ;;

esac
