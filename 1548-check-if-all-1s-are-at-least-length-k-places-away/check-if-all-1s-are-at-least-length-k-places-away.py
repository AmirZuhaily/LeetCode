class Solution(object):
    def kLengthApart(self, nums, k):
        """
        :type nums: List[int]
        :type k: int
        :rtype: bool
        """
        p = -1
        for i , value in enumerate(nums):
            if value == 1:
                if p != -1 and i - p - 1 < k:
                    return False
                p = i
        return True