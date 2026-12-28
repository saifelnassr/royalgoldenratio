# Core 198 Symmetry: Algebraic Invariance, Antisymmetric Reversal, and Geometric Closure

**Abdul-Aziz Saif AlNassr · December 27, 2026**

## Abstract

We study the reversal difference obtained from consecutive digits in an arbitrary integer base. For a base $\beta$, a block length $m$, and a starting digit $a$, we prove that the difference between the decreasing and increasing arrangements is independent of $a$. The resulting polynomial has an antisymmetric coefficient pattern, so its divisibility behavior is determined by parity rather than by the starting block.

The length $m=3$ gives the base-independent core

$$
K(\beta)=2(\beta^2-1),
$$

with $K(10)=198$. More generally, $K(\beta)$ divides the reversal difference exactly when $m$ is odd. The same algebraic key extends to block arithmetic, digit rearrangements, geometric residue models, and reverse-and-subtract cycles. The final object is therefore not a single numeral, but a family of related invariants in which 198 is one visible realization.

---

## 1. The key

The central mechanism is **antisymmetry in place value**.

Given $m$ consecutive digits

$$
a,a+1,\ldots,a+m-1,
$$

their increasing and decreasing arrangements exchange coefficients across the digit positions. In the difference, the position-independent part cancels, while the coefficients retain the pattern

$$
-(m-1),-(m-3),\ldots,m-3,m-1.
$$

This pattern is the key that explains all major results. It gives an explicit polynomial, controls divisibility, and survives generalizations from a single digit to a block of digits.

In base $10$, the three-digit case becomes

$$
\overline{abc}-\overline{cba}=(a-c)\cdot 99.
$$

Thus the familiar value $198$ is the specific case $c-a=2$:

$$
K(10)=2(10^2-1)=198.
$$

---

## 2. Setting and notation

Fix an integer base $\beta\geq 2$ and a length $m$ with $2\leq m\leq\beta$. For a starting digit $a$ with

$$
0\leq a\leq\beta-m,
$$

the digits

$$
a,a+1,\ldots,a+m-1
$$

are valid base-$\beta$ digits. The forward number $F$ reads them in increasing order, while the reversed number $R$ reads them in decreasing order:

$$
F_m(a)=\sum_{i=0}^{m-1}(a+i)\beta^{m-1-i},
\qquad
R_m(a)=\sum_{i=0}^{m-1}(a+i)\beta^i.
$$

The reversal difference is

$$
\Delta_m(a)=R_m(a)-F_m(a).
$$

A leading zero is permitted. For example, with $\beta=10$, $m=3$, and $a=4$,

$$
654-456=198.
$$

## 3. Algebraic invariance

**Theorem 1.** For every admissible $a$,

$$
\Delta_m(a)
=\sum_{j=0}^{m-1}(2j-m+1)\beta^j.
$$

The difference therefore does not depend on $a$, and we write it $\Delta_m$.

*Proof.* Setting $j=m-1-i$ gives

$$
F_m(a)=\sum_{j=0}^{m-1}(a+m-1-j)\beta^j.
$$

Subtracting this from

$$
R_m(a)=\sum_{j=0}^{m-1}(a+j)\beta^j
$$

leaves

$$
\sum_{j=0}^{m-1}(2j-m+1)\beta^j,
$$

and every occurrence of $a$ cancels. $\square$

Summing the series gives the closed form

$$
\Delta_m=
\frac{(m-1)(\beta^{m+1}-1)-(m+1)(\beta^m-\beta)}
{(\beta-1)^2}.
$$

For $m=3$,

$$
\Delta_3=2(\beta^2-1).
$$

We call

$$
K(\beta)=2(\beta^2-1)
$$

the core constant; in base $10$, $K(10)=198$.

| $m$ | Subtraction ($a=1$) | $\Delta_m$ | Divisible by $198$ |
|---:|---|---:|---|
| $2$ | $21-12$ | $9$ | no |
| $3$ | $321-123$ | $198$ | yes: $198\times1$ |
| $4$ | $4321-1234$ | $3087$ | no |
| $5$ | $54321-12345$ | $41976$ | yes: $198\times212$ |
| $6$ | $654321-123456$ | $530865$ | no |
| $7$ | $7654321-1234567$ | $6419754$ | yes: $198\times32423$ |
| $8$ | $87654321-12345678$ | $75308643$ | no |
| $9$ | $987654321-123456789$ | $864197532$ | yes: $198\times4364634$ |

**Remark 1.** For any three base-$\beta$ digits $u,v,w$, reversing the digits changes the value by $(\beta^2-1)(w-u)$. The middle digit cancels, so $K(\beta)$ appears whenever $w-u=2$; consecutive digits are one natural special case.

**Remark 2.** Independence from $a$ is not specific to reversal. Every fixed permutation of the positions preserves

$$
a(1+\beta+\cdots+\beta^{m-1}),
$$

so the starting digit cancels for every fixed rearrangement.

## 4. Antisymmetry and divisibility

Write $\Delta_m=P_m(\beta)$, where

$$
P_m(x)=\sum_{j=0}^{m-1}c_jx^j,
\qquad
c_j=2j-m+1.
$$

**Proposition 2 (antisymmetry).** The coefficients satisfy

$$
c_{m-1-j}=-c_j.
$$

Consequently,

$$
x^{m-1}P_m(1/x)=-P_m(x).
$$

For odd $m$, the central coefficient is zero. Since $P_m(1)=0$, the factor $\beta-1$ divides $\Delta_m$ for every admissible $m$.

**Theorem 3.** For $2\leq m\leq\beta$, the core constant

$$
K(\beta)=2(\beta^2-1)
$$

divides $\Delta_m$ if and only if $m$ is odd.

*Proof.* Let $m=2k+1$. Pairing terms symmetrically about the center gives

$$
P_{2k+1}(x)
=2\sum_{i=1}^{k}i\,x^{k-i}(x^{2i}-1)
=2(x^2-1)Q_k(x),
$$

where

$$
Q_k(x)=
\sum_{i=1}^{k}
i\,x^{k-i}(1+x^2+\cdots+x^{2i-2})
$$

has integer coefficients. Hence $K(\beta)$ divides $\Delta_{2k+1}$.

Now let $m$ be even. Since $\beta\equiv-1\pmod{\beta+1}$,

$$
\Delta_m\equiv\sum_{j=0}^{m-1}c_j(-1)^j\pmod{\beta+1}.
$$

The coefficients occur in pairs satisfying

$$
c_{2t}-c_{2t+1}=-2,
$$

and there are $m/2$ pairs. Therefore

$$
\Delta_m\equiv-m\pmod{\beta+1}.
$$

Because $0<m<\beta+1$, the value $\beta+1$ cannot divide $\Delta_m$, and neither can $K(\beta)$. $\square$

**Corollary.** In base $10$, $198$ divides the reversal difference for lengths $3,5,7,$ and $9$, and never for lengths $2,4,6,$ or $8$. For odd $m$, the quotient is $Q_k(10)$; in particular,

$$
Q_2(10)=212.
$$

## 5. Block-length generalization

Replace each digit by a block of $d$ digits in base $b$, so that $\beta=b^d$, and assume $m\leq b$. Concatenating consecutive integers and reversing the order of the blocks changes the value by $P_m(b^d)$.

For example,

$$
141312-121314=19998.
$$

**Theorem 4 (length three).** The sequence

$$
R_d=2(b^{2d}-1),\qquad R_0=0,
$$

satisfies

$$
R_{d+1}=b^2R_d+2(b^2-1).
$$

Its fixed point is $-2$, and for $|z|<b^{-2}$,

$$
F(z)=\sum_{d\geq1}R_dz^d
=\frac{2(b^2-1)z}{(1-z)(1-b^2z)}.
$$

In base $10$, the sequence begins

$$
198,\ 19998,\ 1999998,\ldots
$$

**Theorem 5 (general length).** For $|z|<b^{-(m-1)}$, the generating function of $P_m(b^d)$ is

$$
F_m(z)=
\sum_{j=0}^{m-1}
\frac{c_jb^jz}{1-b^jz}.
$$

The sequence obeys a linear recurrence whose minimal order is $m$ for even $m$ and $m-1$ for odd $m$. A first-order affine recurrence

$$
X_{d+1}=\lambda X_d+\mu
$$

exists only for $m=2$ and $m=3$.

**Corollary.** If $b$ is even, $2(b^2-1)$ divides $P_m(b^d)$ exactly when $m$ is odd, for every $d$. For odd $m$, this follows from Theorem 3; for even $m$, the difference is odd.

## 6. Geometric closure

Fix a modulus $M\geq2$ and map the integers to the unit circle:

$$
\Phi_M(x)=e^{2\pi ix/M}.
$$

The value depends only on $x\bmod M$, so residues appear as roots of unity.

- For $M=K(\beta)$, every difference of odd length maps to $1$.
- For $M=\beta+1$, odd lengths map to $1$, while even lengths map to
  $e^{-2\pi im/(\beta+1)}$.

In base $10$, the second choice uses eleventh roots of unity. It is a visual restatement of the divisibility congruences, not an additional source of arithmetic information.

## 7. Rearrangements

**Theorem 6.** Write $m$ consecutive base-$\beta$ digits as $N$. Move the digits so that every digit travels an even number of places, and call the result $N'$. Then

$$
2(\beta^2-1)\mid N'-N.
$$

*Proof.* Let

$$
N=\sum_kx_k\beta^k,
$$

where $x_k=a+m-1-k$, and let $\tau(k)$ denote the old position of the digit now at position $k$. Then

$$
N'-N=\sum_k(k-\tau(k))\beta^k.
$$

Each coefficient is even, say $2e_k$, because $\tau$ preserves parity. Since $\tau$ is a permutation,

$$
\sum_ke_k=0.
$$

Since $\tau$ preserves parity,

$$
\sum_ke_k(-1)^k=0.
$$

Thus $\sum_ke_kx^k$ vanishes at $x=1$ and $x=-1$, so it is divisible by $x^2-1$ over the integers. $\square$

For example,

$$
14325-12345=1980=10\cdot198.
$$

Reversal with odd $m$ is one special instance. Divisibility by $\beta^2-1$ alone holds for arbitrary digit strings by the alternating base-$\beta$ digit test; the factor $2$ arises from the consecutive-digit condition.

**Theorem 7.** Let $\beta\geq4$ and

$$
D=(\beta-1)(\beta-2)\cdots21
  -12\cdots(\beta-2)(\beta-1),
$$

with $\beta-1$ digits. The digits of $D$ are a rearrangement of

$$
1,2,\ldots,\beta-1
$$

if and only if $\beta$ is even.

*Proof sketch.* Put $n=\beta-1$. The coefficient of $\beta^j$ is $2j+1-n$, and borrowing proceeds from the right. If $\beta=2h+2$, then $n=2h+1$ and the resulting digits are

$$
2;\ 3,5,\ldots,2h-1;\ 2h+1;\ 1;\ 4,6,\ldots,2h.
$$

Together these contain each of $1,\ldots,2h+1$ exactly once.

If $\beta=2h+1$, then $n=2h$. At position $h$, the coefficient is $1$ and a borrow arrives, producing the digit $0$. Hence a rearrangement of $1,\ldots,2h$ is impossible. $\square$

In base $10$,

$$
987654321-123456789=864197532.
$$

## 8. Reverse-and-subtract dynamics

Repeated reversal and subtraction is the dynamical part of the theory. At each step,

$$
x_{t+1}=|x_t'-x_t|,
$$

where $x_t'$ reverses the $m$ digits of $x_t$, with leading zeros retained.

In base $10$, starting values $12,\ldots,123456789$ all enter a cycle of length $5$. This is a feature of the base-$10$ dynamics, not a base-independent theorem.

In base $7$, the behavior differs: $12$ reaches $0$, whereas $1234$ enters

$$
3234\rightarrow1056\rightarrow5412\rightarrow3234.
$$

The constant patterns and cycle structures are therefore distinct kinds of result:

- fixed differences reveal algebraic invariance;
- block representations reveal recurrence structure;
- reverse-and-subtract cycles reveal dynamical behavior;
- the cycle length $5$ is not a universal consequence of the core divisibility theorems.

**Open question.** Which cycles arise from consecutive digits as a function of the base $\beta$ and block length $m$?

## 9. Conclusion

The depth of the theory lies in the same key that produces $198$: coefficients exchange sign across place-value positions. This single property explains why the starting digit cancels, why odd block lengths are distinguished from even ones, why even block rearrangements preserve a factor of $\beta^2-1$, and why base-$b$ block length creates a recurrence.

The dynamical phenomena should be preserved as experimental extensions rather than absorbed into the core theorem. They show that the algebraic invariant is only the first layer: beyond it, base-specific cycles, block recurrences, and rearrangement patterns reveal further structure.
