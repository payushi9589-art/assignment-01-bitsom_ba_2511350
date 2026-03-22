// OP1: insertMany() — insert all 3 documents from sample_documents.json
db.products.insertMany([
  { "product_id": "E1001", "category": "Electronics", "name": "Wireless Noise-Canceling Headphones", "price": 25000, "specs": { "warranty_years": 2, "voltage": "5V", "battery_life_hours": 30 } },
  { "product_id": "C2001", "category": "Clothing", "name": "Men's Cotton T-Shirt", "price": 800, "attributes": { "size": "L", "color": "Navy Blue", "material": "100% Cotton" } },
  { "product_id": "G3001", "category": "Groceries", "name": "Organic Almond Milk", "price": 350, "expiry_date": "2024-11-15", "nutritional_info": { "calories": 60, "sugar_g": 0, "protein_g": 1.5 } }
]);

// OP2: find() — retrieve all Electronics products with price > 20000
db.products.find({ category: "Electronics", price: { $gt: 20000 } });

// OP3: find() — retrieve all Groceries expiring before 2025-01-01
db.products.find({ category: "Groceries", expiry_date: { $lt: "2025-01-01" } });

// OP4: updateOne() — add a "discount_percent" field to a specific product
db.products.updateOne(
  { product_id: "E1001" },
  { $set: { discount_percent: 10 } }
);

// OP5: createIndex() — create an index on category field and explain why
// We create this index because queries frequently filter by "category" (e.g. OP2, OP3). 
// An index makes these searches significantly faster instead of scanning every document.
db.products.createIndex({ category: 1 });