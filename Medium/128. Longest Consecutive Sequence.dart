import 'dart:math';

class Solution {
  int longestConsecutive(List<int> nums) {
    final numsSet = Set.from(nums);
    int longestSeq = 0;
    for (int n in nums) {
      if (!numsSet.contains(n - 1)) {
        int currSeqLength = 0;
        while (numsSet.contains(n + currSeqLength)) {
          currSeqLength++;
          longestSeq = max(currSeqLength, longestSeq);
        }
      }
    }
    return longestSeq;
  }
}
