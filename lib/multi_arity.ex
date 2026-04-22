defmodule DummyDexterEx.MultiArity do
  @moduledoc """
  Bug #1: two distinct arities of the same function name, each defined once.
  A call to `square/1` should jump to line 6, but Dexter returns both arities
  because LookupFunction doesn't filter by arity.
  """

  def square(x), do: x * x

  def square(x, factor), do: x * x * factor
end
