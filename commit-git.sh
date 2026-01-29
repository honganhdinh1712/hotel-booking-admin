#!/bin/bash

# ======= Show commit type list =======
echo "Select commit type:"
echo "1) feat     - add a new feature"
echo "2) fix      - fix a bug"
echo "3) refactor - refactor code (no bug fix / no feature)"
echo "4) docs     - add or update documentation"
echo "5) chore    - small changes not related to code logic"
echo "6) style    - UI/CSS/style changes, no logic impact"
echo "7) perf     - performance improvement"
echo "8) vendor   - update dependencies/packages"

# ======= Choose commit type =======
read -p "Enter number (1-8): " choice
case $choice in
  1) type="feat" ;;
  2) type="fix" ;;
  3) type="refactor" ;;
  4) type="docs" ;;
  5) type="chore" ;;
  6) type="style" ;;
  7) type="perf" ;;
  8) type="vendor" ;;
  *) echo "Invalid choice!"; exit 1 ;;
esac

# ======= Get current date =======
date=$(date +'%Y-%m-%d')

# ======= Optional scope =======
read -p "Enter scope (leave empty if none): " scope
if [ -n "$scope" ]; then
  scope="($scope)"
fi

# ======= Commit description =======
while true; do
  read -p "Enter short description (≤72 characters): " description
  if [ ${#description} -le 72 ]; then
    break
  else
    echo "❌ Description too long (${#description} chars). Please re-enter!"
  fi
done

# ======= Optional body =======
echo "Enter commit body (press Enter to skip). Finish input with Ctrl+D:"
body=$(</dev/stdin)

# ======= Optional footer =======
read -p "Enter footer (optional, e.g. Closes #123): " footer

# ======= Build commit message =======
message="$type$scope[$date]: $description"

# ======= Git add & commit =======
git add .

cmd="git commit -m \"$message\""
[ -n "$body" ] && cmd="$cmd -m \"$body\""
[ -n "$footer" ] && cmd="$cmd -m \"$footer\""
cmd="$cmd --trailer \"Signed-off-by: honganhdinh1712 <honganhdinh1712@gmail.com>\""

eval $cmd
