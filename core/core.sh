#!/usr/bin/env bash
# ================================
# Core Git Tracking Engine
# ================================

# Base directory for tracker data
GIT_TRACKER_HOME="${GIT_TRACKER_HOME:-$HOME/.git-command-tracker}"
GIT_TRACK_FILE="$GIT_TRACKER_HOME/.git_daily_stats"
GIT_MODE_FILE="$GIT_TRACKER_HOME/.git_mode"

# Ensure directory exists
mkdir -p "$GIT_TRACKER_HOME"

# Get today's date
_git_today() {
    date +"%Y-%m-%d"
}

# Initialize today's stats
_git_init_today() {
    local today
    today=$(_git_today)

    [ -f "$GIT_TRACK_FILE" ] || touch "$GIT_TRACK_FILE"

    if ! grep -q "^$today|" "$GIT_TRACK_FILE"; then
        echo "$today|status=0|fetch=0|pull=0|add=0|commit=0|push=0|checkout=0|merge=0|rebase=0|stash=0" >> "$GIT_TRACK_FILE"
    fi
}

# Extract value safely
_git_get_val() {
    local line="$1"
    local key="$2"
    local val
    val=$(echo "$line" | sed -n "s/.*$key=\([0-9]*\).*/\1/p")
    echo "${val:-0}"
}

# Update command count
_git_update_count() {
    local cmd="$1"
    local today tmpfile line
    today=$(_git_today)
    tmpfile=$(mktemp)

    while IFS= read -r line; do
        if [[ "$line" == "$today|"* ]]; then
            local status fetch pull add commit push checkout merge rebase stash

            status=$(_git_get_val "$line" status)
            fetch=$(_git_get_val "$line" fetch)
            pull=$(_git_get_val "$line" pull)
            add=$(_git_get_val "$line" add)
            commit=$(_git_get_val "$line" commit)
            push=$(_git_get_val "$line" push)
            checkout=$(_git_get_val "$line" checkout)
            merge=$(_git_get_val "$line" merge)
            rebase=$(_git_get_val "$line" rebase)
            stash=$(_git_get_val "$line" stash)

            eval "$cmd=\$(( $cmd + 1 ))"

            echo "$today|status=$status|fetch=$fetch|pull=$pull|add=$add|commit=$commit|push=$push|checkout=$checkout|merge=$merge|rebase=$rebase|stash=$stash" >> "$tmpfile"
        else
            echo "$line" >> "$tmpfile"
        fi
    done < "$GIT_TRACK_FILE"

    mv "$tmpfile" "$GIT_TRACK_FILE"
}

# Wrapper around the git command
git() {
    _git_init_today

    case "$1" in
        status|fetch|pull|add|commit|push|checkout|merge|rebase|stash)
            _git_update_count "$1"
            ;;
        switch)
            _git_update_count "checkout"
            ;;
    esac

    command git "$@"
}

# Mode management
git-mode-kind() {
    echo "kind" > "$GIT_MODE_FILE"
    echo "?? Switched to Kind Mode"
    source ~/.bashrc
}

git-mode-savage() {
    echo "savage" > "$GIT_MODE_FILE"
    echo "?? Switched to Savage Mode"
    source ~/.bashrc
}

git-mode() {
    cat "$GIT_MODE_FILE" 2>/dev/null || echo "savage"
}