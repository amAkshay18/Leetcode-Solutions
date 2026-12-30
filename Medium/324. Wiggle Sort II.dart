class Solution {
  void wiggleSort(List<int> nums) {
    List<int> sorted = List.from(nums);
    sorted.sort();
    int n = nums.length;
    int left = (n + 1) ~/ 2 - 1;
    int right = n - 1;
    for (int i = 0; i < n; i++) {
      if (i % 2 == 0) {
        nums[i] = sorted[left];
        left--;
      } else {
        nums[i] = sorted[right];
        right--;
      }
    }
  }
}