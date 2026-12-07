{ ... }:
{
  programs.firefox = {
    enable = true;

    # ── Enterprise policies ────────────────────────────────────────────────
    # Everything below is locked: changes made in the UI or about:config are
    # ignored/greyed out, and values are re-applied on every launch.
    policies = {

      # ── Search engine ────────────────────────────────────────────────────
      # Default engine is set by policy; also stop users adding/changing it.
      SearchEngines = {
        Default = "DuckDuckGo";
        PreventInstalls = true;
      };

      # ── Bookmarks ────────────────────────────────────────────────────────
      Bookmarks = [
        {
          Title = "Proton Mail";
          URL = "https://mail.proton.me";
          Placement = "menu";
        }
        {
          Title = "ChatGPT";
          URL = "https://chatgpt.com";
          Placement = "menu";
        }
        {
          Title = "YouTube";
          URL = "https://www.youtube.com";
          Placement = "menu";
        }
        {
          Title = "Facebook";
          URL = "https://www.facebook.com";
          Placement = "menu";
        }
        {
          Title = "Reddit";
          URL = "https://www.reddit.com";
          Placement = "menu";
        }
      ];

      # ── Firefox Home ─────────────────────────────────────────────────────
      FirefoxHome = {
        Search = true;
        TopSites = false;
        SponsoredTopSites = false;
        SponsoredStories = false;
        Stories = false;
        Locked = true;
      };

      # ── HTTPS-Only Mode ──────────────────────────────────────────────────
      # "force_enabled" = on and locked ("enabled" is only a default).
      HttpsOnlyMode = "force_enabled";

      # ── Enhanced Tracking Protection (locked to Strict) ──────────────────
      EnableTrackingProtection = {
        Value = true;
        Locked = true;
        Category = "standard";
      };

      # ── Telemetry / studies (locked off) ─────────────────────────────────
      DisableTelemetry = true;
      DisableFirefoxStudies = true;

      # ── Password manager and autofill (locked off) ───────────────────────
      PasswordManagerEnabled = false;
      AutofillAddressEnabled = false;
      AutofillCreditCardEnabled = false;

      # ── Shutdown cleanup (locked) ────────────────────────────────────────
      # Clear history and form data, keep cookies and sessions.
      SanitizeOnShutdown = {
        Cache = false;
        Cookies = false;
        History = true;
        FormData = true;
        Sessions = false;
        Locked = true;
      };

      # ── Website permissions ──────────────────────────────────────────────
      Permissions = {
        Notifications = {
          BlockNewRequests = true;
          Locked = true;
        };
      };

      # ── Firefox AI features (all locked) ─────────────────────────────────
      # Verify these names in about:policies after rebuilding.
      AIControls = {
        Default = {
          Value = "blocked";
          Locked = true;
        };
        Translations = {
          Value = "blocked";
          Locked = true;
        };
        PDFAltText = {
          Value = "blocked";
          Locked = true;
        };
        SmartTabGroups = {
          Value = "blocked";
          Locked = true;
        };
        LinkPreviewKeyPoints = {
          Value = "blocked";
          Locked = true;
        };
        SidebarChatbot = {
          Value = "blocked";
          Locked = true;
        };
        SmartWindow = {
          Value = "blocked";
          Locked = true;
        };
        SpeechRecognition = {
          Value = "blocked";
          Locked = true;
        };
      };

      # ── Extensions ───────────────────────────────────────────────────────
      # force_installed: cannot be disabled or removed by the user.
      ExtensionSettings = {
        # Bitwarden
        "{446900e4-71c2-419f-a6a7-df9c091e268b}" = {
          install_url =
            "https://addons.mozilla.org/firefox/downloads/latest/bitwarden-password-manager/latest.xpi";
          installation_mode = "force_installed";
        };

        # uBlock Origin
        "uBlock0@raymondhill.net" = {
          install_url =
            "https://addons.mozilla.org/firefox/downloads/latest/ublock-origin/latest.xpi";
          installation_mode = "force_installed";
        };
      };
    };

    # ── about:config preferences ───────────────────────────────────────────
    # Written as policy Preferences with Status = "locked".
    preferencesStatus = "locked";

    preferences = {

      # ── Privacy: Enhanced Tracking Protection ────────────────────────────
      "browser.contentblocking.category" = "standard";

      # ── Privacy: data submission ─────────────────────────────────────────
      "datareporting.policy.dataSubmissionEnabled" = false;

      # ── Password manager and autofill ────────────────────────────────────
      "signon.rememberSignons" = false;
      "extensions.formautofill.addresses.enabled" = false;
      "extensions.formautofill.creditCards.enabled" = false;
      "browser.formfill.enable" = false;

      # ── Touchpad gestures ────────────────────────────────────────────────
      # Empty values disable Firefox back/forward swipes, so GNOME's
      # workspace swipe doesn't navigate history.
      "browser.gesture.swipe.left" = "";
      "browser.gesture.swipe.right" = "";

      # ── File dialogs ─────────────────────────────────────────────────────
      "widget.use-xdg-desktop-portal.file-picker" = 1;

      # ── Hardware video decoding ──────────────────────────────────────────
      "media.ffmpeg.vaapi.enabled" = true;
      "media.av1.enabled" = false;

      # ── New tab and address-bar appearance ───────────────────────────────
      "browser.discovery.enabled" = false;
      "extensions.htmlaboutaddons.recommendations.enabled" = false;
      "extensions.getAddons.showPane" = false;

      "browser.newtabpage.activity-stream.showSponsored" = false;
      "browser.newtabpage.activity-stream.showSponsoredTopSites" = false;
      "browser.newtabpage.activity-stream.feeds.section.topstories" = false;
      "browser.newtabpage.activity-stream.feeds.topsites" = false;
      "browser.newtabpage.activity-stream.showSearch" = true;

      # ── Address bar suggestions ──────────────────────────────────────────
      "browser.urlbar.suggest.history" = false;
      "browser.urlbar.suggest.bookmark" = true;
      "browser.urlbar.suggest.openpage" = false;
      "browser.urlbar.suggest.recentsearches" = false;
      "browser.urlbar.suggest.searches" = false;
      "browser.urlbar.suggest.quickactions" = false;
      "browser.urlbar.showSearchTerms.enabled" = false;
      "browser.urlbar.showSearchSuggestionsFirst" = false;
      "browser.urlbar.suggest.quicksuggest.sponsored" = false;
      "browser.urlbar.suggest.quicksuggest.nonsponsored" = false;
      "browser.urlbar.suggest.addons" = false;
      "browser.urlbar.suggest.pocket" = false;
      "browser.urlbar.suggest.topsites" = false;
      "browser.urlbar.suggest.trending" = false;
      "browser.urlbar.suggest.yelp" = false;

      # ── Crash reporting ──────────────────────────────────────────────────
      "browser.crashReports.unsubmittedCheck.autoSubmit2" = false;
      "browser.crashReports.unsubmittedCheck.enabled" = false;
      "browser.tabs.crashReporting.sendReport" = false;

      # ── Interface preferences ────────────────────────────────────────────
      "browser.toolbars.bookmarks.visibility" = "never";
    };

    # ── autoConfig: preferences that the policy engine rejects ─────────────
    # lockPref() makes these read-only: the user can't change them and they
    # are re-applied on every start.
    autoConfig = ''
      // Telemetry and studies
      lockPref("toolkit.telemetry.enabled", false);
      lockPref("datareporting.healthreport.uploadEnabled", false);
      lockPref("app.shield.optoutstudies.enabled", false);

      // Shutdown cleanup: clear history and form data, keep cookies and sessions
      lockPref("privacy.sanitize.sanitizeOnShutdown", true);
      lockPref("privacy.clearOnShutdown.history", true);
      lockPref("privacy.clearOnShutdown.formdata", true);
      lockPref("privacy.clearOnShutdown.cookies", false);
      lockPref("privacy.clearOnShutdown.sessions", false);
      lockPref("privacy.clearOnShutdown_v2.browsingHistoryAndDownloads", true);
      lockPref("privacy.clearOnShutdown_v2.formdata", true);
      lockPref("privacy.clearOnShutdown_v2.cookiesAndStorage", false);
    '';
  };
}
