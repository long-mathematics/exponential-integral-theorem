# Paper VI exceptional real scales, proof audit

December 2, 2026. The base manuscript and ancillary files come from the published v2 of Hexagon 2612.00058. Version 3 adds Sections 8.2 and 8.3. The submitted source ZIP has SHA-256 `bc79c9316799cbc3d5d4be6f7837c10e8e95f8cecd90e05e077e88334692e913`.

For both the paired and the barycentric-product family, write the scale as ξ = −r. At odd order the derivative of the factorial moment is −mb times the integral of G times an even power under the positive orthant weight. It is strictly negative. The signed leading coefficient gives the two endpoint signs, proving existence, uniqueness and simplicity. Every positive even moment is strictly positive for every real scale.

For zero perturbation the radial Gamma variable has shape (b−1)m+ℓ and is independent of the angular variable U. The centered Gamma generating function gives strict positivity at r = ((b−1)m+ℓ)/(bM), where M is the upper endpoint of the support of U. This yields the stated explicit positivity threshold on a prescribed bounded real interval. With a general real lower term the first exceptional r can already be negative.

At r = mt, the positive and negative parts have limiting supremum norms with opposite order on the two sides of t = w_b/(bM). Scaling the orthant variables by m bounds a fixed real perturbation of degree at most D−1 by O(1/m) in both weighted L¹ and supremum norms. This comparison gives convergence uniform on bounded sets of coefficients of the perturbation.

The new test compares the radial formula with direct Cartesian factorial integration at orders 1, 3 and 5. Three order-301 roots are bracketed by rational sign checks. The decimal limiting slopes in the examples are numerical evaluations of the variational formula. Run `python3 -m unittest discover -s tests -p 'test_exceptional_scales.py' -v` to reproduce the finite calculations. The proof audit and arithmetic checks were AI-assisted.
