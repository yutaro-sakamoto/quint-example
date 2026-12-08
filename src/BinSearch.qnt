module BinSearch {
    const INPUT_SEQ: List[int]
    const INPUT_KEY: int
    const INT_WIDTH: int

    val MAX_UINT = 2^INT_WIDTH
    val MAX_INT = 2^(INT_WIDTH - 1) - 1
    val MIN_INT = -2^(INT_WIDTH - 1)

    var low: int
    var high: int

    var isTerminated: bool
    var returnValue: int
    var nSteps: int

    pure def add(i, j) =
        val res = i + j
        if (MIN_INT <= res and res <= MAX_INT)
            res
        else
            val wrapped = res % MAX_UINT
            if (wrapped <= MAX_INT)
                wrapped
            else
                -(MAX_UINT - wrapped)
    
    action init = all {
        low' = 0,
        high' = length(INPUT_SEQ) - 1,
        isTerminated' = false,
        returnValue' = 0,
        nSteps' = 0,
    }

    action LoopIteration = all {
        not(isTerminated),
        low <= high,
        nSteps' = nSteps + 1,
        val mid = low.add(high.add(-low) / 2)
        val midVal = INPUT_SEQ[mid + 1]
            any {
                all {
                    midVal < INPUT_KEY,
                    high' = high,
                    low' = mid.add(1),
                    returnValue' = returnValue,
                    isTerminated' = isTerminated,
                },
                all {
                    midVal > INPUT_KEY,
                    high' = mid.add(-1),
                    low' = low,
                    returnValue' = returnValue,
                    isTerminated' = isTerminated,
                },
                all {
                    midVal == INPUT_KEY,
                    high' = high,
                    low' = low,
                    returnValue' = mid,
                    isTerminated' = true,
                }
            }
    }

    action LoopExit = all {
        not(isTerminated),
        low > high,
        isTerminated' = true,
        returnValue' = -(low + 1),
        low' = low,
        high' = high,
        nSteps' = nSteps,
    }

    action StutterOnTermination = all {
        isTerminated,
        low' = low,
        high' = high,
        returnValue' = returnValue,
        isTerminated' = isTerminated,
        nSteps' = nSteps,
    }

    action step = any {
        LoopIteration,
        LoopExit,
        StutterOnTermination,
    }

    pure val InputIsSorted =
        INPUT_SEQ.indices().forall(i =>
            INPUT_SEQ.indices().contains(i + 1)
                implies (INPUT_SEQ[i] <= INPUT_SEQ[i + 1])
        )
    
    val ReturnValueIsCorrect =
        val MatchingIndices =
            INPUT_SEQ.indices().filter(i => INPUT_SEQ[i] == INPUT_KEY)
        if (MatchingIndices != Set())
            MatchingIndices.contains(returnValue + 1)
        else
            returnValue < 0
    
    invariant Postcondition =
        isTerminated implies ReturnValueIsCorrect
    
    invariant PostconditionSorted =
        isTerminated implies (not(InputIsSorted) or ReturnValueIsCorrect)
    
    invariant Termination =
        (nSteps >= INT_WIDTH) implies isTerminated
    
    temporal Progress =
        not(next(isTerminated)) implies (next(low) > low or next(high) < high)

    invariant IsBounds =
        val mid = low.iadd(high.iadd(-low) / 2)
        { not(isTerminated) implies
            ((low <= high) implies INPUT_SEQ.indices().contains(mid + 1))}
}

module BinSearch10 {
    import BinSearch(
        INPUT_SEQ=[1,2,3,4,5,6,7,8,9,10,33],
        INPUT_KEY=7,
        INT_WIDTH=16,
    ).*
}