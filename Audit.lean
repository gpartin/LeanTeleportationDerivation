import LeanTeleportationDerivation

open Lean Elab Command C19Teleportation

#check C19Bell.CommonTurn.native_word
#check C19Bell.OneWord.normalized
#check C19Bell.CommonTurn.components
#check teleportation
#check native_channel
#print axioms teleportation
#print axioms native_channel

run_cmd do
  let env ← getEnv
  for h : i in *...env.header.moduleNames.size do
    let mod := env.header.moduleNames[i]
    if (`LeanTeleportationDerivation).isPrefixOf mod then
      let names := env.header.moduleData[i]!.constNames
      for name in names do
        for ax in (← Lean.collectAxioms name) do
          unless [``propext, ``Classical.choice, ``Quot.sound].contains ax do
            throwError "{name} uses {ax}"
      logInfo m!"CHECKED_MODULE {mod}"

run_cmd do
  let env ← getEnv
  let checks := [
    (``teleportation, [``C19Bell.CommonTurn.native_word, ``C19Bell.Origin.verdict,
      ``C19Bell.OneWord.normalized, ``C19Bell.CommonTurn.components,
      ``C19Born.gradient, ``LeanEinstein.v37_site_slope, ``orthonormal, ``expansion,
      ``four_columns, ``quarter, ``two_bits, ``before_message, ``after_message]),
    (``native_channel, [``C19Bell.CommonTurn.native_word, ``decoupling,
      ``reference_channel, ``swap_pair, ``nonproduct, ``distinct_lines, ``line_capacity]),
    (``example_launch, [``teleportation, ``C19Bell.OneWord.example_pair]),
    (``recoverable_iff, [``area_transfer, ``lost_direction])]
  for (root, deps) in checks do
    let mut seen : NameSet := {}
    let mut queue := [root]
    while !queue.isEmpty do
      let decl := queue.head!
      queue := queue.tail!
      if seen.contains decl then continue
      seen := seen.insert decl
      if let some info := env.find? decl then
        for k in info.getUsedConstantsAsSet do
          if !seen.contains k then queue := k :: queue
    for dep in deps do
      unless seen.contains dep do throwError "{root} missing dependency {dep}"
    logInfo m!"Checked {deps.length} dependencies of {root}"
