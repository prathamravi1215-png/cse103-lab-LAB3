
#!/bin/bash
# Script 5: Organise Files by Extension

set -euo pipefail

TARGET_DIR="${1:-$HOME/Downloads}"

if [[ ! -d "$TARGET_DIR" ]]; then
    echo "Error: Directory not found: $TARGET_DIR" >&2
    exit 1
fi

echo "Organising files in: $TARGET_DIR"

organised=0
skipped=0

for filepath in "$TARGET_DIR"/*; do
    [[ -f "$filepath" ]] || continue

    filename=$(basename "$filepath")

    if [[ "$filename" != *.* || "$filename" == .* ]]; then
        ((skipped+=1))
        continue
    fi

    ext="${filename##*.}"
    dest="$TARGET_DIR/$ext"

    mkdir -p "$dest"
    mv -- "$filepath" "$dest/"
    echo "Moved: $filename -> $ext/"
    ((organised+=1))
done

echo "Done! Organised: $organised | Skipped: $skipped"
