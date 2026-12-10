class Solution {
  Map<int, int> memo = {};

  int minCostClimbingStairs(List<int> cost) {
    return min(helper(0, cost), helper(1, cost));
  }

  int helper(int i, List<int> cost) {
    if (i >= cost.length) return 0;
    if (memo.containsKey(i)) return memo[i]!;

    int oneStep = helper(i + 1, cost);
    int twoStep = helper(i + 2, cost);

    memo[i] = cost[i] + min(oneStep, twoStep);
    return memo[i]!;
  }
}
