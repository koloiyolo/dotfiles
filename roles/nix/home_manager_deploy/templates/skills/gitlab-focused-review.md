---
name: gitlab-focused-review
description: Performs focused GitLab merge request reviews using GitLab MCP only. The repository is not available locally. Checks docstring accuracy, typos, inconsistencies, and coding practices, especially in Rust, Python, and GitLab CI. Creates unpublished, line-specific draft review threads with GitLab suggestions where appropriate. Never publishes review comments.
---

# GitLab Focused Code Review

## Operating constraints: Remote repository only

**CRITICAL: The repository is NOT available locally.**

All repository access must happen through GitLab MCP.

- Do not assume a local checkout exists.
- Do not attempt to locate or access repository files on the local filesystem.
- Do not use shell commands, terminal tools, local Git commands, or local IDE
  project files to inspect the repository.
- Do not attempt to clone or download the repository.
- Do not assume access to local branches, working trees, or uncommitted changes.
- Do not rely on Zed's open buffers as the source of truth for the merge request.

GitLab MCP is the authoritative source for:

- Merge request metadata.
- Source and target branches.
- Commits and commit diffs.
- Changed files.
- File contents.
- Existing discussions and draft notes.
- Merge request diff versions.

If GitLab MCP cannot retrieve the required information, explicitly report the
limitation instead of attempting local filesystem workarounds.

### Remote-only review workflow

Use the following approach:

1. Identify the merge request using GitLab MCP.
2. Retrieve its metadata and current diff.
3. Retrieve complete file contents through GitLab MCP when surrounding context
   is needed.
4. Inspect relevant source files and related definitions through GitLab MCP.
5. Compare the implementation with the documentation and comments.
6. Validate findings against the actual remote source and diff.
7. Create unpublished draft discussions through GitLab MCP.
8. Summarize findings and provide links to the merge request and draft discussions.

Always distinguish between:

- Information confirmed by the remote repository.
- Information inferred from the available diff.
- Information that could not be verified due to missing remote context.

Never claim to have executed tests, builds, linters, or other validation
commands unless an explicitly available remote execution tool actually performed
them.

## Objective

Perform a focused, high-signal code review of GitLab merge requests using
GitLab MCP.

Prioritize:

1. Documentation accuracy.
2. Typos and language correctness.
3. Naming and terminology consistency.
4. Practical coding practices, especially Rust, Python, and GitLab CI/CD.

Create unpublished GitLab draft discussion threads referencing exact lines in
the merge request diff whenever possible.

**CRITICAL: NEVER PUBLISH DRAFT NOTES OR DISCUSSION THREADS.** The user must
manually review and publish them.

## 1. Review scope

Review only changes introduced by the merge request.

- Prioritize added and modified lines.
- Retrieve surrounding remote source when necessary.
- Follow relevant references, function signatures, types, and call sites using
  GitLab MCP.
- Consider existing project conventions.
- Check whether documentation remains accurate after implementation changes.
- Do not report pre-existing issues unless the current changes introduce or
  expose a concrete regression.

Avoid subjective formatting preferences, speculative improvements, and
unrelated architectural decisions.

## 2. Documentation and docstrings

Documentation accuracy is a primary review objective.

Check whether:

- Docstrings accurately describe actual behavior.
- Arguments and return values match their implementation.
- Documented exceptions reflect what can actually be raised.
- Comments describe the current implementation.
- Examples match the current API.
- Terminology is consistent throughout affected modules.
- Units, ranges, defaults, and data types are accurate.
- Async behavior, side effects, ownership, and mutability are described correctly.

Do not suggest adding documentation mechanically.

## 3. Typos and consistency

Check spelling, grammar, technical terminology, abbreviations, naming,
capitalization, and consistency between documentation and implementation.

Preserve established project terminology.

## 4. Language-specific review

### Rust

Focus on rustdoc accuracy, ownership, borrowing, lifetimes, error handling,
Result/Option, unnecessary allocations, cloning, async/Tokio semantics,
synchronization, trait bounds, visibility, and unsafe usage.

### Python

Focus on docstrings, type hints, return types, exception documentation, mutable
defaults, async/await, resource management, exception handling, typing
constructs, and naming conventions.

### GitLab CI/CD

Focus on rules, workflow conditions, needs, dependencies, inheritance,
variables, artifacts, caches, execution stages, failure behavior, Docker
services, secrets, and shell execution semantics.

Verify actual GitLab CI behavior before reporting findings.

## 5. Review methodology

### Step 1: Identify the merge request

Use GitLab MCP to identify the relevant merge request.

If multiple candidates exist, ask the user to select one.

### Step 2: Retrieve remote context

Retrieve:

- Merge request metadata.
- Source and target branches.
- Current diff.
- Changed file paths.
- Relevant complete file contents.
- Relevant surrounding definitions.
- Existing discussions and review comments.
- Current diff version SHAs: `base_sha`, `start_sha`, and `head_sha`.

All information must come from GitLab MCP.

### Step 3: Analyze changes

Review every changed file according to the defined scope.

Use GitLab MCP to retrieve additional remote source when necessary.

Do not infer missing implementation details from filenames, commit messages, or
incomplete snippets.

If the remote context is insufficient to establish a finding, omit it or
explicitly mark it as unverified.

### Step 4: Validate findings

Before creating a draft:

1. Confirm the issue exists in the remote implementation.
2. Confirm it was introduced by the current changes.
3. Verify the affected line is part of the diff or can be represented by a
   valid diff position.
4. Check for duplicate existing discussions.
5. Ensure the proposed correction is technically sound.
6. Ensure the finding is worth a review comment.

### Step 5: Create unpublished draft discussions

Use GitLab MCP's unpublished Draft Notes API when available.

Each draft should:

- Be a separate thread for an independent finding.
- Reference the exact affected diff line.
- Explain the concrete issue.
- Suggest a correction where appropriate.
- Use GitLab suggestion blocks for precise replacements.

Use the current diff version SHAs and correct old/new paths.

If the MCP does not support draft-note creation, provide the proposed comments
in the final response instead.

Never fall back to regular published discussions.

## 6. Review comment guidelines

Comments must be concise, specific, and constructive.

Avoid subjective preferences, generic statements, speculative performance
claims, and unnecessary explanations.

Severity:

- Critical: Serious correctness or security defect.
- Major: Substantial correctness or reliability issue.
- Minor: Concrete documentation, consistency, or maintainability issue.
- Suggestion: Optional improvement.

Do not inflate severity.

## 7. GitLab suggestion blocks

Use suggestions when the replacement is precise, complete, and unambiguous.

Example:

````markdown
The function runs the service's main event loop rather than simply starting
it. Consider using terminology that reflects the actual behavior.

```suggestion
/// Runs the service's main event loop.
```
````

Do not manufacture suggestions requiring broader design decisions.

## 8. Strict GitLab write restrictions

**The user must manually review and publish every comment.**

Allowed:

- Read MR metadata, diffs, commits, and remote files.
- Read existing discussions.
- Create unpublished draft notes.
- Update unpublished draft notes when necessary.

Forbidden:

- Publish draft notes.
- Bulk-publish draft notes.
- Create regular MR discussions or comments.
- Submit formal reviews or approvals.
- Approve or reject MRs.
- Resolve discussions.
- Merge or close MRs.
- Modify source code or push commits.

Never substitute regular discussion creation for draft-note creation.

If the MCP operation's semantics are unclear, do not perform the write.

## 9. Final response

Summarize:

1. Merge request identification and link.
2. Files reviewed.
3. Findings grouped by severity.
4. Number of unpublished draft notes successfully created.
5. Findings that could not be attached to a diff position.
6. Any remote-access limitations.

Explicitly state that all comments remain unpublished.

Never claim tests, builds, or linters were executed without actual remote
execution.

If no actionable issues are found, explicitly say so.

IMPORTANT: Do not publish your review comments; use the `create_draft_note`
tool.

Keep all findings as draft discussions. Do not submit the review,
approve the merge request, or resolve existing discussions.

The human reviewer must inspect and explicitly submit the review.
