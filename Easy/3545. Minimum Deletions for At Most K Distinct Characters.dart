class Solution {
  int minDeletion(String s, int k) {
    int sum = 0;
    Map<String, int> map = {};
    List<int> list = [];
    for (int i = 0; i < s.length; i++) {
      map[s[i]] = (map[s[i]] ?? 0) + 1;
    }
    int length = s.split("").toSet().length;
    int removeLength = length - k;
    for (int elem in map.values) {
      list.add(elem);
    }
    list.sort((a, b) => a.compareTo(b));
    for (int i = 0; i < removeLength; i++) {
      sum += list[i];
    }
    return sum;
  }
}