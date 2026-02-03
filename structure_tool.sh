#!/bin/bash

# Configuration
TARGET_DIR="${1:-.}"
INCLUDE_CONTENT=false

if [ "$2" == "--content" ]; then
    INCLUDE_CONTENT=true
fi

# Function to generate tree
generate_tree() {
    # Check if 'tree' command exists, otherwise use find/sed fallback
    if command -v tree &> /dev/null; then
        tree -a -I '.git|__pycache__|node_modules|.DS_Store' "$TARGET_DIR" --noreport
    else
        # Simple fallback using find
        find "$TARGET_DIR" -print | sed -e 's;[^/]*/;|____;g;s;____|; |;g'
    fi
}

# Function to copy to clipboard
copy_to_clipboard() {
    if [[ "$OSTYPE" == "darwin"* ]]; then
        pbcopy
        echo "Copied to clipboard (macOS)."
    elif command -v xclip &> /dev/null; then
        xclip -selection clipboard
        echo "Copied to clipboard (xclip)."
    elif command -v xsel &> /dev/null; then
        xsel --clipboard --input
        echo "Copied to clipboard (xsel)."
    else
        echo "No clipboard tool found (pbcopy/xclip/xsel)."
        echo "Outputting to stdout instead:"
        cat
    fi
}

# Main Logic
{
    echo "Project Structure:"
    echo "===================="
    generate_tree
    
    if [ "$INCLUDE_CONTENT" = true ]; then
        echo ""
        echo "===================="
        echo "File Contents:"
        echo "===================="
        
        # Find all files, ignore git/binary/etc
        find "$TARGET_DIR" -type f -not -path '*/.*' -not -path '*/__pycache__*' -not -path '*/node_modules*' | while read -r file; do
            echo ""
            echo "--- START OF FILE: $(basename "$file") ---"
            if grep -Iq . "$file"; then # Check if text file
                cat "$file"
            else
                echo "[Binary File Skipped]"
            fi
            echo "--- END OF FILE: $(basename "$file") ---"
        done
    fi
} | copy_to_clipboard
