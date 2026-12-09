class Solution {
  List<String> fizzBuzz(int n) {
    List<String> answer = [];
    for (int i = 1; i <= n; i++) {
      if (i % 3 == 0 && i % 5 == 0) {
        answer.add("FizzBuzz");
      } else if (i % 3 == 0) {
        answer.add("Fizz");
      } else if (i % 5 == 0) {
        answer.add("Buzz");
      } else {
        answer.add(i.toString());
      }
    }
    return answer;
  }
}

//Java Solution
// class Solution {
//     public List<String> fizzBuzz(int n) {
//         List<String> output = new ArrayList<>();
//         for(int i=1;i<=n;i++) {
//             if(i%3 == 0 && i%5 == 0) {
//                 output.add("FizzBuzz");
//             } else if(i%3 == 0) {
//                 output.add("Fizz");
//             } else if(i%5 == 0) {
//                 output.add("Buzz");
//             } else output.add(""+i);
//         }        
//         return output;
//     }
// }