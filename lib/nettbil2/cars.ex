defmodule Nettbil2.Cars do
  @moduledoc """
  The Cars context.
  """

  import Ecto.Query, warn: false
  alias Nettbil2.Repo

  alias Nettbil2.Cars.Car

  @doc """
  Returns the list of cars.
  """
  def list_cars do
    Repo.all(Car)
  end

  @doc """
  Gets a single car.
  """
  def get_car!(id), do: Repo.get!(Car, id)

  @doc """
  Gets a single car with auctions preloaded.
  """
  def get_car_with_auctions!(id) do
    Car
    |> Repo.get!(id)
    |> Repo.preload(:auctions)
  end

  @doc """
  Creates a car.
  """
  def create_car(attrs \\ %{}) do
    %Car{}
    |> Car.changeset(attrs)
    |> Repo.insert()
  end

  @doc """
  Updates a car.
  """
  def update_car(%Car{} = car, attrs) do
    car
    |> Car.changeset(attrs)
    |> Repo.update()
  end

  @doc """
  Deletes a car.
  """
  def delete_car(%Car{} = car) do
    Repo.delete(car)
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking car changes.
  """
  def change_car(%Car{} = car, attrs \\ %{}) do
    Car.changeset(car, attrs)
  end
end
