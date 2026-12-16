
# Git Commands - Practical Reference

## Repository Management

| Command | Purpose |
|---|---|
| git init | Initialize repository |
| git clone URL | Clone remote repository |
| git status | Check repository status |
| git remote -v | View remote connections |

## Staging and Commits

| Command | Purpose |
|---|---|
| git add filename | Stage a specific file |
| git add . | Stage all changes in current directory |
| git commit -m "message" | Commit staged changes |
| git log --oneline | Display commit history |
| git diff | View unstaged changes |
| git diff --staged | View staged changes |

## Branch Management

| Command | Purpose |
|---|---|
| git branch | List local branches |
| git branch -a | List local and remote-tracking branches |
| git switch branch | Switch branches |
| git switch -c branch | Create and switch branch |
| git merge branch | Merge branch into current branch |

## Remote Operations

| Command | Purpose |
|---|---|
| git fetch | Retrieve remote updates |
| git pull | Fetch and integrate remote changes |
| git push | Upload local commits |
| git push -u origin branch | Push and set upstream |

## Stash and Recovery

| Command | Purpose |
|---|---|
| git stash push | Temporarily store changes |
| git stash list | List stored changes |
| git stash pop | Restore and remove stash |
| git restore filename | Restore unstaged file |
| git revert HEAD | Reverse latest commit |

## Repository Security

| Command | Purpose |
|---|---|
| git check-ignore -v filename | Verify ignore rules |
| git ls-files | List tracked files |

## GitHub Collaboration

- Feature branches
- Pull Requests
- Code reviews
- Merge operations
- Merge conflict resolution
