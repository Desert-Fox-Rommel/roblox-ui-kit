local target = require("./ButtonFx").target
assert(target(false, false, false) == 1)
assert(target(true, false, false) > 1)
assert(target(false, true, false) == target(true, true, false))
assert(target(true, true, true) == target(false, false, true))
assert(target(false, false, true) < 1)
print("Button scale checks passed")
