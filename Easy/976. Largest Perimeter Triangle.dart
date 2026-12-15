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
// Java Solution
// class Solution {
//     public int largestPerimeter(int[] nums) {
//         Arrays.sort(nums);
//         int n = nums.length;
//         while (nums[n - 1] >= nums[n - 2] + nums[n - 3]) {
//             if (n - 3 == 0) {
//                 return 0;
//             }
//             n--;
//         }
//         return nums[n - 1] + nums[n - 2] + nums[n - 3];
//     }
// }
