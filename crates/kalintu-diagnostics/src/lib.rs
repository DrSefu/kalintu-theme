//! Stable, dependency-free diagnostics for humans and AI agents.

use std::fmt::Write as _;

/// The severity assigned to a diagnostic.
#[derive(Clone, Copy, Debug, Eq, PartialEq)]
pub enum Severity {
    Error,
    Warning,
    Help,
}

impl Severity {
    /// Returns the stable machine-readable severity name.
    #[must_use]
    pub const fn as_str(self) -> &'static str {
        match self {
            Self::Error => "error",
            Self::Warning => "warning",
            Self::Help => "help",
        }
    }
}

/// A source position associated with a diagnostic.
#[derive(Clone, Debug, Eq, PartialEq)]
pub struct Location {
    pub file: String,
    pub line: u32,
    pub column: u32,
}

/// A deterministic diagnostic suitable for humans and AI agents.
#[derive(Clone, Debug, Eq, PartialEq)]
pub struct Diagnostic {
    pub code: String,
    pub severity: Severity,
    pub message: String,
    pub location: Option<Location>,
    pub cause: Option<String>,
    pub suggestions: Vec<String>,
    pub related: Vec<String>,
    pub redacted: bool,
}

/// A supported Kalintu desktop appearance mode.
#[derive(Clone, Copy, Debug, Eq, PartialEq)]
pub enum ThemeMode {
    Dark,
    Light,
}

impl ThemeMode {
    /// Parses the stable command-line spelling of a theme mode.
    #[must_use]
    pub fn parse(value: &str) -> Option<Self> {
        match value {
            "dark" => Some(Self::Dark),
            "light" => Some(Self::Light),
            _ => None,
        }
    }

    /// Returns the stable command-line spelling of this mode.
    #[must_use]
    pub const fn as_str(self) -> &'static str {
        match self {
            Self::Dark => "dark",
            Self::Light => "light",
        }
    }
}

/// Pure target state calculated before any desktop setting is changed.
#[derive(Clone, Debug, Eq, PartialEq)]
pub struct ThemePlan {
    pub mode: ThemeMode,
    pub gtk_theme: &'static str,
    pub shell_theme: &'static str,
    pub icon_theme: &'static str,
    pub color_scheme: &'static str,
    pub terminal_style: &'static str,
    pub terminal_palette: &'static str,
}

impl ThemePlan {
    /// Builds the deterministic target state for a desktop mode.
    #[must_use]
    pub const fn for_mode(mode: ThemeMode) -> Self {
        match mode {
            ThemeMode::Dark => Self {
                mode,
                gtk_theme: "Yaru-dark",
                shell_theme: "Yaru-dark",
                icon_theme: "Kalintu",
                color_scheme: "prefer-dark",
                terminal_style: "dark",
                terminal_palette: "Vs Code",
            },
            ThemeMode::Light => Self {
                mode,
                gtk_theme: "Yaru",
                shell_theme: "Yaru",
                icon_theme: "Kalintu",
                color_scheme: "prefer-light",
                terminal_style: "light",
                terminal_palette: "Ubuntu",
            },
        }
    }
}

impl Diagnostic {
    /// Creates a diagnostic with no optional context attached.
    #[must_use]
    pub fn new(code: impl Into<String>, severity: Severity, message: impl Into<String>) -> Self {
        Self {
            code: code.into(),
            severity,
            message: message.into(),
            location: None,
            cause: None,
            suggestions: Vec::new(),
            related: Vec::new(),
            redacted: false,
        }
    }

    /// Adds a one-based source location to the diagnostic.
    #[must_use]
    pub fn with_location(mut self, file: impl Into<String>, line: u32, column: u32) -> Self {
        self.location = Some(Location { file: file.into(), line, column });
        self
    }

    /// Adds a concise, non-secret explanation of the underlying cause.
    #[must_use]
    pub fn with_cause(mut self, cause: impl Into<String>) -> Self {
        self.cause = Some(cause.into());
        self
    }

    /// Adds a suggestion that callers can validate before applying.
    #[must_use]
    pub fn suggest(mut self, suggestion: impl Into<String>) -> Self {
        self.suggestions.push(suggestion.into());
        self
    }

    /// Marks the diagnostic as having passed through secret redaction.
    #[must_use]
    pub fn redact(mut self) -> Self {
        self.redacted = true;
        self
    }

    /// Serializes the diagnostic as deterministic JSON.
    #[must_use]
    pub fn to_json(&self) -> String {
        let mut output = String::from("{");
        field(&mut output, "code", &self.code);
        field(&mut output, "severity", self.severity.as_str());
        field(&mut output, "message", &self.message);
        output.push_str(",\"location\":");
        match &self.location {
            Some(location) => {
                output.push('{');
                quoted(&mut output, "file");
                output.push(':');
                quoted(&mut output, &location.file);
                let _ =
                    write!(output, ",\"line\":{},\"column\":{}", location.line, location.column);
                output.push('}');
            }
            None => output.push_str("null"),
        }
        output.push_str(",\"cause\":");
        match &self.cause {
            Some(cause) => quoted(&mut output, cause),
            None => output.push_str("null"),
        }
        strings(&mut output, "suggestions", &self.suggestions);
        strings(&mut output, "related", &self.related);
        let _ = write!(output, ",\"redacted\":{}", self.redacted);
        output.push('}');
        output
    }
}

fn field(output: &mut String, name: &str, value: &str) {
    if output.len() > 1 {
        output.push(',');
    }
    quoted(output, name);
    output.push(':');
    quoted(output, value);
}

fn quoted(output: &mut String, value: &str) {
    output.push('"');
    for character in value.chars() {
        match character {
            '"' => output.push_str("\\\""),
            '\\' => output.push_str("\\\\"),
            '\n' => output.push_str("\\n"),
            '\r' => output.push_str("\\r"),
            '\t' => output.push_str("\\t"),
            character if character.is_control() => {
                let _ = write!(output, "\\u{:04x}", character as u32);
            }
            character => output.push(character),
        }
    }
    output.push('"');
}

fn strings(output: &mut String, name: &str, values: &[String]) {
    output.push_str(",\"");
    output.push_str(name);
    output.push_str("\":[");
    for (index, value) in values.iter().enumerate() {
        if index > 0 {
            output.push(',');
        }
        quoted(output, value);
    }
    output.push(']');
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn serializes_location_and_escaped_text() {
        let diagnostic = Diagnostic::new("KAL-CONFIG-002", Severity::Error, "bad \"value\"")
            .with_location("src/config.rs", 42, 9)
            .with_cause("expected integer")
            .suggest("Use 120")
            .redact();
        assert_eq!(
            diagnostic.to_json(),
            "{\"code\":\"KAL-CONFIG-002\",\"severity\":\"error\",\"message\":\"bad \\\"value\\\"\",\"location\":{\"file\":\"src/config.rs\",\"line\":42,\"column\":9},\"cause\":\"expected integer\",\"suggestions\":[\"Use 120\"],\"related\":[],\"redacted\":true}"
        );
    }

    #[test]
    fn builds_the_dark_theme_plan_without_side_effects() {
        let plan = ThemePlan::for_mode(ThemeMode::Dark);
        assert_eq!(plan.gtk_theme, "Yaru-dark");
        assert_eq!(plan.icon_theme, "Kalintu");
        assert_eq!(plan.terminal_palette, "Vs Code");
    }

    #[test]
    fn parses_only_supported_modes() {
        assert_eq!(ThemeMode::parse("light"), Some(ThemeMode::Light));
        assert_eq!(ThemeMode::parse("dark"), Some(ThemeMode::Dark));
        assert_eq!(ThemeMode::parse("toggle"), None);
    }
}
