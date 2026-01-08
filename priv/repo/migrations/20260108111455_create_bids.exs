defmodule Nettbil2.Repo.Migrations.CreateBids do
  use Ecto.Migration

  def change do
    create table(:bids) do
      add :amount, :decimal, precision: 10, scale: 2, null: false
      add :auction_id, references(:auctions, on_delete: :delete_all), null: false
      add :user_id, references(:users, on_delete: :delete_all), null: false

      timestamps()
    end

    create index(:bids, [:auction_id])
    create index(:bids, [:user_id])
  end
end
