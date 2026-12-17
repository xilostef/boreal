// Boreal default preferences.
// Included at the end of browser/app/profile/firefox.js, so these override Firefox's defaults.
// Users can still change any of them in about:config.

// ---------- Telemetry and data collection: off and locked ----------
// Telemetry upload is also compiled out (no MOZ_TELEMETRY_REPORTING, no health report,
// no crash reporter, no Normandy). "locked" means no setting, add-on or remote
// experiment can switch any of these back on.
pref("toolkit.telemetry.enabled", false, locked);
pref("toolkit.telemetry.unified", false, locked);
pref("toolkit.telemetry.archive.enabled", false, locked);
pref("toolkit.telemetry.server", "", locked);
pref("toolkit.telemetry.newProfilePing.enabled", false, locked);
pref("toolkit.telemetry.shutdownPingSender.enabled", false, locked);
pref("toolkit.telemetry.updatePing.enabled", false, locked);
pref("toolkit.telemetry.bhrPing.enabled", false, locked);
pref("toolkit.telemetry.firstShutdownPing.enabled", false, locked);
pref("toolkit.telemetry.coverage.opt-out", true, locked);
pref("toolkit.coverage.opt-out", true, locked);
pref("toolkit.coverage.endpoint.base", "", locked);
pref("datareporting.healthreport.uploadEnabled", false, locked);
pref("datareporting.policy.dataSubmissionEnabled", false, locked);
pref("datareporting.usage.uploadEnabled", false, locked);
pref("browser.ping-centre.telemetry", false, locked);
pref("browser.newtabpage.activity-stream.feeds.telemetry", false, locked);
pref("browser.newtabpage.activity-stream.telemetry", false, locked);
pref("dom.private-attribution.submission.enabled", false, locked);
pref("browser.urlbar.quicksuggest.dataCollection.enabled", false, locked);
pref("network.trr.confirmation_telemetry_enabled", false, locked);
pref("breakpad.reportURL", "", locked);
pref("browser.tabs.crashReporting.sendReport", false, locked);
pref("browser.crashReports.unsubmittedCheck.autoSubmit2", false, locked);

// Studies, experiments and remote recommendations
pref("app.shield.optoutstudies.enabled", false, locked);
pref("app.normandy.enabled", false, locked);
pref("app.normandy.api_url", "", locked);
pref("messaging-system.rsexperimentloader.enabled", false, locked);
pref("nimbus.rollouts.enabled", false, locked);
pref("browser.discovery.enabled", false, locked);
pref("extensions.getAddons.showPane", false, locked);
pref("extensions.htmlaboutaddons.recommendations.enabled", false, locked);
pref("browser.preferences.moreFromMozilla", false, locked);

// More data-sending endpoints, blanked and locked
pref("toolkit.telemetry.reportingpolicy.firstRun", false, locked);
pref("toolkit.telemetry.dap_enabled", false, locked);
pref("toolkit.telemetry.dap.leader.url", "", locked);
pref("toolkit.telemetry.dap.helper.url", "", locked);
pref("toolkit.telemetry.pioneer-new-studies-available", false, locked);
pref("browser.urlbar.merino.endpointURL", "", locked);
pref("browser.search.serpEventTelemetryCategorization.enabled", false, locked);
pref("browser.newtabpage.activity-stream.discoverystream.endpoints", "", locked);
pref("browser.newtabpage.activity-stream.unifiedAds.endpoint", "", locked);
pref("browser.newtabpage.activity-stream.telemetry.privatePing.enabled", false, locked);
pref("privacy.trackingprotection.emailtracking.data_collection.enabled", false, locked);
pref("dom.security.unexpected_system_load_telemetry_enabled", false, locked);
pref("security.ssl.errorReporting.enabled", false, locked);
pref("security.certerrors.mitm.priming.enabled", false, locked);
pref("ui.new-webcompat-reporter.enabled", false, locked);
pref("extensions.webcompat-reporter.enabled", false, locked);
pref("app.normandy.first_run", false, locked);
pref("nimbus.enabled", false, locked);
pref("messaging-system.askForFeedback", false, locked);
pref("browser.aboutwelcome.didSeeFinalScreen", true);
// Daily add-on metadata check would send the list of installed add-ons to Mozilla.
pref("extensions.getAddons.cache.enabled", false, locked);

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
// No in-memory copies of pages for back/forward (they reload from cache instead).
pref("browser.sessionhistory.max_total_viewers", 0);
// Memory Saver (patch 0009): unload tabs not viewed for this many minutes (0 = off).
// Never unloads the current tab, tabs playing media, in a call, picture-in-picture or private tabs.
pref("boreal.tabs.unloadAfterMinutes", 10);
// One process per site at most (Firefox allows up to 4 for busy sites); sites stay isolated.
pref("dom.ipc.processCount.webIsolated", 1);
// Caps on in-memory caches (Firefox sizes these from installed RAM, up to 2 GB for images).
pref("image.mem.surfacecache.max_size_kb", 262144);
pref("browser.cache.memory.capacity", 32768);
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

// ---------- Tracking protection: Strict ----------
// Patch 0007 selects Firefox's Strict mode on a profile's first run (Settings shows "Strict";
// Standard and Custom stay selectable). If a site misbehaves, turn protection off for that
// site from the shield in the address bar.
// Beyond Strict
pref("dom.security.https_first", true);
pref("privacy.partition.network_state.ocsp_cache", true);
pref("browser.send_pings", false);
pref("network.IDN_show_punycode", true);

// ---------- Extensions ----------
// The extensions panel's button opens the add-on store; Settings manages installed ones.
pref("boreal.extensions.storeURL", "https://addons.mozilla.org/firefox/extensions/");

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
