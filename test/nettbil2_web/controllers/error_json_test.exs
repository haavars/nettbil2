defmodule Nettbil2Web.ErrorJSONTest do
  use Nettbil2Web.ConnCase, async: true

  test "renders 404" do
    assert Nettbil2Web.ErrorJSON.render("404.json", %{}) == %{errors: %{detail: "Not Found"}}
  end

  test "renders 500" do
    assert Nettbil2Web.ErrorJSON.render("500.json", %{}) ==
             %{errors: %{detail: "Internal Server Error"}}
  end
end
