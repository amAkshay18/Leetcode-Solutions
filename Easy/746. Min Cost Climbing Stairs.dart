import 'dart:math';

int minCostClimbingStairs(List<int> cost) {
  int first = cost[0];
  int second = cost[1];
  if (cost.length <= 2) {
    return first < second ? first : second;
  }
  for (int i = 2; i < cost.length; i++) {
    int current = cost[i] + (first < second ? first : second);
    first = second;
    second = current;
  }
  return first < second ? first : second;
}

class Solution {
  int minCostClimbingStairs(List<int> cost) {
    final length = cost.length;

    if (length == 2) {
      return min(cost[0], cost[1]);
    }

    final dp = List.filled(length + 1, 0);
    var dpN = dp.length;

    for (var i = 2; i < dpN; i++) {
      dp[i] = min(dp[i - 1] + cost[i - 1], dp[i - 2] + cost[i - 2]);
    }

    return dp[dpN - 1];
  }
}
