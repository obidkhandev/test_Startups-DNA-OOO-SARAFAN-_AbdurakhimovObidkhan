// 3Sum problem solution using Dart Records



List<(int, int, int)> threeSum(List<int> nums) {
  List<(int, int, int)> result = [];

  if (nums.length < 3) return result;

  nums.sort();

  for (int i = 0; i < nums.length - 2; i++) {
    if (i > 0 && nums[i] == nums[i - 1]) continue;

    if (nums[i] > 0) break;

    int left = i + 1;
    int right = nums.length - 1;

    while (left < right) {
      int sum = nums[i] + nums[left] + nums[right];

      if (sum == 0) {
        result.add((nums[i], nums[left], nums[right]));

        while (left < right && nums[left] == nums[left + 1]) {
          left++;
        }

        while (left < right && nums[right] == nums[right - 1]) {
          right--;
        }

        left++;
        right--;
      } else if (sum < 0) {
        left++;
      } else {
        right--;
      }
    }
  }

  return result;
}

// Test function to demonstrate algorithm performance
void testThreeSum() {
  List<List<int>> testCases = [
    [-1, 0, 1, 2, -1, -4],
    [0, 1, 1],
    [0, 0, 0],
    [-2, 0, 1, 1, 2],
    [1, 2, -2, -1],
    [-4, -2, -2, -2, 0, 1, 2, 2, 2, 3, 3, 4, 4, 6, 6],
    [1, -1, -1, 0],
  ];

  for (int i = 0; i < testCases.length; i++) {
    List<int> input = List.from(testCases[i]);
    List<(int, int, int)> output = threeSum(input);

    print('Test ${i + 1}:');
    print('Input: $input');
    print('Output: $output');

    bool valid = checkSolution(testCases[i], output);
    print('Valid: ${valid ? "Yes" : "No"}');
    print('Count: ${output.length}\n');
  }
}

// Validation function to check correctness
bool checkSolution(List<int> original, List<(int, int, int)> result) {
  for (var triplet in result) {
    if (triplet.$1 + triplet.$2 + triplet.$3 != 0) {
      return false;
    }

    List<int> temp = List.from(original);
    if (!removeElement(temp, triplet.$1) ||
        !removeElement(temp, triplet.$2) ||
        !removeElement(temp, triplet.$3)) {
      return false;
    }
  }

  Set<String> unique = {};
  for (var triplet in result) {
    List<int> sorted = [triplet.$1, triplet.$2, triplet.$3];
    sorted.sort();
    String key = sorted.join(',');
    if (unique.contains(key)) {
      return false;
    }
    unique.add(key);
  }

  return true;
}

bool removeElement(List<int> list, int value) {
  int index = list.indexOf(value);
  if (index != -1) {
    list.removeAt(index);
    return true;
  }
  return false;
}

// Performance testing function
void performanceTest() {
  print('Performance Analysis\n');

  List<int> sizes = [100, 500, 1000, 2000];

  for (int size in sizes) {
    List<int> nums = createTestArray(size);

    Stopwatch timer = Stopwatch()..start();
    List<(int, int, int)> result = threeSum(nums);
    timer.stop();

    print('Array size: $size');
    print('Execution time: ${timer.elapsedMilliseconds} ms');
    print('Triplets found: ${result.length}');
    print('---');
  }
}

List<int> createTestArray(int size) {
  List<int> nums = [];
  for (int i = 0; i < size; i++) {
    nums.add((i % 100) - 50);
  }
  return nums;
}

void main() {
  testThreeSum();
  performanceTest();
}
