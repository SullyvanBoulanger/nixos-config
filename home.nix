{ lib, pkgs, inputs, ... }:
{
  imports = [
    inputs.umbriel.homeModules.default
    inputs.luciole.homeModules.default
  ];

  home = {
    packages = with pkgs; [
      hello
    ];

    username = "sully";
    homeDirectory = "/home/sully";

    stateVersion = "26.11";
  };

  programs.kitty = lib.mkForce {
  	enable = true;
  	settings = {
  	  confirm_os_window_close = 0;
  	  dynamic_background_opacity = true;
  	  enable_audio_bell = false;
  	  background_opacity = "0.7";
  	  background_blur = 5;
  	};
  };

  programs.luciole = {
  	enable = true;
  	settings = {
  	  browser.background_opacity = 0.5;
  	};
  };

  programs.noctalia = {
    enable = true;
    settings = {
      shell = {
        animation = {
      	  enabled = true;
      	  speed = 1.5;
        };

	    setup_wizard_enabled = false;
        settings_window_translucent = true;
      
		corner_radius_scale = 0;
		panel = {
		  transparency_mode = "glass";
		  control_center_placement = "floating";
		  control_center_position = "center";
		  launcher_placement = "floating";
		  launcher_position = "center";
		  wallpaper_placement = "floating";
		  wallpaper_position = "center";
		  session_placement = "floating";
		  session_position = "center";
		  clipboard_placement = "floating";
		  clipboard_position = "center";
		  polkit_placement = "floating";
		  polkit_position = "center";
		};

		session.actions = [
			{
				action = "lock";
				shortcut = "Ampersand";
			}
			{
				action = "logout";
				shortcut = "Eacute";
			}
			{
				action = "lock_and_suspend";
				shortcut = "Quotedbl";
			}
			{
				action = "reboot";
				shortcut = "Apostrophe";
			}
			{
				action = "shutdown";
				shortcut = "ParenLeft";
			}									
		];

		greeter_sync = {
		  auto_sync = true;
		  privilege_command = "kitty -e pkexec";			
		};
      };

      theme = {
      	mode = "dark";
      	source = "wallpaper";
      	terminal_colors = "palette";
      	wallpaper_scheme = "soft";
      	sync_color_scheme = true;

      	templates = {
          enable_builtin_templates = true;
          builtin_ids = [ "umbriel" "luciole" "kitty" ];
          enable_community_templates = true;
          community_ids = [ "micro" "pywalfox" "fzf" "oh-my-posh" "discord" ];
     	};
      };

      bar.default = {
        background_opacity = 0.25;
      	padding = 20;
      	radius = 0;
      	concave_edge_corners = false;
      	margin_ends = 0;

      	start = [ "workspaces" ];
      	center = [ "clock" ];
      	end = [ "media" "network" "bluetooth" "volume" "battery" "session" ];
      };

      widget = {
        battery = {
          hide_when_plugged = true;
          hide_when_full = true;
        };
      	media = {
      	  art_size = 32;
      	  max_length = 320;
      	  hide_when_no_media = true;
      	  hide_when_idle = true;
      	  hide_artist = true;
      	};
      	network = {
      	  show_label = false;
      	};
      	notifications = {
      	  hide_when_no_unread = true;
      	};
      };

      control_center = {
      	width = 1280;
      	hidden_tabs = [ "weather" ];
      };

      lockscreen = {
      	transition = [ "fade" "zoom" ];
      	transition_duration = 750;
      	edge_smoothness = 0;
      	blur_intensity = 0;
      	tint_intensity = 0;
      };

      wallpaper = {
      	transition = [ "fade" "zoom" ];
      	transition_duration = 750;
      };
    };
  };

  programs.umbriel = {
    enable = true;
    settings = {
      general.autostart = [ "noctalia" ];
      general.show_cheatsheet = false;
      input.keyboard.layout = "fr";
      layout = {
      	gap = 0;
      	scrolling = {
      	  default_extent_fraction = 0.5;
      	};
      };
      appearance = {
      	corner_radius = 0;
      };
      keybinds = {
        "Mod+Return" = "spawn kitty";
        "Mod+Q" = "window-close";
        "Mod+B" = "spawn firefox";
        "Mod+L" = "spawn noctalia msg session lock";
        "Mod+O" = "overview-toggle";
        "Mod+W" = "spawn noctalia msg panel-toggle wallpaper";
        "Mod+S" = "spawn noctalia msg panel-toggle session";
        "Mod+C" = "spawn noctalia msg panel-toggle control-center";
        "Mod+V" = "spawn noctalia msg panel-toggle clipboard";
        "Mod+E" = "spawn luciole";
        "Mod" = "spawn noctalia msg panel-toggle launcher";
        "Print" = "spawn noctalia msg screenshot-region --pick --freeze-screen";

        # Media, volume and brightness keys from any input device, routed through the
        # Noctalia shell so its OSDs show. Safe while the session is locked.
        # https://docs.noctalia.dev/noctalia/compositor-settings/umbriel
        "XF86AudioRaiseVolume" = "spawn noctalia msg volume-up";
        "XF86AudioLowerVolume" = "spawn noctalia msg volume-down";
        "XF86AudioMute" = "spawn noctalia msg volume-mute";
        "XF86AudioPlay" = "spawn noctalia msg media toggle";
        "XF86AudioNext" = "spawn noctalia msg media next";
        "XF86AudioPrev" = "spawn noctalia msg media previous";
        "XF86MonBrightnessUp" = "spawn noctalia msg brightness-up";
        "XF86MonBrightnessDown" = "spawn noctalia msg brightness-down";

        # Focus and movement
        "Mod+Left" = "window-focus-left";
        "Mod+Down" = "window-focus-down";
        "Mod+Up" = "window-focus-up";
        "Mod+Right" = "window-focus-right";
        "Mod+Shift+Left" = "column-move-left";
        "Mod+Shift+Down" = "window-move-down";
        "Mod+Shift+Up" = "window-move-up";
        "Mod+Shift+Right" = "column-move-right";

        # Window state and layout
        "Mod+P" = "window-toggle-pinned";
        "Mod+M" = "window-toggle-maximize-to-edges";
        "Mod+F" = "window-toggle-fullscreen";
        "Mod+Shift+F" = "window-toggle-maximize";
        "Mod+Alt+F" = "window-toggle-windowed-fullscreen";
        "Mod+ParenRight" = "window-modify-primary-extent -0.02";
        "Mod+Equal" = "window-modify-primary-extent +0.02";
        "Mod+Shift+ParenRight" = "window-modify-secondary-extent -0.02";
        "Mod+Shift+Equal" = "window-modify-secondary-extent +0.02";
        "Mod+Comma" = "window-consume-or-expel-left";
        "Mod+SemiColon" = "window-consume-or-expel-right";
        "Mod+Alt+Right" = "column-focus-tab-next";
        "Mod+Alt+Left" = "column-focus-tab-previous";
        "Mod+Shift+WheelUp" = "zoom-in";
        "Mod+Shift+WheelDown" = "zoom-out";
        "Alt+Tab" = "window-switcher-hold";
        "Alt+Shift+Tab" = "window-switcher-hold reverse";

        # Workspaces
        "Mod+Ampersand" = "workspace-switch --index 1";
        "Mod+Eacute" = "workspace-switch --index 2";
        "Mod+Quotedbl" = "workspace-switch --index 3";
        "Mod+Apostrophe" = "workspace-switch --index 4";
        "Mod+ParenLeft" = "workspace-switch --index 5";
        "Mod+Minus" = "workspace-switch --index 6";
        "Mod+Egrave" = "workspace-switch --index 7";
        "Mod+Underscore" = "workspace-switch --index 8";
        "Mod+Ccedilla" = "workspace-switch --index 9";
        "Mod+Shift+1" = "window-move-to-workspace --index 1";
        "Mod+Shift+2" = "window-move-to-workspace --index 2";
        "Mod+Shift+3" = "window-move-to-workspace --index 3";
        "Mod+Shift+4" = "window-move-to-workspace --index 4";
        "Mod+Shift+5" = "window-move-to-workspace --index 5";
        "Mod+Shift+6" = "window-move-to-workspace --index 6";
        "Mod+Shift+7" = "window-move-to-workspace --index 7";
        "Mod+Shift+8" = "window-move-to-workspace --index 8";
        "Mod+Shift+9" = "window-move-to-workspace --index 9";
      };
    };
  };

  programs.git = {
  	enable = true;
  	settings = {
  	  user = {
  	  	email = "sullyvanboulanger@gmail.com";
  	  	name = "Sullyvan Boulanger";
  	  };

  	  color.ui = "auto";

  	  core = {
  	  	editor = "micro";
  	  	longpaths = true;
  	  	ignorecase = true;
  	  };

  	  push = {
  	  	default = "upstream";
  	  	autoSetupRemote = true;
  	  };

  	  pull.rebase = true;
  	  fetch.prune = true;
	  rebase.autoStash = true;
	  branch.autosetuprebase = "always";
	  alias = {
	  	"st" = "status";
        "co" = "checkout";
        "ci" = "commit -m";
        "ca" = "commit --amend";
        "arc" = "!f() { git add . && git rebase --continue; }; f";
        "ra" = "rebase --abort";
        "rc" = "rebase --continue";
        "br" = "branch";
        "undo" = "reset --soft HEAD^";                   # undo the last commit to change file into
        "redo" = "commit -c ORIG_HEAD";                  # redo the last commit (and place the file added)
        "ls" = "ls-tree --name-only HEAD";               # list versioned files
        "tree" = "log --graph --oneline --all --pretty=format:'%C(yellow)%h%Creset -%Cred%d%Creset %s %Cgreen%cr%Creset %C(cyan)<%an>%Creset'";
        "mtree" = "tree --author=\"Boulanger\"";         # list all commit for me
	  };
  	};
  };
}
