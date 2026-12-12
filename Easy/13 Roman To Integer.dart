class Solution {
  int romanToInt(String s) {
    final Map<String, int> romanNumerals = {
      'I': 1,
      'V': 5,
      'X': 10,
      'L': 50,
      'C': 100,
      'D': 500,
      'M': 1000
    };
    int result = 0;
    int prevValue = 0;
    for (int i = 0; i < s.length; i++) {
      int currentValue = romanNumerals[s[i]]!;
      if (currentValue > prevValue) {
        result += currentValue - 2 * prevValue;
      } else {
        result += currentValue;
      }
      prevValue = currentValue;
    }
    return result;
  }
}

// Java Solution
// class Solution {
//     public int romanToInt(String s) {
//         int res = 0;
//         Map<Character, Integer> roman = new HashMap<>();
//         roman.put('I', 1);
//         roman.put('V', 5);
//         roman.put('X', 10);
//         roman.put('L', 50);
//         roman.put('C', 100);
//         roman.put('D', 500);
//         roman.put('M', 1000);

//         for (int i = 0; i < s.length() - 1; i++) {
//             if (roman.get(s.charAt(i)) < roman.get(s.charAt(i + 1))) {
//                 res -= roman.get(s.charAt(i));
//             } else {
//                 res += roman.get(s.charAt(i));
//             }
//         }

//         return res + roman.get(s.charAt(s.length() - 1));        
//     }
// }