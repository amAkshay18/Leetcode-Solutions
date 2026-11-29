class Solution {
  bool backspaceCompare(String s, String t) {
    return processString(s) == processString(t);
  }

  String processString(String str) {
    List<String> result = [];
    for (int i = 0; i < str.length; i++) {
      if (str[i] == '#') {
        if (result.isNotEmpty) {
          result.removeLast();
        }
      } else {
        result.add(str[i]);
      }
    }
    return result.join();
  }
}

// Solution 2
class Solution2 {
  bool backspaceCompare(String s, String t) {
    List<String> sList = s.split('');
    List<String> tList = t.split('');

    processBackspaces(sList);

    processBackspaces(tList);

    return sList.join('') == tList.join('');
  }

  void processBackspaces(List<String> lst) {
    int i = 0;
    while (i < lst.length) {
      if (lst[i] == '#') {
        lst.removeAt(i);

        if (i > 0) {
          lst.removeAt(i - 1);

          i--;
        }
      } else {
        i++;
      }
    }
  }
}
