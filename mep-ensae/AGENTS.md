# Workspace: course on putting data science projects into production

This folder groups the repositories of one course (https://ensae-reproductibilite.github.io/website/). It is not a git repository itself: each subfolder is its own repository. Each repository may have its own `AGENTS.md`, which applies when working there.

## Repositories

| Path | Role |
|---|---|
| `website` | The course (Quarto site and slides, FR/EN) and the instructions of the running example. **The reference**: when in doubt about what a step must contain, the instructions here win. |
| `application-correction-admin` | Source of truth for the corrections. `src/appliN/` is the expected project state after step N, `gitops/appliN/` the expected Kubernetes manifests. `update-tags.sh` turns each folder into a tag. |
| `application` | The starting project (a single notebook, `dvf.ipynb`, flawed on purpose). `main` holds the starting point; the steps are **tags** (`appli1`, `appli2`...). |
| `application-deployment` | GitOps repository used from the later steps on. Almost empty on `main`: its content is in the tags. |
| `init-scripts-onyxia` | **Out of scope.** Technical init scripts for the container. Do not read or modify it for course work. |

## How they fit together

```
website (instructions) ──► application-correction-admin (src/, gitops/)
                                   │  update-tags.sh
                                   ▼
                   tags of application and application-deployment
                                   ▲
                 checkpoints in the website (students reset to appliN)
```

Chapters in `website` walk the student through steps `appli1`...`appliN`. The student can jump to the expected state of a step through a `checkpoint` shortcode, which checks out the matching tag.

## Rules across repositories

- **Ask before modifying a repository other than the one you were asked to work in**, even when the task seems to require it. Report what would need to change there.
- **Tags are generated, never edited by hand.** To change a checkpoint, change the folder in `application-correction-admin` and propagate it to the later steps.
- **Never run `update-tags.sh`, or create, move, delete or push a tag, without explicit approval.** The script deletes every local tag and force-pushes the new ones, which immediately changes what students get.
- **Keep instructions and corrections in sync.** A change to the instructions of a step usually requires a change to its correction, and the other way round. Report both sides, even if you only touch one.
- **Keep step names in sync** across the `_appliN.qmd` file, the `checkpoint` shortcodes, the folders in `application-correction-admin` and the tags. Renaming one means renaming all of them.
- **The steps form a chain.** Never introduce in step N a practice the course only teaches later, and never fix the starting project beyond what the current step asks: its flaws are the exercise.
