class Solution {
  int largestPerimeter(List<int> nums) {
    nums.sort();
    int result = 0;
    for (int i = nums.length - 1; i >= 2; i--) {
      if (nums[i - 2] + nums[i - 1] > nums[i]) {
        result = (nums[i - 2] + nums[i - 1] + nums[i]);
        return result;
      }
    }
    return result;
  }
}
