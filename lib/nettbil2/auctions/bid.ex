defmodule Nettbil2.Auctions.Bid do
  use Ecto.Schema
  import Ecto.Changeset

  schema "bids" do
    field :amount, :decimal

    belongs_to :auction, Nettbil2.Auctions.Auction
    belongs_to :user, Nettbil2.Accounts.User

    timestamps()
  end

  @doc false
  def changeset(bid, attrs) do
    bid
    |> cast(attrs, [:amount, :auction_id, :user_id])
    |> validate_required([:amount, :auction_id, :user_id])
    |> validate_number(:amount, greater_than: 0)
    |> foreign_key_constraint(:auction_id)
    |> foreign_key_constraint(:user_id)
  end
end
