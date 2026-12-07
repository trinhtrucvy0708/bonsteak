#!/bin/bash
# Dang web bonsteak.com len GitHub Pages (mien phi). Chay: ./deploy.sh "ghi chu thay doi"
set -e
cd "$(dirname "$0")"
git add -A
git commit -q -m "${1:-Cap nhat website}" || echo "Khong co thay doi moi, chi day len cac ban da luu"
A=$(printf 'x-access-token:%s' "$(cat ~/.github-bonsteak-token)" | base64)
git -c http.extraHeader="Authorization: Basic $A" push -q origin main
echo "Da dang len https://bonsteak.com (doi khoang 1 phut de cap nhat)"
