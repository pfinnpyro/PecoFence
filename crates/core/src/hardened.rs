//! Switches of this hardened fork. Each is off: what it names is not available.

/// Requests from PecoFence to any host but this computer.
pub const INTERNET: bool = false;
/// The in-app update check, download and install.
pub const UPDATES: bool = false;
/// Recording and sending usage statistics.
pub const USAGE_STATS: bool = false;
/// Installing, loading and running plugins.
pub const PLUGINS: bool = false;
/// Commands over the named pipe (CLI, agents). A second start may still open Settings.
pub const REMOTE_CONTROL: bool = false;
