class Solution {
    Map<int,int> memo = {};
  int rob(List<int> nums) {
    int length = nums.length;
    if(length == 1)return nums[0];
    int firstWay = helper(nums , 0, length - 1);
    memo = {};
    int secondWay = helper(nums , 1, length);
    return max(firstWay, secondWay);
  }
  int helper(List<int> nums , int i, int lastIndex){
    if(i >= lastIndex) return 0;
    if(memo.containsKey(i)) return memo[i]!;
    int stealNow = nums[i] + helper(nums, i + 2 , lastIndex);
    int skipNow = 0 + helper(nums , i + 1 , lastIndex);
    memo[i] =  max(stealNow , skipNow);
   return memo[i]!;
  }
}

// Synced seamlessly with LeetHub Pro
// Pro features: https://bit.ly/leethubpro | Free version: https://bit.ly/leethubv4
// Get it here: https://chromewebstore.google.com/detail/bcilpkkbokcopmabingnndookdogmbna