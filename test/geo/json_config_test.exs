defmodule Geo.JSON.ConfigTest do
  # Changes the :geo application environment, so it can't run alongside other tests
  use ExUnit.Case, async: false

  @crs %{"type" => "name", "properties" => %{"name" => "EPSG:4326"}}

  setup do
    Application.put_env(:geo, :rfc7946, true)
    on_exit(fn -> Application.delete_env(:geo, :rfc7946) end)
  end

  test "config :geo, rfc7946: true omits crs by default" do
    geom = %Geo.Point{coordinates: {100.0, 0.0}, srid: 4326}

    assert(Geo.JSON.encode!(geom) == %{"type" => "Point", "coordinates" => [100.0, 0.0]})
  end

  test "rfc7946: false overrides the config" do
    geom = %Geo.Point{coordinates: {100.0, 0.0}, srid: 4326}

    assert(
      Geo.JSON.encode!(geom, rfc7946: false) == %{
        "type" => "Point",
        "coordinates" => [100.0, 0.0],
        "crs" => @crs
      }
    )
  end
end
