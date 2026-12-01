class Solution {
  bool isPerfectSquare(int num) {
    if(num == 1)return true;
    int left = 1;
    int right = num;
    while(right >= left){
        int mid = (right + left) ~/ 2;
        int temp = mid * mid;
        if(temp == num)return true;
        else if(temp > num){
            right = mid - 1;
        }
        else{
            left = mid + 1;
        }
    }
    return false;

  }
}