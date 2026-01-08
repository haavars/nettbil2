defmodule Nettbil2.Repo do
  use Ecto.Repo,
    otp_app: :nettbil2,
    adapter: Ecto.Adapters.Postgres
end
