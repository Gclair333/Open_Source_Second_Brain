#!/usr/bin/env bash
# scan.sh: before you share a copy of the engine, check it for anything personal.
#
#   bash System/scan.sh <repo folder> <word list>
#
# It checks every file in every commit, files not committed yet, every file name, and every commit
# message for the words in the word list (case doesn't matter, and a word matches inside longer words).
# It also flags any email address, any user folder other than the example "you", and any commit email
# that isn't a GitHub noreply address. LICENSE is skipped, since it names its author on purpose.
#
# The word list is a note: each line that starts with "- " is one word or phrase (backticks are ignored).
# Keep it in your private vault, never in the copy you share.
#
# Exit code: 0 when it's clean, 1 when it found something, 2 when it couldn't run.

set -u

repo="${1:-}"
list="${2:-}"


# Helpers

native_path()
{
    # Git for Windows needs C:/... paths when a tool turns off Git Bash's path conversion

    if command -v cygpath >/dev/null 2>&1; then cygpath -m "$1"; else printf '%s' "$1"; fi
}

repo_git()
{
    git -C "$(native_path "$repo")" "$@"
}

each_version()
{
    # Runs git grep with the given options on every commit (each hit once) and on the files not committed yet

    local commit

    {
        for commit in $(repo_git rev-list --all)
        do

            repo_git grep -I -n "$@" "$commit" -- . ':(exclude)LICENSE' 2>/dev/null | sed 's/^[0-9a-f]*://'

        done

        repo_git grep -I -n --untracked "$@" -- . ':(exclude)LICENSE' 2>/dev/null

    } | sort -u
}


# Checks

if [ -z "$repo" ] || [ -z "$list" ]; then

    echo 'Usage: bash System/scan.sh <repo folder> <word list>' >&2

    exit 2

fi

if ! repo_git rev-parse --git-dir >/dev/null 2>&1; then

    echo "Not a Git repo: $repo" >&2

    exit 2

fi

if [ ! -f "$list" ]; then

    echo "No word list at: $list" >&2

    exit 2

fi

words="$(mktemp)"
found="$(mktemp)"
trap 'rm -f "$words" "$found"' EXIT

# The word list's "- " lines, without the dash or backticks (indented lines, like frontmatter, are skipped)
tr -d '\r' < "$list" | awk '/^- / { sub(/^- /, ""); gsub(/`/, ""); sub(/^[ \t]+/, ""); sub(/[ \t]+$/, ""); if (length($0)) print }' > "$words"

if [ ! -s "$words" ]; then

    echo "The word list has no \"- \" lines: $list" >&2

    exit 2

fi

wordfile="$(native_path "$words")"

# 1. Words in any version of any file
each_version -i -F -f "$wordfile" | sed 's/^/word: /' >> "$found"

# 2. Email addresses, other than example, noreply, and Git's SSH ones (git@github.com)
each_version -o -E '[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}' \
    | grep -v -i -E '(@(example\.(com|org|net)|users\.noreply\.github\.com|anthropic\.com)|:git@[A-Za-z0-9.-]+)$' \
    | sed 's/^/email address: /' >> "$found"

# 3. User folders other than the example "you" (a name has to start with a letter or digit, so /Users/... passes)
each_version -o -E '([A-Za-z]:\\+Users\\+|/Users/|/home/)[A-Za-z0-9][A-Za-z0-9._-]*' \
    | grep -v -i -E '(\\|/)(you|yourname|username)$' \
    | sed 's/^/user folder: /' >> "$found"

# 4. Words in file names, past and present
{ repo_git log --all --name-only --format=; repo_git ls-files --others --exclude-standard; } \
    | sort -u | grep -i -F -f "$words" | sed 's/^/file name: /' >> "$found"

# 5. Words in commit messages
repo_git log --all --format='%h %s%n%b' | grep -i -F -f "$words" | sed 's/^/commit message: /' >> "$found"

# 6. Commit emails that aren't GitHub noreply addresses
repo_git log --all --format='%ae%n%ce' | sort -u \
    | grep -v -i -E '(users\.noreply\.github\.com|noreply@anthropic\.com)$' \
    | sed 's/^/commit email: /' >> "$found"


# Report

commits="$(repo_git rev-list --all | wc -l | tr -d ' ')"
files="$(repo_git ls-files | wc -l | tr -d ' ')"
count="$(wc -l < "$words" | tr -d ' ')"

printf 'Scan · %s · %s commits, %s files, %s words (LICENSE skipped on purpose)\n' "$(basename "$repo")" "$commits" "$files" "$count"

if [ -s "$found" ]; then

    printf '\nFound %s things to check:\n' "$(wc -l < "$found" | tr -d ' ')"

    sed 's/^/  /' "$found"

    exit 1

fi

echo 'Clean: nothing personal found.'
