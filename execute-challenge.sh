#!/bin/bash
set -e

echo "==================================="
echo "Git Mastery Challenge"
echo "==================================="

cd ~/Desktop

git clone https://github.com/Partnrnetwork/git-mastery-challenge-template.git
cd git-mastery-challenge-template

git branch -a

git checkout conflict-simulator
git checkout dev
git checkout main

git remote rename origin instructor
git remote add origin https://github.com/Shankars57/git-solved-STU4204.git
git remote -v

git checkout main
git push -u origin main

echo ""
echo "CHECKPOINT 1"
git log --oneline --graph --all
read -p "Screenshot taken? Press enter..."

echo ""
echo "PHASE 2: First Merge"
git checkout main
git merge dev

echo ""
echo "Conflicts detected. Resolve manually then press enter."
git status
read -p "All conflicts resolved? Press enter..."

git commit -m "merge: Resolve all conflicts between main and dev branches

Conflicts resolved in 6 files:
- config/app-config.yaml: Combined production and development configurations
- config/database-config.json: Created separate profiles for each environment
- scripts/deploy.sh: Added multi-environment support with conditional logic
- scripts/monitor.js: Implemented environment-based configuration
- docs/architecture.md: Merged documentation covering both environments
- README.md: Combined feature lists and updated documentation

Resolution strategy: Maintained production stability while integrating development features as optional configurations."

git push origin main

echo ""
echo "CHECKPOINT 2"
git log --oneline --graph --all
read -p "Screenshot taken? Press enter..."

echo ""
echo "PHASE 3: Second Merge"
git checkout main
git merge conflict-simulator

echo ""
echo "More conflicts. Resolve manually then press enter."
git status
read -p "All conflicts resolved? Press enter..."

git commit -m "merge: Resolve conflicts between main and conflict-simulator

Integrated experimental features while maintaining production stability."

git push origin main

echo ""
echo "PHASE 4: Advanced Commands"

git fetch instructor
git diff main instructor/main || true

git checkout -b feature/new-feature
echo "// New feature" >> scripts/new-feature.js
git add scripts/new-feature.js
git stash push -m "WIP: New feature development"

git checkout main
echo "## FAQ" >> README.md
git add README.md
git commit -m "docs: Add FAQ section"
git push origin main

git checkout feature/new-feature
git stash pop
echo "// Feature complete" >> scripts/new-feature.js
git add scripts/new-feature.js
git commit -m "feat: Add new feature"
git push origin feature/new-feature

git checkout main
COMMIT_HASH=$(git log feature/new-feature --oneline -1 | awk '{print $1}')
git cherry-pick $COMMIT_HASH
git push origin main

git checkout -b feature/another-feature
echo "test" > test.txt
git add test.txt
git commit -m "feat: Add test feature"

git checkout main
echo "update" >> README.md
git add README.md
git commit -m "docs: Update README"
git push origin main

git checkout feature/another-feature
git rebase main
git push origin feature/another-feature --force

git checkout main
echo "BUG" >> scripts/deploy.sh
git add scripts/deploy.sh
git commit -m "Bad commit"
git revert HEAD --no-edit
git reset --soft HEAD~1
git reset --mixed HEAD~1

git checkout main
git tag -a v1.0.0 -m "Release 1.0.0: Resolved all conflicts"
git tag -a v1.1.0 -m "Release 1.1.0: Added all features"
git push origin --tags

echo ""
echo "CHECKPOINT 3"
git log --oneline --graph --all
read -p "Screenshot taken? Press enter..."

echo ""
echo "PHASE 5: Documentation"

git log --pretty=format:"- %h: %s (%an, %ar)" > CHANGELOG.md
git add CHANGELOG.md
git commit -m "docs: Add changelog"
git push origin main

git log --graph --oneline --all --decorate > git-graph.txt
git branch -a > branches.txt
git tag -l > tags.txt
git remote -v > remotes.txt

git add git-graph.txt branches.txt tags.txt remotes.txt
git commit -m "docs: Add final project artifacts"
git push origin main

echo ""
echo "==================================="
echo "Challenge Complete!"
echo "==================================="
