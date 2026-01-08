defmodule Nettbil2Web.PageController do
  use Nettbil2Web, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
