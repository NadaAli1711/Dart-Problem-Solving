class Solution {
  Map<int, int> memo = {};
  int rob(List<int> nums) {
    return helper(nums, 0);
  }

  int helper(List<int> nums, int i) {
    if (i >= nums.length) return 0;
    if (memo.containsKey(i)) return memo[i]!;
    int stealNow = nums[i] + helper(nums, i + 2);
    int skipNow = 0 + helper(nums, i + 1);
    memo[i] = max(stealNow, skipNow);
    return memo[i]!;
  }
}
