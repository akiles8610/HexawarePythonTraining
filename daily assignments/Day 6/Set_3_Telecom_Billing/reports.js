
// PIPELINE 1: HOURLY USAGE

db.usage_events.aggregate([
  {
    $group: {
      _id: {
        $dateToString: {
          format: "%Y-%m-%d %H:00",
          date: "$event_time",
          timezone: "Asia/Kolkata"
        }
      },
      total_data_used: {
        $sum: "$data_used_mb"
      }
    }
  },
  {
    $sort: {
      _id: 1
    }
  }
]);

// PIPELINE 2: AVERAGE SESSION LENGTH

db.usage_events.aggregate([
  {
    $group: {
      _id: null,
      average_session_length: {
        $avg: "$session_duration_minutes"
      }
    }
  }
]);

// PIPELINE 3: BUSIEST CELL TOWER

db.usage_events.aggregate([
  {
    $group: {
      _id: "$cell_tower",
      total_usage_events: {
        $sum: 1
      },
      total_data_used: {
        $sum: "$data_used_mb"
      }
    }
  },
  {
    $sort: {
      total_usage_events: -1
    }
  },
  {
    $limit: 1
  }
]);
