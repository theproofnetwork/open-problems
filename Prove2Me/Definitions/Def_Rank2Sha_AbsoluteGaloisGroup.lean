/-
From Prove2Me, definition `Rank2Sha_AbsoluteGaloisGroup` (https://prove2.me/definitions/0534aa95-2e76-44a1-b439-ea16881b495d). Apache-2.0 per Prove2Me's terms.
-/
import Mathlib.FieldTheory.AbsoluteGaloisGroup

/-
Copyright 2026 The Formal Conjectures Authors.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    https://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
-/
/-
The copied Mathlib source carries the following attribution:
Copyright (c) 2023 María Inés de Frutos-Fernández. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: María Inés de Frutos-Fernández
-/


/-!
# Restriction maps of absolute Galois groups

These definitions were introduced in Mathlib by Thomas Browning's
[pull request #41415](https://github.com/leanprover-community/mathlib4/pull/41415).
They are absent from this repository's Mathlib `v4.33.1` dependency. The added code is copied
verbatim from `Mathlib.FieldTheory.AbsoluteGaloisGroup` at the merged commit
`7e604dbff1442ed4b05a0b9a4b15c5207584f116`.
-/

-- Ported to Mathlib 85e3a25: it has these definitions (`Field.absoluteGaloisGroup.mapOfAlgebra`,
-- `Field.absoluteGaloisGroup.map`), so this module only imports them.
