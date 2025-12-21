[500, 50, 20, 10, 5, 2, 1].each do |v|
  Denomination.create!(value: v, available_count: 50)
end

Product.create(
  name: "Apple",
  product_code: "P001",
  stock: 50,
  price: 20.99,
  tax_percentage: 1.0
)

