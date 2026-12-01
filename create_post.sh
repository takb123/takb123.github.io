#!/usr/bin/env bash

title="$*"
slug=$(echo "$title" | tr '[:upper:]' '[:lower:]' | sed 's/ /-/g')
date=$(date +%Y-%m-%d)
timestamp=$(date +"%Y-%m-%d %H:%M:%S %z")

file="_posts/${date}-${slug}.md"

cat > "$file" <<EOF
---
layout: post
title: "$title"
date: $timestamp
categories:
---

EOF

echo "Created $file"