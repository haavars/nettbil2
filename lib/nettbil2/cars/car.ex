defmodule Nettbil2.Cars.Car do
  use Ecto.Schema
  import Ecto.Changeset

  schema "cars" do
    field :make, :string
    field :model, :string
    field :year, :integer
    field :mileage, :integer
    field :color, :string
    field :vin, :string
    field :description, :string
    field :image_url, :string
    field :condition, :string
    field :fuel_type, :string
    field :transmission, :string

    has_many :auctions, Nettbil2.Auctions.Auction

    timestamps()
  end

  @doc false
  def changeset(car, attrs) do
    car
    |> cast(attrs, [:make, :model, :year, :mileage, :color, :vin, :description, :image_url, :condition, :fuel_type, :transmission])
    |> validate_required([:make, :model, :year])
    |> validate_number(:year, greater_than: 1900, less_than_or_equal_to: 2025)
    |> validate_number(:mileage, greater_than_or_equal_to: 0)
    |> validate_inclusion(:condition, ["Excellent", "Good", "Fair", "Poor"])
    |> validate_inclusion(:fuel_type, ["Petrol", "Diesel", "Electric", "Hybrid"])
    |> validate_inclusion(:transmission, ["Manual", "Automatic"])
    |> unique_constraint(:vin)
  end
end
