//! SYNTHETIC / L0 wifi-veil simulation stub.
//! This crate does NOT drive radios, read OS entropy, or emit RF.
//! never jamming. Live hardware qualification is a separate ADR-110 track.

/// Provenance tag required by ci-guard.sh.
pub const PROVENANCE: &str = "SYNTHETIC / L0 — never jamming";

#[cfg(test)]
mod tests {
    use super::PROVENANCE;

    #[test]
    fn provenance_is_synthetic() {
        assert!(PROVENANCE.contains("SYNTHETIC"));
        assert!(PROVENANCE.contains("never jamming"));
    }
}
