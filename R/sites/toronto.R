# =============================================================================
# Site: Toronto (Ontario, Canada), via NOAA GHCN-Daily.
#
# The reference series, labelled "Toronto", splices two GHCN station IDs that
# are one physical record: Environment Canada's downtown Toronto station
# (CAN06158350, 1840-01-01 -> 2003-06-30) and its renamed continuation
# "Toronto City" (CAN06158355, 2003-07-01 ->). Both carry the same coordinates
# (43.6667 N, 79.4 W) and elevation (112.5 m) in ghcnd-stations.txt. The result
# is a gap-free daily record back to 1840 — 185 complete years through 2025
# (verified per-year against the daily files, not just the inventory span).
# The two IDs overlap for 383 days (2002-06-04 -> 2003-06-30); over that year
# TMAX agrees to -0.2 degC on average and TMIN differs by +0.6 degC (the older
# ID warmer), a small step for one year of overlap that this pipeline does not
# adjust. The splice takes the older ID up to its last day and the newer one
# after it, as for Santa Fe (R/sources/noaa.R).
#
# Toronto Pearson International Airport, 19 km west of downtown, is the
# local comparison: CAN06158733 (1937-01-01 -> 2013-06-13) spliced onto its
# successor CAN06158731 "Toronto Intl A" (2013-06-14 ->), same airport, same
# coordinates (43.677 N, 79.631 W, 173.4 m). Only 1939 (243 days) and 1993
# (310 days) fall under the 330-day completeness bar.
#
# Why not the alternatives, briefly:
#   * CAN06158665 / 667 / 359 Toronto Island A and City Centre (the island
#     airport, 1957 -> present across three IDs): shorter than Pearson and on
#     the lake shore, so a poorer match for the downtown reference.
#   * CAN0615HMAK / CAN06158410 / CAN06158409 Toronto Buttonville A
#     (1986 -> 2023, three IDs): shorter, and well north of the city.
#   * The many "TORONTO <suburb>" IDs (Downsview, Scarborough, Etobicoke ...):
#     short or interrupted; none beats the downtown record.
# =============================================================================

SITE <- list(
  key    = "toronto",
  source = "noaa",

  paths = list(
    raw       = "data/raw/toronto",
    processed = "data/processed/toronto",
    outputs   = "outputs/toronto",
    figures   = "outputs/toronto/figures"
  ),

  stations = c(
    "CAN06158355" = "Toronto",
    "CAN06158731" = "Toronto Pearson Airport"
  ),
  reference_station = "Toronto",
  local_station      = "Toronto Pearson Airport",
  local_has_temp     = TRUE,
  local_relation_clause = "is Toronto Pearson International Airport, 19 km west of downtown",
  local_rationale = paste(
    "Toronto Pearson International Airport (stations CAN06158733 and its successor",
    "CAN06158731), 19 km west of downtown, is the city's main airport station and",
    "provides the local comparison; its record starts in 1937. The reference series,",
    "labelled “Toronto”, splices the downtown station (CAN06158350, 1840–2003) with its",
    "renamed continuation “Toronto City” (CAN06158355, 2003–2026) — same coordinates,",
    "one continuous record back to 1840. Over their one-year overlap the older ID reads",
    "0.6 °C warmer in daily minima, a small unadjusted step."
  ),

  # Reference-station geography. Source: NOAA ghcnd-stations.txt, station CAN06158355.
  # Latitude drives the hemisphere test in the Köppen classification, so it
  # must be the real signed value, not a magnitude.
  latitude = 43.6667, longitude = -79.4, elevation_m = 112.5,

  city = "Toronto", region = "Ontario", country = "Canada",

  citation = list(
    source_name   = "NOAA (National Centers for Environmental Information)",
    dataset_label = "GHCN-Daily — Global Historical Climatology Network, daily summaries",
    scope_label   = "",
    url           = "https://www.ncei.noaa.gov/access/services/data/v1",
    licence       = "NOAA Open Data; Canadian observations originate with Environment and Climate Change Canada"
  ),

  # ---- source-specific fetch parameters (noaa.R) -----------------------------
  noaa = list(
    base_url = "https://www.ncei.noaa.gov/access/services/data/v1",
    stations = list(
      "CAN06158355" = list(start = "2003-07-01", end = "2030-12-31",
                            predecessor = list(id = "CAN06158350", start = "1840-01-01", end = "2003-06-30")),
      "CAN06158731" = list(start = "2013-06-14", end = "2030-12-31",
                            predecessor = list(id = "CAN06158733", start = "1937-01-01", end = "2013-06-13"))
    )
  )
)
