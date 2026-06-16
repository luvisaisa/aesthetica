# Execution Prompt Template

```text
Work in {working_directory} on {branch_or_checkout}.

Follow these source documents:
- {plan_doc_path}
- {supporting_doc_path}

Primary execution goal:
- {goal}

Non-negotiable rules:
1. {rule}
2. {rule}
3. When something is unknown, investigate or mark REQUIRES INSPECTION rather than guessing.

Implementation order:

Phase 1 - {phase name}
- {task}
- {task}

Phase 2 - {phase name}
- {task}
- {task}

Files expected to change:
- {path}
- {path}

Verification expectations:
- {validation step}
- {validation step}

Output format:
- lead with the main implementation result
- list files modified
- summarize key decisions
- mark unresolved items as REQUIRES INSPECTION
```
