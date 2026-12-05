/// NEXIS Mesh: the app is always dark and the map always light. Red light and
/// a custom theme, both picked on purpose, still apply.
const bool nexisAlwaysDark = true;
const bool nexisLightMap = true;

/// Hidden to keep the map uncluttered: the Local / Online switch (the map shows
/// what the radio hears) and the side button for auto-zoom to watched reports
/// (still on the Tactical screen's Watch tab).
const bool nexisNetworkMapSwitch = false;
const bool nexisAutoZoomButton = false;

/// The radio activity dot in the headers and the path trace menu items. Radio
/// stats, Path trace and Manual trace are in Settings instead.
const bool nexisDiagnosticsInHeader = false;

/// The live-traffic button over the map. Its switch stays in App settings.
const bool nexisLiveTrafficButton = false;

/// Tools grid entries that only repeat the header chat icon, the Tactical
/// tabs, the + button or the saved-maps button.
const bool nexisDuplicateTools = false;
