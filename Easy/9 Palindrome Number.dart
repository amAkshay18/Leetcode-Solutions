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

//Java Solution
// class Solution {
//     public boolean isPalindrome(int x) {
//         if (x < 0) {
//             return false;
//         }

//         int reverse = 0;
//         int xcopy = x;

//         while (x > 0) {
//             reverse = (reverse * 10) + (x % 10);
//             x /= 10;
//         }

//         return reverse == xcopy;        
//     }
// }