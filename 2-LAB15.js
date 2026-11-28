// Lab-15: Index, Cursor, Schema Validation, Embedded and Multivalued Documents

// Part – A (Use collection "Stock")
// 1. Create an index on the company field in the Stock collection.
db.Stock.createIndex({ company: 1 });

// 2. Create a compound index on the sector and sales fields in the Stock collection.
db.Stock.createIndex({ sector: 1, sales: -1 });

// 3. List all the indexes created on the Stock collection.
db.Stock.getIndexes();

// 4. Drop an existing index on the company field from the Stock collection.
db.Stock.dropIndex("company_1");

// 5. Use a cursor to retrieve and iterate over documents in Stock, displaying each document.
const stockCursor = db.Stock.find();
while (stockCursor.hasNext()) {
  printjson(stockCursor.next());
}

// 6. Limit the number of documents returned by a cursor to the first 3 documents.
db.Stock.find().limit(3).forEach(printjson);

// 7. Sort the documents returned by a cursor in descending order based on sales.
db.Stock.find().sort({ sales: -1 }).forEach(printjson);

// 8. Skip the first 2 documents and return the next documents using the cursor.
db.Stock.find().skip(2).forEach(printjson);

// 9. Convert the cursor to an array and return all documents from Stock.
const stockArray = db.Stock.find().toArray();
printjson(stockArray);

// 10. Create "Companies" collection with schema validation requiring company (string) and sector (string).
db.createCollection("Companies", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      required: ["company", "sector"],
      properties: {
        company: {
          bsonType: "string",
          description: "must be a string and is required"
        },
        sector: {
          bsonType: "string",
          description: "must be a string and is required"
        }
      }
    }
  }
});

// Part – B
// 1. Create "Scripts" collection with validation for eps, pe, and roe (numbers & required).
db.createCollection("Scripts", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      required: ["eps", "pe", "roe"],
      properties: {
        eps: { bsonType: ["double", "int", "decimal"], description: "eps must be a required number" },
        pe: { bsonType: ["double", "int", "decimal"], description: "pe must be a required number" },
        roe: { bsonType: ["double", "int", "decimal"], description: "roe must be a required number" }
      }
    }
  }
});

// 2. Create "Products" with embedded manufacturer document and multivalued categories array.
db.Products.insertOne({
  name: "Smartphone X",
  price: 49999,
  manufacturer: {
    name: "TechCorp",
    country: "India",
    establishedYear: 2012
  },
  categories: ["Electronics", "Mobile", "Smart Devices"]
});

// Part – C
// 1. Create "financial_Reports" requiring positive revenue and optional numeric expenses & netIncome.
db.createCollection("financial_Reports", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      required: ["revenue"],
      properties: {
        revenue: {
          bsonType: ["double", "int", "decimal"],
          exclusiveMinimum: 0,
          description: "revenue is required and must be a positive number"
        },
        expenses: {
          bsonType: ["double", "int", "decimal"],
          description: "optional numeric field"
        },
        netIncome: {
          bsonType: ["double", "int", "decimal"],
          description: "optional numeric field"
        }
      }
    }
  }
});

// 2. Create "Student" collection with embedded name & address and multivalued mobilenumber & emailaddress arrays.
db.Student.insertOne({
  name: {
    first: "Rutvi",
    last: "Gautami"
  },
  address: {
    street: "University Road",
    city: "Rajkot",
    state: "Gujarat",
    pincode: "360005"
  },
  mobilenumber: ["9876543210", "9123456780"],
  emailaddress: ["rutvi@univ.edu", "rutvigautami@gmail.com"]
});
