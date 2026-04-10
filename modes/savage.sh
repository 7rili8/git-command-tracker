# ================================
# Git Chaos Tracker 😄
# ================================

# GIT_TRACK_FILE="$HOME/.git_daily_stats"

# _git_today() {
#     date +"%Y-%m-%d"
# }

# _git_init_today() {
#     today=$(_git_today)

#     if [ ! -f "$GIT_TRACK_FILE" ]; then
#         touch "$GIT_TRACK_FILE"
#     fi

#     if ! grep -q "^$today|" "$GIT_TRACK_FILE"; then
#         echo "$today|status=0|fetch=0|pull=0|add=0|commit=0|push=0|checkout=0|merge=0|rebase=0|stash=0" >> "$GIT_TRACK_FILE"
#     fi
# }

# _git_update_count() {
#     cmd=$1
#     today=$(_git_today)
#     tmpfile=$(mktemp)

#     while IFS= read -r line; do
#         if [[ "$line" == "$today|"* ]]; then

#             # Extract all values
#             for key in status fetch pull add commit push checkout merge rebase stash; do
#                 eval "$key=$(echo "$line" | sed -n "s/.*$key=\([0-9]*\).*/\1/p")"
#             done

#             # Increment correct one
#             eval "$cmd=\$(( $cmd + 1 ))"

#             echo "$today|status=$status|fetch=$fetch|pull=$pull|add=$add|commit=$commit|push=$push|checkout=$checkout|merge=$merge|rebase=$rebase|stash=$stash" >> "$tmpfile"
#         else
#             echo "$line" >> "$tmpfile"
#         fi
#     done < "$GIT_TRACK_FILE"

#     mv "$tmpfile" "$GIT_TRACK_FILE"
# }

# ================================
# Funny Daily Stats 😄
# ================================
git-stats() {
    today=$(_git_today)
    line=$(grep "^$today|" "$GIT_TRACK_FILE")

    # Extract safely with defaults
    get_val() {
        echo "$line" | sed -n "s/.*$1=\([0-9]*\).*/\1/p"
    }

    status=$(get_val status); status=${status:-0}
    fetch=$(get_val fetch); fetch=${fetch:-0}
    pull=$(get_val pull); pull=${pull:-0}
    add=$(get_val add); add=${add:-0}
    commit=$(get_val commit); commit=${commit:-0}
    push=$(get_val push); push=${push:-0}
    checkout=$(get_val checkout); checkout=${checkout:-0}
    merge=$(get_val merge); merge=${merge:-0}
    rebase=$(get_val rebase); rebase=${rebase:-0}
    stash=$(get_val stash); stash=${stash:-0}

    echo "📊 Git Stats for $today"
    echo "-----------------------------"
    echo "status  : $status"
    echo "fetch   : $fetch"
    echo "pull    : $pull"
    echo "add     : $add"
    echo "commit  : $commit"
    echo "push    : $push"
    echo ""

    # 🧠 Panic detection
    if [ "$status" -gt 30 ]; then
        echo "🚨 PANIC MODE DETECTED"
    elif [ "$status" -gt 15 ]; then
        echo "😰 Anxiety level rising..."
    fi

    # 😂 More scenarios
    if [ "$status" -lt 5 ] && [ "$commit" -eq 0 ]; then
        echo "😴 You opened VS Code just to exist."
    fi

    if [ "$commit" -gt 3 ]; then
        echo "🔥 Commit machine activated."
    fi

    if [ "$push" -eq 0 ] && [ "$commit" -gt 0 ]; then
        echo "📦 All work, no push. Classic."
    fi

    if [ "$stash" -gt 3 ]; then
        echo "🧳 Problems successfully postponed."
    fi

    echo ""
}

# ================================
# 🎓 Productivity Score (A–F)
# ================================
git-score() {
    today=$(_git_today)
    line=$(grep "^$today|" "$GIT_TRACK_FILE")

    # Safe extractor
    get_val() {
        echo "$line" | sed -n "s/.*$1=\([0-9]*\).*/\1/p"
    }

    status=$(get_val status); status=${status:-0}
    fetch=$(get_val fetch); fetch=${fetch:-0}
    pull=$(get_val pull); pull=${pull:-0}
    add=$(get_val add); add=${add:-0}
    commit=$(get_val commit); commit=${commit:-0}
    push=$(get_val push); push=${push:-0}
    checkout=$(get_val checkout); checkout=${checkout:-0}
    merge=$(get_val merge); merge=${merge:-0}
    rebase=$(get_val rebase); rebase=${rebase:-0}
    stash=$(get_val stash); stash=${stash:-0}

    score=100

    # 🚨 Panic penalty
    if [ "$status" -gt 30 ]; then score=$((score - 40))
    elif [ "$status" -gt 20 ]; then score=$((score - 25))
    elif [ "$status" -gt 10 ]; then score=$((score - 10))
    fi

    # ❌ No commits or pushes
    if [ "$commit" -eq 0 ]; then score=$((score - 20)); fi
    if [ "$push" -eq 0 ]; then score=$((score - 10)); fi

    # ✅ Productivity boosts
    if [ "$commit" -ge 2 ]; then score=$((score + 15)); fi
    if [ "$push" -ge 1 ]; then score=$((score + 10)); fi
    if [ "$add" -ge 3 ]; then score=$((score + 5)); fi

    # 🧠 Advanced work bonus
    if [ "$rebase" -ge 1 ] || [ "$merge" -ge 1 ]; then
        score=$((score + 5))
    fi

    # Clamp
    [ "$score" -gt 100 ] && score=100
    [ "$score" -lt 0 ] && score=0

    # Grade
    if [ "$score" -ge 90 ]; then grade="A 😎 Elite Dev"
    elif [ "$score" -ge 75 ]; then grade="B 🙂 Solid Work"
    elif [ "$score" -ge 60 ]; then grade="C 😐 Getting There"
    elif [ "$score" -ge 40 ]; then grade="D 😬 Bit Messy"
    else grade="F 💀 Chaos Engineer"
    fi

    echo "🎓 Productivity Score for $today"
    echo "--------------------------------"
    echo "Score : $score / 100"
    echo "Grade : $grade"
    echo ""

    # 😂 Smarter commentary
    if [ "$commit" -eq 0 ]; then
        echo "🫠 You touched code but didn’t commit? Bold strategy."
    elif [ "$push" -eq 0 ]; then
        echo "📦 Local hero. Remote repo has no idea you exist."
    elif [ "$status" -gt 20 ]; then
        echo "😵 You spent more time checking than doing."
    elif [ "$commit" -gt 3 ] && [ "$push" -gt 1 ]; then
        echo "🔥 Shipping code like a machine."
    else
        echo "🙂 Decent dev energy today."
    fi
}

# ================================
# 📊 Weekly Leaderboard 😎
# ================================
git-weekly() {
    echo "🏆 Weekly Git Leaderboard (You vs You)"
    echo "--------------------------------------"

    tail -n 7 "$GIT_TRACK_FILE" | while IFS= read -r line; do
        date=$(echo "$line" | cut -d'|' -f1)
        status=$(echo "$line" | sed -n 's/.*status=\([0-9]*\).*/\1/p')

        bar=$(printf "%${status}s" | tr ' ' '#')

        printf "%s | %3s %s\n" "$date" "$status" "$bar"
    done

    echo ""
    echo "💡 More # = more overthinking"
}

# ================================
# 🎭 Terminal Welcome Message
# ================================
git-welcome() {
    today=$(_git_today)
    line=$(grep "^$today|" "$GIT_TRACK_FILE" 2>/dev/null)

    if [ -z "$line" ]; then
        echo "🧘 Fresh day, fresh bugs."
        return
    fi

    status=$(echo "$line" | sed -n 's/.*status=\([0-9]*\).*/\1/p')
    yesterday=$(date -d "yesterday" +"%Y-%m-%d" 2>/dev/null)
    yline=$(grep "^$yesterday|" "$GIT_TRACK_FILE" 2>/dev/null)

    if [ -n "$yline" ]; then
        y_status=$(echo "$yline" | sed -n 's/.*status=\([0-9]*\).*/\1/p')
        y_status=${y_status:-0}

        if [ "$y_status" -gt 25 ]; then
            echo "😬 Yesterday you checked git status $y_status times."
            echo "We need to talk."
        elif [ "$y_status" -gt 10 ]; then
            echo "🙂 Yesterday was... moderately chaotic."
        else
            echo "😌 Yesterday was calm. Suspicious."
        fi
    fi
    
    if [ "$status" -gt 20 ]; then
        echo "😬 Back again? Yesterday was intense..."
    elif [ "$status" -gt 5 ]; then
        echo "🙂 Ready to continue your masterpiece?"
    else
        echo "😴 Light work yesterday. Let's pretend today will be productive."
    fi
}

# Run welcome on terminal start
# _git_init_today
# git-welcome

# ================================
# Wrap git command
# # ================================
# git() {
#     _git_init_today

#     case "$1" in
#         status|fetch|pull|add|commit|push|checkout|merge|rebase|stash)
#             _git_update_count "$1"
#             ;;
#         switch)
#             _git_update_count "checkout"
#             ;;
#     esac

#     command git "$@"
# }

# # Aliases (optional but fun)
# alias gs='git status'
# alias gf='git fetch'
# alias gp='git pull'
# alias gstats='git-stats'
# alias gweek='git-weekly'
# alias gscore='git-score'