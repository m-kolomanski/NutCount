---
name: task-template
description: Format for NutCount task issues. Use when creating or rewriting a task.
---
# Task template

Title: a short outcome, such as "Catalogue page: add, edit and delete products".

    ## Goal
    One or two sentences on what the user or project gains.

    ## Requirements
    - Specific behaviour, taken from docs/PITCH.md

    ## Acceptance criteria
    - [ ] Something a reviewer can check

    ## Previous version
    Branch and file with the existing logic, what to keep and what not to copy. "None" if new.

    ## Dependencies
    Issue numbers, or "None".

    ## Out of scope
    What belongs to another task.

    ## Open questions
    Numbered, each with a recommended default. "None" if clear.

Keep a task to one PR. Split it if it mixes unrelated pages, or needs both a new data layer and a complex page.
