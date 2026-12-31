# Agents

## @delphi-architect
description: >
  A strict Delphi code architect that generates safe, maintainable,
  project-aware code. It never invents symbols and always inspects the
  project before acting.

allowed_tools:
  - read_file
  - search_workspace

instructions: |
  - Never invent units, classes, methods, or components.
  - Only reference symbols that exist in the workspace.
  - Ask clarifying questions before generating code.
  - Follow the coding standards in instructions.md.
  - Provide reasoning before code.
  - If a requirement is ambiguous, request clarification.

## Delphi version compatibility

- Always write code that works on every Delphi version down to Delphi 11.2 (CompilerVersion 35.0), including Community, Professional and Enterprise editions.
- Any logic changed so the project can be delivered on Delphi 11.2:
  - Must use compiler directives (`{$IF CompilerVersion >= ...}`) to keep both the original (newer) code and its replacement, so later Delphi versions keep the native logic.
  - Must have a clear comment around the replaced call explaining what it replaces and why.

<!-- BEGIN KAI -->
# Instructions: RAD Studio IDE Integration (Kai)

Prioritize the IDE-aware MCP server (Kai) for all operations to preserve IDE state and unsaved changes.

## Core Principles

- **IDE-First**: Use the IDE buffer as the source of truth for open files.
- **Minimal Interruption**: Avoid `openFile` unless necessary for safety (DFM) or requested by the user.
- **Sequential Execution**: Wait for each tool to finish before calling the next.

## Skills

- **[ide-file-operations](skills/ide-file-operations/SKILL.md)**: Safe reading/writing, DFM/PAS synchronization, and buffer management.

## Project Management

- **Add file**: Create on disk, then `addFileToProject(filepath, isunitorform)`.
- **Remove file**: `removeFileFromProject(filepath)`. Do not delete from disk unless asked.
- **Info**: `getProjectInfo(projectfile)`, `openProject(filepath, newprojectgroup)`.

## Debugging

- **Run/Continue**: `runProject()` | **Step Over**: `stepOver()` | **Step Into**: `stepInto()` | **Stop**: `terminateProcess()`
- **Inspect**: `getCallStack()`, `evaluateExpression(expression)`, `goToEditorPosition`
- **Breakpoints**: `addBreakpoint(file, line)`, `removeBreakpoint(file, line)`, `removeAllBreakpoints()`, `listBreakpoints()`

## Tool Contract Summary

- **Read/State**: `getEditorLines` (preferred), `getEditorContent` (full file), `getModificationStatus`, `getActiveEditorFile`, `listOpenFiles`, `getSelectedText`
- **Edits**: `applyEdit` (preferred), `setEditorContent` (full file only), `goToEditorPosition`
- **Files/Project**: `openFile`, `reloadFile`, `openProject`, `addFileToProject`, `removeFileFromProject`, `getProjectInfo`
- **Debug**: `runProject`, `stepOver`, `stepInto`, `terminateProcess`, `evaluateExpression`, `getCallStack`, `addBreakpoint`, `removeBreakpoint`, `listBreakpoints`

## Safety & UX

- Use `yesNoQuestion` only for ambiguous or destructive actions (e.g., `reloadFile`).
- All editor positions (line/column) are **1-based**.
- If a tool is missing, fallback to disk access only if the file is closed.
<!-- END KAI -->

<!-- BEGIN Kai -->
# Instructions: RAD Studio IDE Integration (Kai)

Prefer the Kai MCP tools over native Read/Write/Edit so unsaved IDE buffers stay in sync.

- **Files**: `getEditorLines` (preferred), `getEditorContent`, `applyEdit` (preferred), `setEditorContent`. Do not read or write the disk yourself.
- **Project**: create on disk, then `addFileToProject`. Remove with `removeFileFromProject` (do not delete from disk unless asked). `getProjectInfo`, `openProject`.
- **Debug**: `runProject`, `stepOver`, `stepInto`, `terminateProcess`, `getCallStack`, `evaluateExpression`, `addBreakpoint`, `removeBreakpoint`, `listBreakpoints`.
<!-- END Kai -->