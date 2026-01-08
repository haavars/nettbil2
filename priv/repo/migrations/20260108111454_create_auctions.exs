defmodule Nettbil2.Repo.Migrations.CreateAuctions do
  use Ecto.Migration

  def change do
    create table(:auctions) do
      add :title, :string, null: false
      add :description, :text
      add :starting_price, :decimal, precision: 10, scale: 2, null: false
      add :current_price, :decimal, precision: 10, scale: 2
      add :reserve_price, :decimal, precision: 10, scale: 2
      add :start_time, :utc_datetime, null: false
      add :end_time, :utc_datetime, null: false
      add :status, :string, default: "scheduled", null: false
      add :car_id, references(:cars, on_delete: :delete_all), null: false

      timestamps()
    end

    create index(:auctions, [:car_id])
    create index(:auctions, [:status])
    create index(:auctions, [:start_time])
    create index(:auctions, [:end_time])
  end
end
