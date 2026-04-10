# git-command-tracker
tracks the (common) git commands used, daily stats, keeps history, and roasts (gently) / uplifts you based on your habits and chosen mode.

Sections to Add
Project Overview
Features
Tracks common Git commands
Daily stats and weekly leaderboard
Productivity score (A–F)
Kind and Savage modes
Installation
Usage
Project Structure
Contributing
License

#mention source command to restart terminal, bash on mac compatibility
#User Terminal Startup
        │
        ▼
   ~/.bashrc  (Loader)
        │
        ▼
   core/core.sh  (Shared Engine)
        │
        ▼
   modes/kind.sh or modes/savage.sh  (UI Layer)