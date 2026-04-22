defmodule DummyDexterEx.MultiHead do
  @moduledoc """
  Not a bug — multiple heads of the same arity. This is the PR #39 scenario:
  without `definitionStyle=first`, the picker is the correct LSP behavior
  (per Jesse on the PR).
  """

  def fetch_user(%{id: id}), do: id
  def fetch_user(email) when is_binary(email), do: email
  def fetch_user(id) when is_integer(id), do: id
end
