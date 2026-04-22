defmodule DummyDexterEx.DelegateAndDef do
  @moduledoc """
  Bug #2: a module mixes `defdelegate` and `def` for the same name.
  A call to `do_thing/1` should follow the delegate to Worker.call/1, but
  LookupFollowDelegate only follows when *all* rows are delegates, so it
  returns both the defdelegate line and the def/2 line.
  """

  defdelegate do_thing(x), to: DummyDexterEx.Worker, as: :call

  # some long long comment
  # some long long comment
  # some long long comment
  # some long long comment
  # some long long comment
  # some long long comment
  # some long long comment
  # some long long comment
  # some long long comment
  # some long long comment
  # some long long comment
  # some long long comment
  # some long long comment
  # some long long comment
  # some long long comment
  # some long long comment
  # some long long comment
  # some long long comment
  # some long long comment
  # some long long comment
  # some long long comment
  # some long long comment
  # some long long comment
  # some long long comment
  # some long long comment
  # some long long comment
  # some long long comment
  # some long long comment
  # some long long comment
  # some long long comment

  def do_thing(x, y), do: {x, y}
end
