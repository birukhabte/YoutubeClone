#!/bin/bash

# Array of commit messages related to YouTube clone
commit_messages=(
    "Add video thumbnail hover effect"
    "Update video player controls styling"
    "Fix sidebar navigation responsiveness"
    "Improve search bar functionality"
    "Add video recommendations algorithm"
    "Update comment section layout"
    "Fix video playback issues"
    "Add like and dislike button animations"
    "Improve video grid layout"
    "Update channel page design"
    "Add video description toggle"
    "Fix mobile menu navigation"
    "Improve video loading performance"
    "Add subscription button functionality"
    "Update video card hover effects"
    "Fix comment sorting feature"
    "Add video quality selector"
    "Improve sidebar scroll behavior"
    "Update notification bell icon"
    "Fix video timestamp display"
    "Add share button modal"
    "Improve search suggestions"
    "Update video progress bar"
    "Fix autoplay functionality"
    "Add playlist creation feature"
    "Improve video metadata display"
    "Update trending page layout"
    "Fix video thumbnail loading"
    "Add dark mode toggle"
    "Improve channel avatar display"
)

# Array of files to modify
files=(
    "web-ui-clones-main/YouTube/public/assets/style.css"
    "web-ui-clones-main/YouTube/public/assets/script.js"
    "web-ui-clones-main/YouTube/public/index.html"
    "web-ui-clones-main/YouTube/src/style.css"
    "web-ui-clones-main/YouTube/README.md"
    "web-ui-clones-main/YouTube/public/assets/videos.json"
)

# Days and number of commits per day
declare -A day_commits
day_commits[21]=4
day_commits[23]=5
day_commits[24]=3
day_commits[26]=5
day_commits[29]=4
day_commits[30]=4

commit_count=0
max_commits=25

# Navigate to the git repository
cd "$(dirname "$0")"

for day in 21 23 24 26 29 30; do
    num_commits=${day_commits[$day]}
    
    for ((i=1; i<=num_commits; i++)); do
        if [ $commit_count -ge $max_commits ]; then
            echo "Reached maximum of $max_commits commits"
            exit 0
        fi
        
        # Random hour between 9 and 22
        hour=$((9 + RANDOM % 14))
        # Random minute
        minute=$((RANDOM % 60))
        
        # Format date
        commit_date="2024-12-${day} ${hour}:${minute}:00"
        
        # Select random file
        file_index=$((RANDOM % ${#files[@]}))
        selected_file="${files[$file_index]}"
        
        # Select random commit message
        msg_index=$((RANDOM % ${#commit_messages[@]}))
        commit_msg="${commit_messages[$msg_index]}"
        
        # Make a small change to the file
        echo "// Modified on $commit_date" >> "$selected_file"
        
        # Stage the file
        git add "$selected_file"
        
        # Create commit with backdated timestamp
        GIT_AUTHOR_DATE="$commit_date" GIT_COMMITTER_DATE="$commit_date" git commit -m "$commit_msg"
        
        commit_count=$((commit_count + 1))
        echo "Created commit $commit_count: $commit_msg (on $commit_date)"
        
        # Small delay to ensure different timestamps
        sleep 0.1
    done
done

echo "Successfully created $commit_count commits!"
