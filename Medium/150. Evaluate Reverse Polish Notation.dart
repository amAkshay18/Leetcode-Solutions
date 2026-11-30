class Solution {
  int evalRPN(List<String> tokens) {
    List<int> stack = [];
    final opr = '+-*/';
    for (int i = 0; i < tokens.length; i++) {
      if (opr.contains(tokens[i])) {
        final item1 = stack.removeLast();
        final item2 = stack.removeLast();
        switch (tokens[i]) {
          case '+':
            stack.add(item1 + item2);
            continue;
          case '-':
            stack.add(item2 - item1);
            continue;
          case '/':
            stack.add((item2 ~/ item1));
            continue;
          case '*':
            stack.add(item1 * item2);
            continue;
        }
      } else {
        stack.add(int.parse(tokens[i]));
      }
    }
    return stack.last;
  }
}
