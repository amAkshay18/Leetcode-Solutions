// Definition for a binary tree node.
class TreeNode {
  int val;
  TreeNode? left;
  TreeNode? right;
  TreeNode([this.val = 0, this.left, this.right]);
}

class Solution {
  int rangeSumBST(TreeNode? root, int low, int high) {
    if (root == null) {
      return 0;
    }
    int sum = 0;

    // If the current node's value is within the range [L, R], add it to sum
    if (root.val >= low && root.val <= high) {
      sum += root.val;
    }

    // If the current node's value is greater than L, explore the left subtree
    if (root.val > low) {
      sum += rangeSumBST(root.left, low, high);
    }

    // If the current node's value is less than R, explore the right subtree
    if (root.val < high) {
      sum += rangeSumBST(root.right, low, high);
    }

    return sum;
  }
}
