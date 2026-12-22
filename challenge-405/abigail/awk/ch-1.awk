#!/opt/homebrew/bin/gawk

BEGIN {
    FS = ";"
}

{
    left  = $1
    right = $2
    r = length (left) - length (right)

    #
    # If the lengths differ by more than 1, you can't change one to
    # to other by adding, deleting, or changing a single character.
    #
    if (r < -1 || r > 1) {
        print "false"
        next
    }

    #
    # If both strings are the same length, count the number of
    # positions where the corresponding characters differ. If there
    # is exactly one position the characters can differ, we can change
    # one string to the other by modifying a single character.
    #
    if (r == 0) {
        split (left,  lchars, "")
        split (right, rchars, "")
        diff = 0
        for (i in lchars) {
            if (lchars [i] != rchars [i]) {diff ++}
        }
        print diff == 1 ? "true" : "false"
        next
    }

    #
    # The the second string is the largest, swap them.
    #
    if (r < 0) {
        tmp   = left
        left  = right
        right = tmp
    }

    #
    # Try deleting each character from the longer string. If the
    # result equals the shorter string, we can change by a single
    # delete (or a single addition if we just swapped the strings).
    #
    for (i = 1; i <= length (left); i ++) {
        if (right == substr (left, 1, i - 1) substr (left, i + 1)) {
            print "true"
            next
        }
    }

    print "false"
}
