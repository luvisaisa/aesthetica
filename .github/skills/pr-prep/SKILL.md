---
name: pr-prep
description: prepare pull request with summary, test plan, and checklist
---

# PR Prep

Prepare a review-ready PR summary from the current branch.

## Steps

1. Determine the comparison base.
   - default to `origin/master`
   - honor an explicit base branch if the user provides one

2. Analyze the branch diff:
   ```bash
   git log {base}..HEAD --oneline
   git diff {base}..HEAD --stat
   ```

3. Run the smallest existing verification that matches the diff.
   - typical Python repo baseline:
     - `ruff check scripts/ tests/ src/`
     - `mypy scripts/ src/cw --ignore-missing-imports`
     - targeted `pytest`, expanding to broader tests only when needed
   - run frontend checks only if frontend files and frontend tooling are actually present

4. Summarize:
   - commits in scope
   - files changed
   - change type
   - user-visible impact
   - breaking changes or migrations
   - verification performed

5. Generate PR description:
   ```markdown
   ## Summary
   {Brief description of what this PR does}
   
   ## Changes
   - {Change 1}
   - {Change 2}
   
   ## Type
   - [ ] Feature
   - [ ] Bug fix
   - [ ] Refactor
   - [ ] Documentation
   - [ ] Tests
   
   ## Testing
   - {How it was tested}
   - {Test coverage}
   
   ## Breaking Changes
   {None / list of breaking changes}
   
   ## Screenshots
   {If applicable}
   
   ## Checklist
   - [ ] Tests pass
   - [ ] Types pass
   - [ ] Lint passes
   - [ ] Documentation updated
   ```

6. Report:
   ```
   [PR Prep] Complete

   Branch: {branch_name}
   Base: {base}
   Commits: {count}
   Files changed: {count}

   Verification: {status}

   PR Description:
   {generated description}
   ```
