
// PIPELINE 1: CLAIMS PER STATUS

db.claims_notes.aggregate([
  {
    $group: {
      _id: "$claim_status",
      total_claims: {
        $sum: 1
      }
    }
  },
  {
    $sort: {
      total_claims: -1
    }
  }
]);

// PIPELINE 2: AVERAGE SETTLEMENT TIME

db.claims_notes.aggregate([
  {
    $match: {
      settlement_date: { $ne: null }
    }
  },
  {
    $project: {
      settlement_days: {
        $divide: [
          {
            $subtract: [
              "$settlement_date",
              "$claim_date"
            ]
          },
          86400000
        ]
      }
    }
  },
  {
    $group: {
      _id: null,
      average_settlement_days: {
        $avg: "$settlement_days"
      }
    }
  }
]);

// PIPELINE 3: TOP THREE DAMAGE CATEGORIES

db.claims_notes.aggregate([
  {
    $group: {
      _id: "$damage_category",
      total_claims: {
        $sum: 1
      }
    }
  },
  {
    $sort: {
      total_claims: -1
    }
  },
  {
    $limit: 3
  }
]);
