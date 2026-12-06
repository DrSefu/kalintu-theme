//! Command-line entry point for the diagnostic demonstration.

use kalintu_diagnostics::{Diagnostic, Severity, ThemeMode, ThemePlan};

fn main() {
    let arguments: Vec<String> = std::env::args().skip(1).collect();
    if arguments.first().is_some_and(|argument| argument == "apply") {
        let Some(mode) = arguments.get(1).and_then(|argument| ThemeMode::parse(argument)) else {
            eprintln!("error: apply requires `dark` or `light`");
            std::process::exit(2);
        };
        if let Err(error) = apply_theme(mode) {
            eprintln!("error: {error}");
            std::process::exit(1);
        }
        return;
    }

    if let Some(mode) = arguments.iter().find_map(|argument| ThemeMode::parse(argument)) {
        let plan = ThemePlan::for_mode(mode);
        if std::env::args().any(|argument| argument == "--json") {
            println!(
                "{{\"mode\":\"{}\",\"gtk_theme\":\"{}\",\"shell_theme\":\"{}\",\"icon_theme\":\"{}\",\"color_scheme\":\"{}\",\"terminal_style\":\"{}\",\"terminal_palette\":\"{}\"}}",
                plan.mode.as_str(),
                plan.gtk_theme,
                plan.shell_theme,
                plan.icon_theme,
                plan.color_scheme,
                plan.terminal_style,
                plan.terminal_palette
            );
        } else {
            println!("mode: {}", plan.mode.as_str());
            println!("GTK theme: {}", plan.gtk_theme);
            println!("Shell theme: {}", plan.shell_theme);
            println!("Icon theme: {}", plan.icon_theme);
            println!("Terminal palette: {}", plan.terminal_palette);
        }
        return;
    }

    let diagnostic =
        Diagnostic::new("KAL-CLI-001", Severity::Error, "No diagnostic input was supplied")
            .with_cause("The command was started without a subcommand")
            .suggest("Run `kalintu-diagnose --help` for usage information")
            .redact();

    if std::env::args().any(|argument| argument == "--json") {
        println!("{}", diagnostic.to_json());
    } else {
        eprintln!("{}: {}", diagnostic.severity.as_str(), diagnostic.message);
        eprintln!("code: {}", diagnostic.code);
        eprintln!("help: {}", diagnostic.suggestions.join("; "));
    }
    std::process::exit(2);
}

fn apply_theme(mode: ThemeMode) -> Result<(), String> {
    let project_root = std::env::current_dir()
        .map_err(|error| format!("could not determine the current directory: {error}"))?
        .ancestors()
        .find(|path| path.join("scripts/desktop/theme-mode.sh").is_file())
        .map(std::path::Path::to_path_buf)
        .ok_or_else(|| "could not locate scripts/desktop/theme-mode.sh".to_owned())?;
    let script = project_root.join("scripts/desktop/theme-mode.sh");
    let status = std::process::Command::new("bash")
        .arg(script)
        .arg(mode.as_str())
        .arg("--apply")
        .status()
        .map_err(|error| format!("could not start the desktop adapter: {error}"))?;
    if status.success() { Ok(()) } else { Err(format!("desktop adapter exited with {status}")) }
}
