class Solution {
public:
    bool kLengthApart(vector<int>& nums, int k) {
        vector<int> positions;

        for (int i = 0; i < nums.size(); ++i) {
            if (nums[i] == 1) {
                positions.push_back(i);
            }
        }

        for (int i = 0; i + 1 < positions.size(); ++i) {
            int zerosBetween = positions[i + 1] - positions[i] - 1;
            if (zerosBetween < k) {
                return false;
            }
        }

        return true;
    }
};