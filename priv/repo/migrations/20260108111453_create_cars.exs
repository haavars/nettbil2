defmodule Nettbil2.Repo.Migrations.CreateCars do
  use Ecto.Migration

  def change do
    create table(:cars) do
      add :make, :string, null: false
      add :model, :string, null: false
      add :year, :integer, null: false
      add :mileage, :integer
      add :color, :string
      add :vin, :string
      add :description, :text
      add :image_url, :string
      add :condition, :string
      add :fuel_type, :string
      add :transmission, :string

      timestamps()
    end

    create unique_index(:cars, [:vin])
  end
end
