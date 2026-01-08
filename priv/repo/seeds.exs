alias Nettbil2.Repo
alias Nettbil2.Accounts.User
alias Nettbil2.Cars.Car
alias Nettbil2.Auctions.{Auction, Bid}

Repo.delete_all(Bid)
Repo.delete_all(Auction)
Repo.delete_all(Car)
Repo.delete_all(User)

{:ok, user1} = Repo.insert(%User{
  name: "John Doe",
  email: "john@example.com",
  phone: "+47 123 45 678"
})

{:ok, user2} = Repo.insert(%User{
  name: "Jane Smith",
  email: "jane@example.com",
  phone: "+47 987 65 432"
})

{:ok, user3} = Repo.insert(%User{
  name: "Bob Johnson",
  email: "bob@example.com",
  phone: "+47 555 12 345"
})

{:ok, car1} = Repo.insert(%Car{
  make: "Tesla",
  model: "Model 3",
  year: 2022,
  mileage: 15000,
  color: "Blue",
  vin: "5YJ3E1EA1JF123456",
  description: "Excellent condition Tesla Model 3 with autopilot, low mileage, and full service history.",
  image_url: "https://images.unsplash.com/photo-1560958089-b8a1929cea89?w=800",
  condition: "Excellent",
  fuel_type: "Electric",
  transmission: "Automatic"
})

{:ok, car2} = Repo.insert(%Car{
  make: "BMW",
  model: "M3",
  year: 2020,
  mileage: 35000,
  color: "Black",
  vin: "WBS8M9C51J5J12345",
  description: "Powerful BMW M3 with performance package, carbon fiber roof, and premium sound system.",
  image_url: "https://images.unsplash.com/photo-1555215695-3004980ad54e?w=800",
  condition: "Good",
  fuel_type: "Petrol",
  transmission: "Automatic"
})

{:ok, car3} = Repo.insert(%Car{
  make: "Mercedes-Benz",
  model: "E-Class",
  year: 2021,
  mileage: 20000,
  color: "Silver",
  vin: "WDDZF4JB5LA123456",
  description: "Luxury Mercedes E-Class with panoramic sunroof, premium leather seats, and navigation system.",
  image_url: "https://images.unsplash.com/photo-1618843479313-40f8afb4b4d8?w=800",
  condition: "Excellent",
  fuel_type: "Diesel",
  transmission: "Automatic"
})

{:ok, car4} = Repo.insert(%Car{
  make: "Audi",
  model: "A4",
  year: 2019,
  mileage: 45000,
  color: "White",
  vin: "WAUZZZ8V1KA123456",
  description: "Reliable Audi A4 with quattro all-wheel drive, well maintained, single owner.",
  image_url: "https://images.unsplash.com/photo-1606664515524-ed2f786a0bd6?w=800",
  condition: "Good",
  fuel_type: "Petrol",
  transmission: "Automatic"
})

{:ok, car5} = Repo.insert(%Car{
  make: "Porsche",
  model: "911",
  year: 2023,
  mileage: 5000,
  color: "Red",
  vin: "WP0AA2A98KS123456",
  description: "Stunning Porsche 911 Carrera, like new condition, sports exhaust, and carbon ceramic brakes.",
  image_url: "https://images.unsplash.com/photo-1503376780353-7e6692767b70?w=800",
  condition: "Excellent",
  fuel_type: "Petrol",
  transmission: "Automatic"
})

now = DateTime.utc_now() |> DateTime.truncate(:second)
one_hour_ago = DateTime.add(now, -3600, :second)
two_hours_from_now = DateTime.add(now, 7200, :second)
five_hours_from_now = DateTime.add(now, 18000, :second)
one_day_from_now = DateTime.add(now, 86400, :second)

{:ok, auction1} = Repo.insert(%Auction{
  title: "2022 Tesla Model 3 - Low Mileage",
  description: "Don't miss this opportunity to own an excellent Tesla Model 3 with autopilot!",
  starting_price: Decimal.new("350000"),
  current_price: Decimal.new("380000"),
  reserve_price: Decimal.new("400000"),
  start_time: one_hour_ago,
  end_time: two_hours_from_now,
  status: "active",
  car_id: car1.id
})

{:ok, auction2} = Repo.insert(%Auction{
  title: "2020 BMW M3 Performance Package",
  description: "High-performance BMW M3 ready for a new owner!",
  starting_price: Decimal.new("450000"),
  current_price: Decimal.new("475000"),
  reserve_price: Decimal.new("500000"),
  start_time: one_hour_ago,
  end_time: five_hours_from_now,
  status: "active",
  car_id: car2.id
})

{:ok, auction3} = Repo.insert(%Auction{
  title: "2021 Mercedes-Benz E-Class Luxury",
  description: "Premium luxury sedan with all the extras!",
  starting_price: Decimal.new("420000"),
  current_price: Decimal.new("420000"),
  reserve_price: Decimal.new("460000"),
  start_time: one_hour_ago,
  end_time: one_day_from_now,
  status: "active",
  car_id: car3.id
})

{:ok, auction4} = Repo.insert(%Auction{
  title: "2019 Audi A4 Quattro",
  description: "Well-maintained Audi A4 with quattro system.",
  starting_price: Decimal.new("280000"),
  current_price: Decimal.new("280000"),
  reserve_price: Decimal.new("310000"),
  start_time: now,
  end_time: one_day_from_now,
  status: "active",
  car_id: car4.id
})

{:ok, auction5} = Repo.insert(%Auction{
  title: "2023 Porsche 911 Carrera - Almost New!",
  description: "Rare opportunity to own a nearly new Porsche 911!",
  starting_price: Decimal.new("1200000"),
  current_price: Decimal.new("1200000"),
  reserve_price: Decimal.new("1350000"),
  start_time: now,
  end_time: one_day_from_now,
  status: "active",
  car_id: car5.id
})

Repo.insert(%Bid{
  amount: Decimal.new("365000"),
  auction_id: auction1.id,
  user_id: user1.id
})

Repo.insert(%Bid{
  amount: Decimal.new("375000"),
  auction_id: auction1.id,
  user_id: user2.id
})

Repo.insert(%Bid{
  amount: Decimal.new("380000"),
  auction_id: auction1.id,
  user_id: user3.id
})

Repo.insert(%Bid{
  amount: Decimal.new("460000"),
  auction_id: auction2.id,
  user_id: user2.id
})

Repo.insert(%Bid{
  amount: Decimal.new("475000"),
  auction_id: auction2.id,
  user_id: user1.id
})

IO.puts("Seeded database with users, cars, auctions, and bids!")
