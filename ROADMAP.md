# Get from installation to the first Cargo command

When a new checkout cannot run tests from Neovim, the developer needs to
distinguish an unbuilt native module from a missing Cargo executable.

## v0.2.0

Run `:checkhealth cargo` before opening a Rust project. It must display the
same platform-specific library path the loader uses, even after changing
directories. A readable file establishes presence only. Run the integration
test against the release build to check the actual ABI.

## Next

Make a failed load distinguish an outdated binary from a missing symbol.
Test the diagnostic against LuaJIT and Lua 5.1 separately. Preserve argv
boundaries and cancellation of child processes across a rebuild.
