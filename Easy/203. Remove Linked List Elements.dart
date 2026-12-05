// Definition for singly-linked list.
class ListNode {
  int val;
  ListNode? next;
  ListNode([this.val = 0, this.next]);
}

class Solution {
  ListNode? removeElements(ListNode? head, int val) {
    while (head != null && head.val == val) {
      head = head.next;
    }
    ListNode? current = head;
    ListNode? prev = null;
    while (current != null) {
      if (current.val == val) {
        prev?.next = current.next;
      } else {
        prev = current;
      }
      current = current.next;
    }
    return head;
  }
}

class Solution2 {
  ListNode? removeElements(ListNode? head, int val) {
    if (head == null) return null;
    if (head.next != null) head.next = removeElements(head.next, val);
    if (head.val == val) head = head.next;
    return head;
  }
}
