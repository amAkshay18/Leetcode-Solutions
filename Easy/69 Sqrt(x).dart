class Solution {
  int mySqrt(int x) {
    if (x == 0) return 0;
    int left = 1;
    int right = x;
    int result = 0;
    while (left <= right) {
      int mid = left + (right - left) ~/ 2;
      if (mid <= x ~/ mid) {
        result = mid;
        left = mid + 1;
      } else {
        right = mid - 1;
      }
    }
    return result;
  }
}

//Java Solution
// class Solution {
//     public int mySqrt(int x) {
//         if (x == 0 || x == 1)
//             return x;
//         int start = 1;
//         int end = x;
//         int mid = -1;
//         while (start <= end) {
//             mid = start + (end - start) / 2;
//             if ((long) mid * mid > (long) x)
//                 end = mid - 1;
//             else if (mid * mid == x)
//                 return mid;
//             else
//                 start = mid + 1;
//         }
//         return Math.round(end);
//     }
// }

