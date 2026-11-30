class Solution {
  bool isThree(int n) {
    // have three divisors if is is square of prime number
    if(n < 4)return false;
    double root = sqrt(n);
    int divisors = 2;
    if(root == root.toInt()){
        for(int i = 1 ; i <= sqrt(root) ; i++){
            if(root % i == 0){
                print(root);
                divisors ++;
                print(divisors);
            }
        }
    }
    return divisors == 3;
  }
}