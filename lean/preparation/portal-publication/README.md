# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Does every positive integer occur in OEIS A124056?

## Original statement

    Let $a_1=1$. For every positive index $n$, define
    
    $$a_{n+1}=\#\{i:1\le i\le n,\ a_i\mid a_n\}.$$
    
    Does every positive integer $k$ occur as $a_n$ for some positive index $n$?
    
    > Is it true that every natural number appears in $\mathcal{F}$?
    
    [Alessandro Della Corte](https://mathoverflow.net/users/167834/alessandro-della-corte) · [MathOverflow question 376929, revision 7, question one](https://mathoverflow.net/revisions/376929/7) · [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/)
    
    > Does every positive integer occur in this sequence? Equivalently (see below), does $3$ occur infinitely often?
    
    [Matteo Sommacal](https://mathoverflow.net/users/600464/matteo-sommacal) · [MathOverflow question 515669, revision 1, Question paragraph](https://mathoverflow.net/revisions/515669/1) · [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/)

## Source or original work

    Alessandro Della Corte, Factor-counting sequence, MathOverflow question 376929, revision 7, question one. Matteo Sommacal restated the positive-integer question in MathOverflow question 515669, revision 1, in the Question paragraph.

## Definitions and assumptions

    The sequence takes values in the natural numbers and starts at index one. The count ranges over positions and includes $i=n$. Equal values at different positions contribute separately. The initial term and the self-divisibility contribution make all terms positive.
