#!/usr/bin/env bash
# Issue-Driven Evaluator for SSD Week 8 Lab (Sorting & Merge Conflicts)

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"
STEP_FILE="$REPO_ROOT/.github/current_step.txt"
STEPS_DIR="$REPO_ROOT/.github/steps"
README_FILE="$REPO_ROOT/README.md"

cd "$REPO_ROOT"

git config user.name "github-actions[bot]"
git config user.email "github-actions[bot]@users.noreply.github.com"

CURRENT_STEP="0"
if [ -f "$STEP_FILE" ]; then
  CURRENT_STEP=$(cat "$STEP_FILE" | tr -d '[:space:]')
fi

BRANCH="${REF_NAME:-$(git rev-parse --abbrev-ref HEAD)}"

echo "============================================================"
echo "🤖 SSD Evaluator — Week 8 (Sorting & Merge Conflicts)"
echo "   Step: $CURRENT_STEP | Branch: $BRANCH"
echo "============================================================"

find_open_issue() {
  local query="$1"
  gh issue list --state open --search "$query in:title" --json number -q '.[0].number' 2>/dev/null || echo ""
}

ensure_issue_created() {
  local title="$1"
  local body_file="$2"
  local existing
  existing=$(gh issue list --state all --search "$title in:title" --json number -q '.[0].number' 2>/dev/null || echo "")
  if [ -z "$existing" ]; then
    gh issue create --title "$title" --body-file "$body_file"
  fi
}

ensure_teammate_branch() {
  if ! git show-ref --verify --quiet refs/remotes/origin/teammate/census-notes; then
    echo "🌿 Creating teammate/census-notes branch for the Issue #2 merge conflict exercise..."
    git checkout -b teammate/census-notes main
    cat <<'EOF' > TEAM_NOTES.md
# Census Team Collaboration Notes

## Sorting & Complexity Log
Status: Teammate added complexity notes (O(n log n) Timsort via Collections.sort).
EOF
    git add TEAM_NOTES.md
    git commit -m "docs: teammate adds O(n log n) Timsort complexity note"
    git push origin teammate/census-notes
    git checkout main
  fi
}

advance_on_main() {
  local next_step="$1"
  local next_readme="$2"
  local commit_msg="$3"

  echo "$next_step" > "$STEP_FILE"
  cp "$next_readme" "$README_FILE"
  git add "$README_FILE" "$STEP_FILE"
  git commit -m "$commit_msg [skip ci]"
  git push origin main
}

if [ "$CURRENT_STEP" = "0" ]; then
  git checkout main || true
  ensure_teammate_branch
  ensure_issue_created "[Task 1] Implement Census Collection & Counting" "$STEPS_DIR/issue-1.md"
  advance_on_main "1" "$STEPS_DIR/step-1.md" "🤖 [Issue Lab] Open Task 1"
  exit 0
fi

if [ "$CURRENT_STEP" = "1" ]; then
  ISSUE_NUM=$(find_open_issue "[Task 1]")
  if mvn -B test -Dtest=Step1CensusCountingTest; then
    if [ "$BRANCH" = "main" ]; then
      if [ -n "$ISSUE_NUM" ]; then
        gh issue comment "$ISSUE_NUM" --body "🎉 **Task 1 passed on \`main\`!** Closing Issue #$ISSUE_NUM and opening **Task 2**."
        gh issue close "$ISSUE_NUM"
      fi
      ensure_issue_created "[Task 2] Implement Comparator Sorting & Resolve Merge Conflict" "$STEPS_DIR/issue-2.md"
      advance_on_main "2" "$STEPS_DIR/step-2.md" "🤖 [Issue Lab] Close Task 1 and open Task 2"
    elif [ -n "$ISSUE_NUM" ]; then
      gh issue comment "$ISSUE_NUM" --body "✅ **Task 1 tests passed on \`$BRANCH\`!** Merge into \`main\` via PR to close this Issue."
    fi
  else
    [ -n "$ISSUE_NUM" ] && gh issue comment "$ISSUE_NUM" --body "❌ **Task 1 tests failed on \`$BRANCH\`.** Check \`Census.java\` counting methods."
    exit 1
  fi

elif [ "$CURRENT_STEP" = "2" ]; then
  ISSUE_NUM=$(find_open_issue "[Task 2]")
  if mvn -B test -Dtest=Step1CensusCountingTest,Step2SortingAndConflictTest; then
    if [ "$BRANCH" = "main" ]; then
      if [ -n "$ISSUE_NUM" ]; then
        gh issue comment "$ISSUE_NUM" --body "🎉 **Task 2 & Merge Conflict passed on \`main\`!** Closing Issue #$ISSUE_NUM and opening **Task 3**."
        gh issue close "$ISSUE_NUM"
      fi
      ensure_issue_created "[Task 3] End-to-End Driver & Full Suite Verification" "$STEPS_DIR/issue-3.md"
      advance_on_main "3" "$STEPS_DIR/step-3.md" "🤖 [Issue Lab] Close Task 2 and open Task 3"
    elif [ -n "$ISSUE_NUM" ]; then
      gh issue comment "$ISSUE_NUM" --body "✅ **Task 2 tests passed on \`$BRANCH\`!** Merge into \`main\` via PR to close this Issue."
    fi
  else
    [ -n "$ISSUE_NUM" ] && gh issue comment "$ISSUE_NUM" --body "❌ **Task 2 tests failed on \`$BRANCH\`.** Check \`sortOnAge()\`, \`sortOnHeight()\`, \`sortOnGender()\`, and ensure \`TEAM_NOTES.md\` has no leftover conflict markers and includes the teammate's Timsort note."
    exit 1
  fi

elif [ "$CURRENT_STEP" = "3" ]; then
  ISSUE_NUM=$(find_open_issue "[Task 3]")
  if mvn -B test; then
    if [ "$BRANCH" = "main" ]; then
      if [ -n "$ISSUE_NUM" ]; then
        gh issue comment "$ISSUE_NUM" --body "🏆 **All tests passed on \`main\`!** Week 8 Complete!"
        gh issue close "$ISSUE_NUM"
      fi
      advance_on_main "completed" "$STEPS_DIR/completed.md" "🤖 [Issue Lab] Complete Week 8 Lab"
    elif [ -n "$ISSUE_NUM" ]; then
      gh issue comment "$ISSUE_NUM" --body "✅ **Full suite passed on \`$BRANCH\`!** Merge into \`main\` to complete the lab."
    fi
  else
    [ -n "$ISSUE_NUM" ] && gh issue comment "$ISSUE_NUM" --body "❌ **Full test suite failed on \`$BRANCH\`.**"
    exit 1
  fi

else
  mvn -B test
fi
