#[cfg(test)]
mod tests {
    #[test]
    fn test_version() {
        assert_eq!(version(), "1.0.0");
    }
}
