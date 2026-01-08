defmodule Nettbil2.Auctions.Auction do
  use Ecto.Schema
  import Ecto.Changeset

  schema "auctions" do
    field :title, :string
    field :description, :string
    field :starting_price, :decimal
    field :current_price, :decimal
    field :reserve_price, :decimal
    field :start_time, :utc_datetime
    field :end_time, :utc_datetime
    field :status, :string, default: "scheduled"

    belongs_to :car, Nettbil2.Cars.Car
    has_many :bids, Nettbil2.Auctions.Bid

    timestamps()
  end

  @doc false
  def changeset(auction, attrs) do
    auction
    |> cast(attrs, [:title, :description, :starting_price, :current_price, :reserve_price, :start_time, :end_time, :status, :car_id])
    |> validate_required([:title, :starting_price, :start_time, :end_time, :car_id])
    |> validate_number(:starting_price, greater_than: 0)
    |> validate_number(:current_price, greater_than_or_equal_to: 0)
    |> validate_number(:reserve_price, greater_than: 0)
    |> validate_inclusion(:status, ["scheduled", "active", "ended", "cancelled"])
    |> foreign_key_constraint(:car_id)
    |> validate_end_time_after_start_time()
  end

  defp validate_end_time_after_start_time(changeset) do
    start_time = get_field(changeset, :start_time)
    end_time = get_field(changeset, :end_time)

    if start_time && end_time && DateTime.compare(end_time, start_time) != :gt do
      add_error(changeset, :end_time, "must be after start time")
    else
      changeset
    end
  end
end
