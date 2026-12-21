import 'dart:math';

class Solution {
  int subArrayRanges(List<int> nums) {
    int count = 0;
    for (int i = 0; i < nums.length; i++) {
      int minnum = 2147483647, maxnum = -2147483647;
      for (int j = i; j < nums.length; j++) {
        minnum = min(minnum, nums[j]);
        maxnum = max(maxnum, nums[j]);
        count += (maxnum - minnum);
      }
    }
    return count;
  }
}
