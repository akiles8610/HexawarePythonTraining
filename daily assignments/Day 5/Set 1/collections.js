
use("RetailReviewsDB");

// 1. Create Reviews collection with JSON Schema validation
db.createCollection("Reviews", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      required: ["SKU", "customerName", "rating", "reviewText", "reviewDate"],
      properties: {
        SKU: {
          bsonType: "string"
        },
        customerName: {
          bsonType: "string"
        },
        rating: {
          bsonType: "number",
          minimum: 1,
          maximum: 5
        },
        reviewText: {
          bsonType: "string"
        },
        reviewDate: {
          bsonType: "date"
        }
      }
    }
  },
  validationLevel: "strict",
  validationAction: "error"
});

// 2. Insert 10 reviews
db.Reviews.insertMany([
  {
    SKU: "P101",
    customerName: "Arun",
    rating: 5,
    reviewText: "Excellent laptop with good performance",
    reviewDate: ISODate("2026-12-01")
  },
  {
    SKU: "P102",
    customerName: "Kumar",
    rating: 4,
    reviewText: "Mouse works smoothly",
    reviewDate: ISODate("2026-12-02")
  },
  {
    SKU: "P103",
    customerName: "Priya",
    rating: 5,
    reviewText: "Keyboard quality is excellent",
    reviewDate: ISODate("2026-12-03")
  },
  {
    SKU: "P104",
    customerName: "Ravi",
    rating: 3,
    reviewText: "Chair is comfortable but expensive",
    reviewDate: ISODate("2026-12-04")
  },
  {
    SKU: "P105",
    customerName: "Divya",
    rating: 4,
    reviewText: "Good fabric and fitting",
    reviewDate: ISODate("2026-12-05")
  },
  {
    SKU: "P106",
    customerName: "Ajay",
    rating: 5,
    reviewText: "Very comfortable running shoes",
    reviewDate: ISODate("2026-12-06")
  },
  {
    SKU: "P107",
    customerName: "Meena",
    rating: 4,
    reviewText: "Good quality rice",
    reviewDate: ISODate("2026-12-07")
  },
  {
    SKU: "P108",
    customerName: "Suresh",
    rating: 2,
    reviewText: "Washing machine is noisy",
    reviewDate: ISODate("2026-12-08")
  },
  {
    SKU: "P101",
    customerName: "Vijay",
    rating: 4,
    reviewText: "Battery backup could be better",
    reviewDate: ISODate("2026-12-09")
  },
  {
    SKU: "P102",
    customerName: "Anu",
    rating: 5,
    reviewText: "Great product for the price",
    reviewDate: ISODate("2026-12-10")
  }
]);

// 3. Display all reviews
db.Reviews.find();

// 4. Find reviews with rating 5
db.Reviews.find({ rating: 5 });

// 5. Find reviews for product P101
db.Reviews.find({ SKU: "P101" });

// 6. Find reviews with rating greater than 3
db.Reviews.find({ rating: { $gt: 3 } });

// 7. Update Arun's review
db.Reviews.updateOne(
  { customerName: "Arun" },
  {
    $set: {
      rating: 4,
      reviewText: "Good laptop with reliable performance"
    }
  }
);

// 8. Display Arun's updated review
db.Reviews.find({ customerName: "Arun" });

// 9. Delete Anu's review
db.Reviews.deleteOne({ customerName: "Anu" });

// 10. Verify remaining reviews
db.Reviews.find();

// 11. Count remaining documents
db.Reviews.countDocuments();
