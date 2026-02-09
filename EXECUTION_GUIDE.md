# Git Mastery Challenge - Execution Guide

## Quick Start

### Step 1: Run the Script
```bash
cd ~/Desktop
bash execute-challenge.sh
```

### Step 2: Resolve Conflicts When Prompted

When script pauses for conflicts, do this for each file:

**For config/app-config.yaml:**
```bash
cp /path/to/downloaded/app-config.yaml config/app-config.yaml
git add config/app-config.yaml
```

**For config/database-config.json:**
```bash
cp /path/to/downloaded/database-config.json config/database-config.json
git add config/database-config.json
```

**For scripts/deploy.sh:**
```bash
cp /path/to/downloaded/deploy.sh scripts/deploy.sh
git add scripts/deploy.sh
```

**For scripts/monitor.js:**
```bash
cp /path/to/downloaded/monitor.js scripts/monitor.js
git add scripts/monitor.js
```

**For docs/architecture.md:**
```bash
cp /path/to/downloaded/architecture.md docs/architecture.md
git add docs/architecture.md
```

**For README.md:**
```bash
cp /path/to/downloaded/README.md README.md
git add README.md
```

### Step 3: Continue Script
After resolving all conflicts, press Enter in the script to continue.

### Step 4: Add GIT_JOURNEY.md
```bash
cp /path/to/downloaded/GIT_JOURNEY.md .
git add GIT_JOURNEY.md
git commit -m "docs: Add journey documentation"
git push origin main
```

## Manual Execution (Without Script)

```bash
cd ~/Desktop
git clone https://github.com/Partnrnetwork/git-mastery-challenge-template.git
cd git-mastery-challenge-template

git remote rename origin instructor
git remote add origin https://github.com/Shankars57/git-solved-STU4204.git
git push -u origin main

git merge dev
```

Resolve conflicts by copying the provided files, then:

```bash
git commit -m "merge: Resolve all conflicts between main and dev branches"
git push origin main

git merge conflict-simulator
```

Resolve conflicts again, then:

```bash
git commit -m "merge: Resolve conflicts between main and conflict-simulator"
git push origin main

git checkout -b feature/new-feature
echo "// New feature" >> scripts/new-feature.js
git add scripts/new-feature.js
git stash push -m "WIP"

git checkout main
echo "## FAQ" >> README.md
git add README.md
git commit -m "docs: Add FAQ"
git push origin main

git checkout feature/new-feature
git stash pop
echo "// Complete" >> scripts/new-feature.js
git add scripts/new-feature.js
git commit -m "feat: Add feature"
git push origin feature/new-feature

git checkout main
git cherry-pick <commit-hash>
git push origin main

git tag -a v1.0.0 -m "Release 1.0.0"
git tag -a v1.1.0 -m "Release 1.1.0"
git push origin --tags

git log --pretty=format:"- %h: %s (%an, %ar)" > CHANGELOG.md
git add CHANGELOG.md
git commit -m "docs: Add changelog"
git push origin main

git log --graph --oneline --all --decorate > git-graph.txt
git branch -a > branches.txt
git tag -l > tags.txt
git remote -v > remotes.txt

git add *.txt
git commit -m "docs: Add artifacts"
git push origin main
```

## Files Provided

- execute-challenge.sh - Main automation script
- app-config.yaml - Resolved conflict file
- database-config.json - Resolved conflict file
- deploy.sh - Resolved conflict file
- monitor.js - Resolved conflict file
- architecture.md - Resolved conflict file
- README.md - Resolved conflict file
- GIT_JOURNEY.md - Documentation template

## Repository
https://github.com/Shankars57/git-solved-STU4204
