{ pkgs, ... }:

# Zed (Rust) replaces VS Codium. Home-manager module; imported in hosts/common.nix.
# Same intent as the old codium setup: light theme, plain UI, no AI, no autocomplete.
{
  programs.zed-editor = {
    enable = true;

    # Nix syntax highlighting only (Zed has no built-in Nix support).
    extensions = [ "nix" ];

    userSettings = {
      # --- Theme / font ---
      theme = { mode = "light"; light = "One Light"; dark = "One Dark"; };
      buffer_font_family = "Consolas";
      buffer_font_fallbacks = [ "Courier New" "DejaVu Sans Mono" ];
      buffer_font_size = 14;
      buffer_font_features = { calt = false; liga = false; };
      ui_font_size = 15;

      # --- Kill the extra UI chrome ---
      minimap.show = "never";
      toolbar = { breadcrumbs = false; quick_actions = false; selections_menu = false; };
      gutter = { folds = false; code_actions = false; runnables = false; breakpoints = false; };
      indent_guides.enabled = false;
      inlay_hints.enabled = false;
      scrollbar = { git_diff = false; diagnostics = "none"; };
      git.inline_blame.enabled = false;
      collaboration_panel.button = false;
      notification_panel.button = false;
      project_panel = { git_status = false; auto_fold_dirs = false; };
      tab_bar.show_nav_history_buttons = false;
      tabs = { git_status = false; file_icons = false; };

      # --- No AI, no autocomplete ---
      disable_ai = true;
      features.edit_prediction_provider = "none";
      show_edit_predictions = false;
      show_completions_on_input = false;
      show_signature_help_after_edits = false;
      auto_signature_help = false;

      # --- Files ---
      autosave.after_delay.milliseconds = 1000;
      remove_trailing_whitespace_on_save = false;
      restore_on_startup = "none";

      # --- Privacy / updates (nixpkgs build can't self-update anyway) ---
      telemetry = { diagnostics = false; metrics = false; };
      auto_update = false;
    };
  };
}
