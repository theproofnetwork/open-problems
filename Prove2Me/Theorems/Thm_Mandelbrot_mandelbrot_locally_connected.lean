/-
From Prove2Me: mission "Local Connectivity of the Mandelbrot Set (MLC)" (https://prove2.me/missions/ddd7b925-b92f-43eb-9e32-46c4d24fdb6c), main theorem `Mandelbrot.mandelbrot_locally_connected` (https://prove2.me/theorems/b9cbd859-ffd7-496e-97a7-1e5bf3f1b3c8).
Source: https://en.wikipedia.org/wiki/Mandelbrot_set#Local_connectivity ; A. Douady and J. H. Hubbard, Etude dynamique des polynomes complexes, Orsay notes 1984/85
Apache-2.0 per Prove2Me's terms.
-/
import Prove2Me.Definitions.Def_mandelbrot_sets

open Topology Set Function Filter Bornology Metric MeasureTheory

namespace Mandelbrot

/-- **The MLC conjecture**: the Mandelbrot set is locally connected. -/
theorem mandelbrot_locally_connected : LocallyConnectedSpace mandelbrotSet := by sorry

end Mandelbrot
