# dummy_dexter_ex

Minimal Elixir project to manually reproduce goto-definition duplicate-location
bugs in Dexter (issue #38, knoebber's follow-up).

Open this project in Zed with the Dexter LSP running. In `lib/caller.ex` each
line is an independent callsite labeled with the scenario it exercises. On each
call, trigger goto-definition (`g d` or ctrl+click). Observe whether Zed jumps
directly or opens the references picker.

## Scenarios

| Module | Expected direct jump? | Notes |
|---|---|---|
| `Baseline.hello/0` | yes | single def, single arity — control case |
| `MultiArity.square/1` | yes (buggy: opens picker) | two arities, call to `/1` should jump only to the `/1` line |
| `DelegateAndDef.do_thing/1` | yes (buggy: opens picker) | `defdelegate` + `def` of same name in same module |
| `MultiHead.fetch_user/1` | picker, by design | three same-arity heads — the PR #39 feature |

Enable `DEXTER_DEBUG=true` in Zed's LSP `initialization_options` (or as an env
var) to see `Definition: found N result(s)` lines in the LSP log, confirming
how many locations Dexter is returning for each click.
