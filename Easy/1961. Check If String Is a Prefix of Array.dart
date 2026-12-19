class Solution {
  bool isPrefixString(String s, List<String> words) {
    String r = "";
    for (int i = 0; i < words.length; i++) {
      r += words[i];
      if (s == r) return true;
    }
    return false;
  }
}
