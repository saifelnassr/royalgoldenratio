import Lake
open Lake DSL

package «riemann-tetradic» where
  version := v!"0.1.0"

@[default_target]
lean_lib «RiemannTetradic» where
  roots := #[`RiemannTetradic]
