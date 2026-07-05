defmodule ElixirReleaseTest do
  use ExUnit.Case
  doctest ElixirRelease

  test "greets the world" do
    assert ElixirRelease.hello() == :world
  end
end
