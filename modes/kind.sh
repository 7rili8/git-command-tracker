# ================================
# 🌸 Kind Mode – Gentle Dev Companion
# ================================

git-stats() {
    today=$(_git_today)
    line=$(grep "^$today|" "$GIT_TRACK_FILE")

    get_val() {
        echo "$line" | sed -n "s/.*$1=\([0-9]*\).*/\1/p"
    }

    status=$(get_val status); status=${status:-0}
    commit=$(get_val commit); commit=${commit:-0}
    push=$(get_val push); push=${push:-0}

    echo "🌸 Your Git Activity Today"
    echo "-----------------------------"
    echo "Status checks : $status"
    echo "Commits       : $commit"
    echo "Pushes        : $push"
    echo ""

    # 🌱 Encouragement logic
    if [ "$commit" -gt 0 ]; then
        echo "✨ Nice! You made progress today."
    else
        echo "🌱 It's okay to take things slow. Every step counts."
    fi

    if [ "$push" -gt 0 ]; then
        echo "🚀 You shared your work — that's awesome!"
    fi

    if [ "$status" -gt 15 ]; then
        echo "💛 Looks like you're being careful. That's not a bad thing."
    fi

    if [ "$status" -lt 5 ]; then
        echo "🌼 Calm and steady. You're doing just fine."
    fi

    echo ""
}

git-score() {
    today=$(_git_today)
    line=$(grep "^$today|" "$GIT_TRACK_FILE")

    get_val() {
        echo "$line" | sed -n "s/.*$1=\([0-9]*\).*/\1/p"
    }

    commit=$(get_val commit); commit=${commit:-0}
    push=$(get_val push); push=${push:-0}

    echo "🌸 Gentle Productivity Reflection"
    echo "--------------------------------"

    if [ "$commit" -gt 3 ]; then
        echo "🌟 You had a very productive session today!"
    elif [ "$commit" -gt 0 ]; then
        echo "👍 You made meaningful progress today."
    else
        echo "🌱 Progress doesn't always mean commits. Keep going."
    fi

    if [ "$push" -gt 0 ]; then
        echo "🚀 Sharing your work is a big step forward."
    fi

    echo ""
}

git-welcome() {
    echo "🌸 Welcome back."
    echo "You're doing better than you think."
    echo ""
}