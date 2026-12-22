
// PIPELINE 1: MONTH-WISE SALES

db.orders.aggregate([
  {
    $unwind: "$items"
  },
  {
    $group: {
      _id: {
        $dateToString: {
          format: "%Y-%m",
          date: "$order_date"
        }
      },
      monthly_sales: {
        $sum: {
          $multiply: [
            "$items.quantity",
            "$items.unit_price"
          ]
        }
      }
    }
  },
  {
    $sort: { _id: 1 }
  }
]);

// PIPELINE 2: TOP PRODUCTS

db.orders.aggregate([
  {
    $unwind: "$items"
  },
  {
    $group: {
      _id: "$items.product_name",
      total_revenue: {
        $sum: {
          $multiply: [
            "$items.quantity",
            "$items.unit_price"
          ]
        }
      }
    }
  },
  {
    $sort: { total_revenue: -1 }
  },
  {
    $limit: 5
  }
]);

// PIPELINE 3: AVERAGE BASKET VALUE

db.orders.aggregate([
  {
    $unwind: "$items"
  },
  {
    $group: {
      _id: {
        order_id: "$order_id",
        city: "$city"
      },
      order_total: {
        $sum: {
          $multiply: [
            "$items.quantity",
            "$items.unit_price"
          ]
        }
      }
    }
  },
  {
    $group: {
      _id: "$_id.city",
      average_basket_value: {
        $avg: "$order_total"
      }
    }
  },
  {
    $sort: { average_basket_value: -1 }
  }
]);
