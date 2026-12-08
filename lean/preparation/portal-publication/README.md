# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Ambrož–Kadlec–Masáková–Pelantová conjecture on equal palindromic costs of Thue–Morse prefixes

## Original statement

    Let $t=t_0t_1t_2\cdots$ be the binary Thue–Morse word, given by $t_0=0$, $t_{2i}=t_i$ and $t_{2i+1}=1-t_i$ for $i\ge 0$. Write $w_n=t_0\cdots t_{n-1}$ for its prefix of length $n$.
    
    For a finite binary word $w$, write $P(w)$ for the smallest number of nonempty consecutive palindrome factors whose concatenation is $w$. An antipalindrome satisfies $w=E(w^{\mathrm{rev}})$, where $E$ exchanges the two letters. Write $C(w)$ for the smallest number of nonempty consecutive factors, each a palindrome or an antipalindrome, whose concatenation is $w$. The empty word has both costs zero.
    
    Are there prefixes of arbitrarily large palindromic length on which the two costs coincide? Precisely, prove or disprove that for every integer $K\ge 1$ there is an integer $n\ge 1$ such that
    $$C(w_n)=P(w_n)\quad\text{and}\quad P(w_n)\ge K.$$

## Source or original work

    Petr Ambrož, Ondřej Kadlec, Zuzana Masáková, Edita Pelantová. Palindromic length of words and morphisms in class P. arXiv:1812.00711v2 (4 December 2018); Theoretical Computer Science 780 (2019), 74–83, DOI 10.1016/j.tcs.2019.02.024. §6, final paragraph, second conjectural assertion, printed p. 13; Table 2, p. 14. Definitions in §2, p. 3, and §6, p. 13.

## Definitions and assumptions

    The word is the fixed binary Thue–Morse word beginning with $0$, equivalently the fixed point beginning with $a$ of $a\mapsto ab$ and $b\mapsto ba$, with $a=0$ and $b=1$. Both costs minimize over all partitions of the same prefix into nonempty contiguous pieces. The threshold $K$ ranges over all positive integers and the prefix length $n$ may depend on $K$.
