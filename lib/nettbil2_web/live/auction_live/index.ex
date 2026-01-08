defmodule Nettbil2Web.AuctionLive.Index do
  use Nettbil2Web, :live_view

  alias Nettbil2.Auctions

  @impl true
  def mount(_params, _session, socket) do
    if connected?(socket) do
      Phoenix.PubSub.subscribe(Nettbil2.PubSub, "auctions")
    end

    {:ok, stream(socket, :auctions, Auctions.list_active_auctions())}
  end

  @impl true
  def handle_params(params, _url, socket) do
    {:noreply, apply_action(socket, socket.assigns.live_action, params)}
  end

  defp apply_action(socket, :index, _params) do
    socket
    |> assign(:page_title, "Active Auctions")
    |> assign(:auction, nil)
  end

  @impl true
  def handle_info({:auction_updated, auction}, socket) do
    {:noreply, stream_insert(socket, :auctions, auction)}
  end

  @impl true
  def handle_info({:new_bid, _bid}, socket) do
    {:noreply, stream(socket, :auctions, Auctions.list_active_auctions(), reset: true)}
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
      diff < 60 -> "#{diff}s"
      diff < 3600 -> "#{div(diff, 60)}m"
      diff < 86400 -> "#{div(diff, 3600)}h #{rem(div(diff, 60), 60)}m"
      true -> "#{div(diff, 86400)}d #{rem(div(diff, 3600), 24)}h"
    end
  end
end
