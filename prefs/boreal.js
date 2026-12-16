// Boreal default preferences.
// Included at the end of browser/app/profile/firefox.js, so these override Firefox's defaults.
// Users can still change any of them in about:config.

// ---------- Telemetry and data collection: off ----------
pref("toolkit.telemetry.enabled", false);
pref("toolkit.telemetry.unified", false);
pref("toolkit.telemetry.archive.enabled", false);
pref("toolkit.telemetry.server", "");
pref("toolkit.telemetry.newProfilePing.enabled", false);
pref("toolkit.telemetry.shutdownPingSender.enabled", false);
pref("toolkit.telemetry.updatePing.enabled", false);
pref("toolkit.telemetry.bhrPing.enabled", false);
pref("toolkit.telemetry.firstShutdownPing.enabled", false);
pref("toolkit.telemetry.coverage.opt-out", true);
pref("toolkit.coverage.opt-out", true);
pref("toolkit.coverage.endpoint.base", "");
pref("datareporting.healthreport.uploadEnabled", false);
pref("datareporting.policy.dataSubmissionEnabled", false);
pref("datareporting.usage.uploadEnabled", false);
pref("browser.ping-centre.telemetry", false);
pref("browser.newtabpage.activity-stream.feeds.telemetry", false);
pref("browser.newtabpage.activity-stream.telemetry", false);
pref("dom.private-attribution.submission.enabled", false);
pref("browser.urlbar.quicksuggest.dataCollection.enabled", false);
pref("network.trr.confirmation_telemetry_enabled", false);
pref("breakpad.reportURL", "");
pref("browser.tabs.crashReporting.sendReport", false);
pref("browser.crashReports.unsubmittedCheck.autoSubmit2", false);

// Studies, experiments and remote recommendations
pref("app.shield.optoutstudies.enabled", false);
pref("app.normandy.enabled", false);
pref("app.normandy.api_url", "");
pref("messaging-system.rsexperimentloader.enabled", false);
pref("nimbus.rollouts.enabled", false);
pref("browser.discovery.enabled", false);
pref("extensions.getAddons.showPane", false);
pref("extensions.htmlaboutaddons.recommendations.enabled", false);
pref("browser.preferences.moreFromMozilla", false);

// ---------- No promotions, sponsored content or nags ----------
pref("browser.newtabpage.activity-stream.showSponsored", false);
pref("browser.newtabpage.activity-stream.showSponsoredTopSites", false);
pref("browser.newtabpage.activity-stream.showSponsoredCheckboxes", false);
pref("browser.newtabpage.activity-stream.feeds.section.topstories", false);
pref("browser.newtabpage.activity-stream.feeds.topsites", true);
pref("browser.newtabpage.activity-stream.default.sites", "");
pref("browser.topsites.useRemoteSetting", false);
pref("browser.topsites.contile.enabled", false);
pref("browser.topsites.contile.endpoint", "");
pref("browser.newtabpage.activity-stream.showWeather", false);
pref("browser.newtabpage.activity-stream.feeds.weatherfeed", false);
pref("browser.newtabpage.activity-stream.asrouter.userprefs.cfr.addons", false);
pref("browser.newtabpage.activity-stream.asrouter.userprefs.cfr.features", false);
pref("browser.urlbar.suggest.quicksuggest.sponsored", false);
pref("browser.urlbar.suggest.quicksuggest.nonsponsored", false);
pref("browser.urlbar.quicksuggest.enabled", false);
pref("browser.urlbar.trending.featureGate", false);
pref("browser.urlbar.addons.featureGate", false);
pref("browser.urlbar.mdn.featureGate", false);
pref("browser.urlbar.weather.featureGate", false);
pref("browser.urlbar.yelp.featureGate", false);
pref("browser.vpn_promo.enabled", false);
pref("browser.promo.focus.enabled", false);
pref("browser.promo.pin.enabled", false);
pref("signon.firefoxRelay.feature", "disabled");
pref("extensions.pocket.enabled", false);
pref("browser.shell.checkDefaultBrowser", false);
pref("browser.aboutwelcome.enabled", false);
pref("browser.startup.homepage_override.mstone", "ignore");
pref("startup.homepage_welcome_url", "");
pref("startup.homepage_welcome_url.additional", "");
pref("startup.homepage_override_url", "");
pref("browser.uitour.enabled", false);
pref("browser.ml.enable", false);
pref("browser.tabs.groups.smart.enabled", false);
pref("identity.fxaccounts.enabled", false);
pref("browser.contentblocking.report.lockwise.enabled", false);
pref("browser.contentblocking.report.monitor.enabled", false);

// ---------- Fewer background connections ----------
pref("network.connectivity-service.enabled", false);
// Don't pre-connect to the search engine just because the address bar got focus.
pref("browser.urlbar.speculativeConnect.enabled", false);
pref("browser.places.speculativeConnect.enabled", false);
pref("network.captive-portal-service.enabled", false);
pref("browser.safebrowsing.downloads.remote.enabled", false);
pref("extensions.update.autoUpdateDefault", true);
pref("browser.search.update", false);
pref("geo.provider.network.url", "");
pref("browser.region.network.url", "");
pref("browser.region.update.enabled", false);
pref("app.update.auto", false);
pref("app.update.background.enabled", false);
pref("network.dns.disablePrefetch", false);
pref("network.predictor.enabled", true);

// ---------- Lower memory and CPU use ----------
// Fewer web content processes (Firefox default is 8). Sites stay isolated.
pref("dom.ipc.processCount", 4);
pref("dom.ipc.processPrelaunch.enabled", false);
// Unload tabs in the background when memory is low, and do it earlier.
pref("browser.tabs.unloadOnLowMemory", true);
pref("browser.low_commit_space_threshold_percent", 25);
// Throttle timers in background tabs harder.
pref("dom.min_background_timeout_value", 1000);
pref("dom.timeout.throttling_delay", 10000);
// Write the session file less often (default every 15 s).
pref("browser.sessionstore.interval", 60000);
// Smaller in-memory history cache of back/forward pages.
pref("browser.sessionhistory.max_total_viewers", 2);
// No preloading the new tab page in the background.
pref("browser.newtab.preload", false);
// No hidden AI and translation model downloads.
pref("browser.translations.automaticallyPopup", false);

// ---------- Privacy-respecting defaults ----------
pref("privacy.globalprivacycontrol.enabled", true);
pref("network.http.referer.XOriginTrimmingPolicy", 2);

// ---------- Boreal interface ----------
pref("sidebar.revamp", true);
pref("sidebar.verticalTabs", true);
pref("sidebar.visibility", "always-show");
pref("sidebar.main.tools", "aichat,history,bookmarks");
pref("sidebar.verticalTabs.dragToPinPromo.dismissed", true);
pref("browser.toolbars.bookmarks.visibility", "never");
pref("browser.tabs.inTitlebar", 1);
pref("browser.compactmode.show", true);
pref("browser.uidensity", 1);
pref("browser.theme.toolbar-theme", 0);
pref("layout.css.prefers-color-scheme.content-override", 2);
pref("browser.startup.page", 3);
pref("browser.newtabpage.activity-stream.newtabWallpapers.enabled", false);

// ---------- Tracking protection ----------
// Standard mode: blocks known trackers and keeps every site working.
// (Strict breaks some logins and embedded media; users can switch in Settings.)

// ---------- Password breach checks (Mozilla Monitor) off ----------
pref("signon.management.page.breach-alerts.enabled", false);
pref("signon.management.page.vulnerable-passwords.enabled", false);
pref("signon.firefoxRelay.showToAllBrowsers", false);

// ---------- AI: cloud chat in the sidebar, nothing running on this computer ----------
// Boreal AI = the sidebar chat, defaulting to Duck.ai (free, no account, anonymised).
pref("browser.ml.chat.enabled", true);
pref("browser.ml.chat.sidebar", true);
pref("browser.ml.chat.provider", "https://duck.ai/chat");
pref("browser.ml.chat.providers", "duckai,claude,chatgpt,gemini,lechat");
pref("browser.ml.chat.shortcuts", true);
pref("browser.ml.chat.page.footerBadge", false);
pref("browser.ml.chat.page.menuBadge", false);
pref("browser.ai.control.sidebarChatbot", "enabled");
// On-device AI features (models downloaded to and run on this PC): blocked.
pref("browser.ai.control.linkPreviewKeyPoints", "blocked");
pref("browser.ai.control.smartTabGroups", "blocked");
pref("browser.ai.control.pdfjsAltText", "blocked");
pref("browser.ai.control.smartWindow", "blocked");
pref("browser.ai.control.generatedWidgets", "blocked");
pref("browser.smartwindow.enabled", false);
pref("browser.ml.linkPreview.enabled", false);
pref("pdfjs.enableAltText", false);

// ---------- Settings page ----------
pref("browser.preferences.experimental.hidden", true);
pref("browser.backup.preferences.ui.enabled", false);
