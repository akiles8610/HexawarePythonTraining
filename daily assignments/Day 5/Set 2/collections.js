
use("BankActivityDB");

// 1. Create capped collection
db.createCollection("ActivityLogs", {
    capped: true,
    size: 1048576,
    max: 1000
});

// 2. Insert 20 activity log documents
db.ActivityLogs.insertMany([
    { customerId: "C001", eventType: "login", timestamp: ISODate("2026-12-19T08:00:00Z"), details: "Customer login", device: "Mobile" },
    { customerId: "C002", eventType: "login", timestamp: ISODate("2026-12-19T08:05:00Z"), details: "Customer login", device: "Laptop" },
    { customerId: "C001", eventType: "transfer", timestamp: ISODate("2026-12-19T08:10:00Z"), details: "Transferred 2000", device: "Mobile" },
    { customerId: "C003", eventType: "login", timestamp: ISODate("2026-12-19T08:15:00Z"), details: "Customer login", device: "Mobile" },
    { customerId: "C001", eventType: "login", timestamp: ISODate("2026-12-19T09:00:00Z"), details: "Customer login", device: "Laptop" },
    { customerId: "C002", eventType: "transfer", timestamp: ISODate("2026-12-19T09:10:00Z"), details: "Transferred 5000", device: "Mobile" },
    { customerId: "C001", eventType: "login", timestamp: ISODate("2026-12-19T10:00:00Z"), details: "Customer login", device: "Mobile" },
    { customerId: "C003", eventType: "login", timestamp: ISODate("2026-12-19T10:15:00Z"), details: "Customer login", device: "Laptop" },
    { customerId: "C002", eventType: "login", timestamp: ISODate("2026-12-19T10:30:00Z"), details: "Customer login", device: "Mobile" },
    { customerId: "C001", eventType: "login", timestamp: ISODate("2026-12-19T11:00:00Z"), details: "Customer login", device: "Laptop" },
    { customerId: "C003", eventType: "transfer", timestamp: ISODate("2026-12-19T11:15:00Z"), details: "Transferred 3000", device: "Mobile" },
    { customerId: "C001", eventType: "login", timestamp: ISODate("2026-12-19T12:00:00Z"), details: "Customer login", device: "Mobile" },
    { customerId: "C002", eventType: "login", timestamp: ISODate("2026-12-19T12:30:00Z"), details: "Customer login", device: "Laptop" },
    { customerId: "C003", eventType: "login", timestamp: ISODate("2026-12-19T13:00:00Z"), details: "Customer login", device: "Mobile" },
    { customerId: "C001", eventType: "login", timestamp: ISODate("2026-12-19T14:00:00Z"), details: "Customer login", device: "Laptop" },
    { customerId: "C002", eventType: "transfer", timestamp: ISODate("2026-12-19T14:15:00Z"), details: "Transferred 1000", device: "Mobile" },
    { customerId: "C001", eventType: "login", timestamp: ISODate("2026-12-19T15:00:00Z"), details: "Customer login", device: "Mobile" },
    { customerId: "C003", eventType: "login", timestamp: ISODate("2026-12-19T15:30:00Z"), details: "Customer login", device: "Laptop" },
    { customerId: "C002", eventType: "login", timestamp: ISODate("2026-12-19T16:00:00Z"), details: "Customer login", device: "Mobile" },
    { customerId: "C001", eventType: "login", timestamp: ISODate("2026-12-19T17:00:00Z"), details: "Customer login", device: "Laptop" }
]);

// 3. Display all activity logs
db.ActivityLogs.find();

// 4. Find login events only
db.ActivityLogs.find({ eventType: "login" });

// 5. Find activities of customer C001
db.ActivityLogs.find({ customerId: "C001" });

// 6. Find last five login events of customer C001
db.ActivityLogs.find({
    customerId: "C001",
    eventType: "login"
}).sort({ timestamp: -1 }).limit(5);

// 7. Count total activity logs
db.ActivityLogs.countDocuments({});
