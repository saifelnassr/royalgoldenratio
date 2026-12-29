import Lake
open Lake DSL

package «core198» where
  version := v!"0.1.0"

@[default_target]
lean_lib «Core198» where
  roots := #[`Core198.GapTheorem, `Core198.ZetaCounterZero]
