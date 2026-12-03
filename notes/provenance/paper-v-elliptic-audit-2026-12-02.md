# Paper V elliptic measure, second proof audit

December 2, 2026. The starting manuscript matches the main TeX file of Hexagon 2612.00057v1. The revised source and arithmetic witnesses were deposited as v2. The submitted source ZIP has SHA-256 `4a7d9add41da41588b18f49f6c9a0608fd409c6e5e58178a7f1b3f38c3ef9dcc`.

Theorem 14.4 treats the actual triangle moments at one in the basis 1, M₀(1), M₁(1), with the maximum coefficient height. Appendix A proves the all-height constant 2^(−T₂₀₀₀) at exponent 5/2, where T₀ = 2 and Tⱼ₊₁ = 2^Tⱼ. The argument uses the effective Chudnovsky–Fischler–Rivoal theorem on certified strict inputs and gives a symbolic upper bound for the constants arising in that construction.

1. Direct rational integrations after the substitution in Appendix A give the initial Taylor table without using the differential recurrence. The determinant of the 152 by 152 table is 230 modulo 1009 and 509 modulo 1013. Either residue excludes a bounded-degree relation. The invariant-line degree estimate is what bounds the degree that needs testing.
2. For the quotient module, the evaluation map is horizontal on a disk at one. Its generic rank agrees there with the fibre rank. On the attained chart of the unique maximal module, a least-degree normalized denominator fixes the graph. The bounded-order jets express fibre rank conditions by polynomial equations.
3. The elimination bound applies to a coordinate constant on all algebraic points of that stratum. After adjoining an indeterminate, the radical identity persists under scalar extension. Kollár's bound supplies a bounded-degree certificate over the function field. A Macaulay pivot determinant bounds the rational coordinate after specialization.
4. The lower bound for the analytic minor is needed only on a selected circle avoiding its zeros. Apply the adjugate identity there and use the maximum principle for the holomorphic remainder on the enclosed disk. The proof makes no zero-free assumption about the interior.
5. The endgame gives exponent 4225/1952 and a budget of at most forty blocks of 48 exponentials above the starting bound, which is below T₅. This places the required exponent of two below T₁₉₂₅. The proof retains T₂₀₀₀ for the statement.
6. The signed minimizers through height 10^100 are precisely ±(0,0,1). Rational Taylor intervals and integer lattice bases certify the finite windows. From T₂₀₀₀ onward the normalized form exceeds 11901/10^6. The optimal constant in the intervening heights is unknown.

Run `python3 -m unittest discover -s tests -p 'test_elliptic_measures.py' -v` for the independent modular integral check and the finite-height verifiers. The analytic estimates and symbolic tower accounting are proved in the manuscript. This second audit was AI-assisted.
