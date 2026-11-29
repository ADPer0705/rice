-- Kotlin / Android buffer-local settings and Gradle / ADB runner commands.
vim.bo.expandtab = true
vim.bo.tabstop = 4
vim.bo.softtabstop = 4
vim.bo.shiftwidth = 4

local function run_term(cmd)
  Snacks.terminal(cmd, { interactive = false, auto_close = false })
end

local function map(lhs, rhs, desc)
  vim.keymap.set("n", lhs, rhs, { buffer = true, desc = desc })
end

map("<leader>lb", function() run_term("./gradlew assembleDebug") end, "Android: build debug APK")
map("<leader>li", function() run_term("./gradlew installDebug") end, "Android: install debug APK")
map("<leader>lt", function() run_term("./gradlew testDebugUnitTest") end, "Android: unit tests")
map("<leader>ld", function() run_term("adb devices -l") end, "Android: list ADB devices")
map("<leader>ll", function() run_term("adb logcat") end, "Android: stream ADB logcat")