defmodule Nettbil2Web.AuctionLive.Show do
  use Nettbil2Web, :live_view

  alias Nettbil2.Auctions
  alias Nettbil2.Accounts

  @impl true
  def mount(_params, _session, socket) do
    {:ok, socket}
  end

  @impl true
  def handle_params(%{"id" => id}, _, socket) do
    auction = Auctions.get_auction!(id)

    if connected?(socket) do
      Phoenix.PubSub.subscribe(Nettbil2.PubSub, "auction:#{id}")
    end

    users = Accounts.list_users()

    {:noreply,
     socket
     |> assign(:page_title, page_title(socket.assigns.live_action))
     |> assign(:auction, auction)
     |> assign(:users, users)
     |> assign(:selected_user_id, List.first(users).id)
     |> assign(:bid_amount, min_bid_amount(auction))
     |> assign(:error_message, nil)}
  end

  @impl true
  def handle_event("select_user", %{"user_id" => user_id}, socket) do
    {:noreply, assign(socket, :selected_user_id, String.to_integer(user_id))}
  end

  @impl true
  def handle_event("update_bid", %{"amount" => amount}, socket) do
    {:noreply, assign(socket, :bid_amount, amount)}
  end

  @impl true
  def handle_event("place_bid", %{"amount" => amount}, socket) do
    auction = socket.assigns.auction
    user_id = socket.assigns.selected_user_id

    decimal_amount = Decimal.new(amount)

    case Auctions.place_bid(auction.id, user_id, decimal_amount) do
      {:ok, _bid} ->
        Phoenix.PubSub.broadcast(
          Nettbil2.PubSub,
          "auction:#{auction.id}",
          {:bid_placed, auction.id}
        )

        {:noreply,
         socket
         |> put_flash(:info, "Bid placed successfully!")
         |> assign(:error_message, nil)}

      {:error, message} when is_binary(message) ->
        {:noreply, assign(socket, :error_message, message)}

      {:error, _changeset} ->
        {:noreply, assign(socket, :error_message, "Failed to place bid")}
    end
  end

  @impl true
  def handle_info({:bid_placed, auction_id}, socket) do
    auction = Auctions.get_auction!(auction_id)

    {:noreply,
     socket
     |> assign(:auction, auction)
     |> assign(:bid_amount, min_bid_amount(auction))}
  end

  defp page_title(:show), do: "Auction Details"

  defp min_bid_amount(auction) do
    current = auction.current_price || auction.starting_price
    Decimal.add(current, 5000) |> Decimal.to_string()
  end

  defp format_price(price) when is_nil(price), do: "N/A"

  defp format_price(%Decimal{} = price) do
    "kr " <> Decimal.to_string(price, :normal)
  end

  defp time_remaining(end_time) do
    now = DateTime.utc_now()
    diff = DateTime.diff(end_time, now, :second)

    cond do
      diff <= 0 -> "Ended"
      diff < 60 -> "#{diff} seconds"
      diff < 3600 -> "#{div(diff, 60)} minutes"
      diff < 86400 -> "#{div(diff, 3600)} hours #{rem(div(diff, 60), 60)} minutes"
      true -> "#{div(diff, 86400)} days #{rem(div(diff, 3600), 24)} hours"
    end
  end

  defp format_datetime(datetime) do
    Calendar.strftime(datetime, "%B %d, %Y at %I:%M %p UTC")
  end
end
