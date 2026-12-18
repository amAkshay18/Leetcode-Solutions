class Solution {
  int searchInsert(List<int> nums, int target) {
    int low = 0;
    int high = nums.length - 1;
    while (low <= high) {
      int mid = (low + high) ~/ 2;
      if (nums[mid] == target) {
        return mid;
      } else if (nums[mid] < target) {
        low = mid + 1;
      } else {
        high = mid - 1;
      }
    }
    return low;
  }
}

//Java Solution
// class Solution {
//     public int searchInsert(int[] nums, int target) {
//         int start = 0;
//         int end = nums.length-1;

//         while (start <= end) {
//             int mid = start + (end-start)/2;
//             if (nums[mid] == target) return mid;
//             else if (nums[mid] > target) end = mid-1;
//             else start = mid+1;
//         }

//         return start;
//     }
// }


// Solution in GO
// func searchInsert(nums []int, target int) int {
// 	idx := 0

// 	for _, v := range nums {
// 		if v >= target {
// 			return idx
// 		}
// 		idx++
// 	}

// 	return idx
// }