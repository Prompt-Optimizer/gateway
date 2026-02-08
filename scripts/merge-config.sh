#!/bin/bash

cd config 2>/dev/null || { echo "Error: config directory not found!"; exit 1; }

files=()
for dir in services routes plugins consumers; do
    [ -d "$dir" ] && files+=("$dir"/*.yml)
done

existing_files=()
for file in "${files[@]}"; do
    [ -f "$file" ] && existing_files+=("$file")
done

if [ ${#existing_files[@]} -gt 0 ]; then
    yq eval-all '. as $item ireduce ({}; . *+ $item)' "${existing_files[@]}" > kong.yml
    yq eval '._format_version = "3.0" | ._transform = true' -i kong.yml
    echo "Merged ${#existing_files[@]} files"
else
    yq -n '{_format_version: "3.0", _transform: true, services: [], routes: [], plugins: [], consumers: []}' > kong.yml
    echo "Created empty config"
fi