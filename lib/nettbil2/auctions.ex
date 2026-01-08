defmodule Nettbil2.Auctions do
  @moduledoc """
  The Auctions context.
  """

  import Ecto.Query, warn: false
  alias Nettbil2.Repo

  alias Nettbil2.Auctions.{Auction, Bid}

  @doc """
  Returns the list of auctions.
  """
  def list_auctions do
    Auction
    |> preload([:car, :bids])
    |> order_by([a], desc: a.inserted_at)
    |> Repo.all()
  end

  @doc """
  Returns the list of active auctions.
  """
  def list_active_auctions do
    now = DateTime.utc_now()

    Auction
    |> where([a], a.status == "active")
    |> where([a], a.start_time <= ^now)
    |> where([a], a.end_time > ^now)
    |> preload([:car, bids: [:user]])
    |> order_by([a], asc: a.end_time)
    |> Repo.all()
  end

  @doc """
  Gets a single auction.
  """
  def get_auction!(id) do
    Auction
    |> Repo.get!(id)
    |> Repo.preload([:car, bids: [:user]])
  end

  @doc """
  Creates an auction.
  """
  def create_auction(attrs \\ %{}) do
    %Auction{}
    |> Auction.changeset(attrs)
    |> Repo.insert()
  end

  @doc """
  Updates an auction.
  """
  def update_auction(%Auction{} = auction, attrs) do
    auction
    |> Auction.changeset(attrs)
    |> Repo.update()
  end

  @doc """
  Deletes an auction.
  """
  def delete_auction(%Auction{} = auction) do
    Repo.delete(auction)
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking auction changes.
  """
  def change_auction(%Auction{} = auction, attrs \\ %{}) do
    Auction.changeset(auction, attrs)
  end

  @doc """
  Places a bid on an auction.
  """
  def place_bid(auction_id, user_id, amount) do
    auction = get_auction!(auction_id)

    with :ok <- validate_auction_active(auction),
         :ok <- validate_bid_amount(auction, amount) do
      Repo.transaction(fn ->
        bid_attrs = %{
          amount: amount,
          auction_id: auction_id,
          user_id: user_id
        }

        case create_bid(bid_attrs) do
          {:ok, bid} ->
            update_auction(auction, %{current_price: amount})
            bid

          {:error, changeset} ->
            Repo.rollback(changeset)
        end
      end)
    end
  end

  defp validate_auction_active(auction) do
    now = DateTime.utc_now()

    cond do
      auction.status != "active" ->
        {:error, "Auction is not active"}

      DateTime.compare(now, auction.start_time) == :lt ->
        {:error, "Auction has not started yet"}

      DateTime.compare(now, auction.end_time) == :gt ->
        {:error, "Auction has ended"}

      true ->
        :ok
    end
  end

  defp validate_bid_amount(auction, amount) do
    current_price = auction.current_price || auction.starting_price

    if Decimal.compare(amount, current_price) == :gt do
      :ok
    else
      {:error, "Bid must be higher than current price"}
    end
  end

  @doc """
  Returns the list of bids for an auction.
  """
  def list_bids(auction_id) do
    Bid
    |> where([b], b.auction_id == ^auction_id)
    |> preload(:user)
    |> order_by([b], desc: b.inserted_at)
    |> Repo.all()
  end

  @doc """
  Creates a bid.
  """
  def create_bid(attrs \\ %{}) do
    %Bid{}
    |> Bid.changeset(attrs)
    |> Repo.insert()
  end

  @doc """
  Returns an `%Ecto.Changeset{}` for tracking bid changes.
  """
  def change_bid(%Bid{} = bid, attrs \\ %{}) do
    Bid.changeset(bid, attrs)
  end
end
