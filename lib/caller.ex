defmodule DummyDexterEx.Caller do
  @moduledoc """
  One callsite per scenario. Click goto-definition on each call and observe
  whether Zed jumps directly or opens the references picker.
  """

  alias DummyDexterEx.{Baseline, DelegateAndDef, MultiArity, MultiHead}

  def run do
    # Baseline — must jump directly.
    Baseline.hello()

    # Multi-arity bug — should jump to square/1 line, likely opens picker.
    MultiArity.square(3)

    # Multi-arity /2 call — should jump to square/2 line, likely opens picker.
    MultiArity.square(3, 2)

    # Delegate+def bug — should follow the delegate to Worker.call/1,
    # likely opens picker instead (delegate line vs def/2 line).
    DelegateAndDef.do_thing("hello")

    # Multi-head (not a bug) — picker is the expected default behavior.
    MultiHead.fetch_user("nick@example.com")
  end
end
