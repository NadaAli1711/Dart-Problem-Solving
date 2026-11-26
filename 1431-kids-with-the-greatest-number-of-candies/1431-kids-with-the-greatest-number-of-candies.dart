class Solution {
  List<bool> kidsWithCandies(List<int> candies, int extraCandies) {
    int maxCandies = candies.reduce(max);
    List<bool> res = List.filled(candies.length,false);
    for(int i = 0 ; i < candies.length ; i++){
        if(candies[i] + extraCandies >= maxCandies){
            res[i] = true;
        }
    }
    return res;
  }
} 