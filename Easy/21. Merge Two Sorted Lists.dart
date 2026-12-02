//  * Definition for singly-linked list.
class ListNode {
  int val;
  ListNode? next;
  ListNode([this.val = 0, this.next]);
}

class Solution {
  ListNode? mergeTwoLists(ListNode? list1, ListNode? list2) {
    ListNode? head1 = list1;
    ListNode? head2 = list2;
    ListNode? head3;
    ListNode? tail;
    while (head1 != null && head2 != null) {
      if (head1.val < head2.val) {
        ListNode? newNode = ListNode(head1.val);
        if (head3 == null) {
          head3 = newNode;
          tail = newNode;
          head1 = head1.next;
        } else {
          tail?.next = newNode;
          tail = newNode;
          head1 = head1.next;
        }
      } else {
        ListNode? newNode = ListNode(head2.val);
        if (head3 == null) {
          head3 = newNode;
          tail = newNode;
          head2 = head2.next;
        } else {
          tail?.next = newNode;
          tail = newNode;
          head2 = head2.next;
        }
      }
    }
    while (head1 != null) {
      ListNode? newNode = ListNode(head1.val);
      if (head3 == null) {
        head3 = newNode;
        tail = newNode;
        head1 = head1.next;
      } else {
        tail?.next = newNode;
        tail = newNode;
        head1 = head1.next;
      }
    }
    while (head2 != null) {
      ListNode? newNode = ListNode(head2.val);
      if (head3 == null) {
        head3 = newNode;
        tail = newNode;
        head2 = head2.next;
      } else {
        tail?.next = newNode;
        tail = newNode;
        head2 = head2.next;
      }
    }
    return head3;
  }
}

// Solution 2
/**
 * Definition for singly-linked list.
 * class ListNode {
 *   int val;
 *   ListNode? next;
 *   ListNode([this.val = 0, this.next]);
 * }
 */
class Solution2 {
  ListNode? mergeTwoLists(ListNode? list1, ListNode? list2) {
    if (list1 == null) return list2;
    if (list2 == null) return list1;

    ListNode dummy = ListNode(0);
    ListNode tail = dummy;
    while (list1 != null && list2 != null) {
      if (list1.val < list2.val) {
        tail.next = list1;
        list1 = list1.next;
      } else {
        tail.next = list2;
        list2 = list2.next;
      }
      tail = tail.next ?? tail;
    }

    tail.next = (list1 != null) ? list1 : list2;
    return dummy.next;
  }
}
