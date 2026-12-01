class Solution {
  bool isPalindrome(int x) {
    if (x < 0) return false;
    String reversed = x.toString().split('').reversed.join();
    int y = int.parse(reversed);
    return (x == y) ? true : false;
  }
}

// GO - Lang Solution
// func isPalindrome(x int) bool {
//   if x < 0 {
// 	return false
//   }
//   str := strconv.Itoa(x)
//   runes := []rune(str)
//   for i, j := 0, len(runes)-1; i < j; i, j = i+1, j-1 {
// 	runes[i], runes[j] = runes[j], runes[i]
//   }
//   reversed := string(runes)
//   return str == reversed
// }
