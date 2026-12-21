---
type: regex
target: {source: file, path: os/summaries/2026-12-14.md}
pattern: '\w+\.(md|json|ya?ml)\b|\bos/|\|\s*(Missed|Partial|OK)\s*\||\b(Missed|Partial):'
match: not_contains
---
