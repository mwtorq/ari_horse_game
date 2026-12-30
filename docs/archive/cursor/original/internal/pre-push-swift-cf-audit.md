````markdown
---
cursor:
  subagentId: "bc-cae50465-4f3a-5725-8922-d53c11fb5cd5"
---

# Pre-push Swift / CF audit (mandatory)

Run on every commit that touches `*.swift` before `git push`. No exceptions after the third avoidable compile failure (CGImage `is` check, 46324019545).

## 1. Diff scope

```bash
git diff --name-only HEAD   # or against merge-base
git diff HEAD -- '*.swift' | rg '^\+' | rg -v '^\+\+\+' > /tmp/swift_added.txt
```

## 2. CF / CoreFoundation type rules

Fail the push if any **non-comment** added code line matches:

```bash
rg -n '^\+.*\b(is|as|as\?|as!) CG(Image|Color|Path|Context)\b' /tmp/swift_added.txt \
  | rg -v '^\+[0-9]*:\+\s*//'
```

- CF `is` checks always succeed at compile time (warning/error)
- Prefer unconditional assignment, or NSObject checks (`UIImage`, `UIColor`) only

Prefer:

- `is UIImage` / `as? UIColor` (NSObject) when a type branch is required
- Or **no type check** — assign the solid/fallback value unconditionally when that is the intended runtime behavior

## 3. Symbol ↔ declaration

For every new call / property / enum case in the added lines:

| Check | How |
|---|---|
| Type / enum / static member exists | Open declaring file; confirm exact spelling + access |
| Nested private types | Caller must be in same type / file |
| SceneKit API | Match Apple docs for deployment target (here iOS 17) |
| Overloads | Argument types match (Float vs CGFloat, SCNVector3, etc.) |

Do **not** invent APIs. If uncertain, find an existing in-repo call site of the same API and mirror it.

## 4. Expression checklist (touched lines only)

- [ ] No CF `is` / always-succeed casts
- [ ] No `as!` / `try!` unless already the file's established pattern
- [ ] New selectors / property names verified against declaration
- [ ] Comments match behavior (excluded streams, deferred handlers, etc.)
- [ ] Densify-off / early-return paths still invoke any deferred work that now waits on stream 100%

## 5. Record

Note in the commit body: `pre-push audit: CF casts clean; symbols verified: <list>`.
````
