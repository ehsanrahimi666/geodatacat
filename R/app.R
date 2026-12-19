#' Search the catalogue in an interactive app
#'
#' Starts a Shiny app in the browser: type words, a search alias or a DOI
#' (with the syntax of [gd_search()]), narrow the results by theme, data type,
#' platform, region, bounding box, resolution, period, licence and access, look
#' at them on a map, open the datasets, and download the results as CSV,
#' GeoJSON or citation records (RIS or BibTeX). The app uses the cached
#' catalogue release (see [gd_download()]) or, without one, the example
#' subset. Needs the shiny package.
#'
#' @param data A catalogue data frame, by default [gd_catalogue()].
#' @param launch Logical. Start the app; with `FALSE`, the app object is
#'   returned without starting it.
#' @param ... Further arguments passed to [shiny::runApp()].
#' @return The app object (invisibly when started).
#' @examples
#' \dontrun{
#' gd_app()
#' }
#' @export
gd_app <- function(data = gd_catalogue(), launch = interactive(), ...) {
  if (!requireNamespace("shiny", quietly = TRUE)) {
    stop("The app needs the shiny package: install.packages(\"shiny\").", call. = FALSE)
  }
  check_columns(data, c("title", "link", "year", "themes", "data_types", "platforms", "regions", "access_route",
                        "licence_class", "record_class", "resolution_m", "west", "south", "east", "north"), "gd_app()")
  values <- function(col) {
    v <- unique(trimws(unlist(strsplit(chr(data[[col]]), ";", fixed = TRUE))))
    sort(v[nzchar(v)])
  }
  years <- range(as_num(data$year), na.rm = TRUE)
  if (!all(is.finite(years))) years <- c(1950, as.numeric(format(Sys.Date(), "%Y")))
  years[1] <- max(years[1], 1900)
  ui <- shiny::fluidPage(
    shiny::tags$head(shiny::tags$style(shiny::HTML(paste(
      "body{font-family:system-ui,-apple-system,'Segoe UI',sans-serif;}",
      ".well{background:#eef4f4;border:none;} table a{color:#1B6F8C;} h2{color:#14524F;font-size:1.5rem;}")))),
    shiny::titlePanel("geodatacat: search a global catalogue of geospatial datasets"),
    shiny::sidebarLayout(
      shiny::sidebarPanel(width = 3,
        shiny::textInput("query", "Words, alias or DOI", placeholder = "e.g. DEM, \"land cover\" Africa, glacier*"),
        shiny::radioButtons("fields", "Search in", c("Titles, keywords and descriptions" = "all", "Titles only" = "title"),
                            inline = FALSE),
        shiny::checkboxInput("core", "Core set only (layers, products and observation networks)", TRUE),
        shiny::selectInput("theme", "Themes", values("themes"), multiple = TRUE),
        shiny::selectInput("type", "Data types", values("data_types"), multiple = TRUE),
        shiny::selectInput("platform", "Platforms", values("platforms"), multiple = TRUE),
        shiny::selectInput("region", "Continents", values("regions"), multiple = TRUE),
        shiny::textInput("bbox", "Bounding box (west, south, east, north)", placeholder = "e.g. 124, 33, 131, 39"),
        shiny::radioButtons("bbox_mode", "Entries that", c("intersect the box" = "intersects",
                                                           "cover the whole box" = "contains",
                                                           "lie within the box" = "within"), inline = FALSE),
        shiny::textInput("resolution", "Resolution in metres (finest, coarsest)", placeholder = "e.g. 0, 100"),
        shiny::textInput("period", "Years covered (first, last)", placeholder = "e.g. 2000, 2020"),
        shiny::selectInput("access", "Access", values("access_route"), multiple = TRUE),
        shiny::checkboxInput("open_licence", "Open licence (CC0, public domain, CC BY, other open)", FALSE),
        shiny::sliderInput("years", "Publication years", min = years[1], max = years[2], value = years, sep = ""),
        shiny::selectInput("sort", "Order", c("rank", "newest", "oldest", "citations", "downloads", "resolution", "title")),
        shiny::numericInput("show", "Rows shown", 200, min = 10, max = 5000, step = 50),
        shiny::downloadButton("csv", "CSV"), shiny::downloadButton("geojson", "GeoJSON"),
        shiny::downloadButton("ris", "RIS"), shiny::downloadButton("bib", "BibTeX")),
      shiny::mainPanel(width = 9,
        shiny::textOutput("count"),
        shiny::plotOutput("map", height = "330px"),
        shiny::tags$hr(),
        shiny::tableOutput("table"))))
  pair <- function(txt, n) {
    if (!nzchar(trimws(txt))) return(NULL)
    v <- suppressWarnings(as.numeric(strsplit(txt, "[,; ]+")[[1]]))
    v <- v[!is.na(v)]
    if (length(v) != n) stop("Give ", n, " numbers separated by commas.", call. = FALSE)
    v
  }
  server <- function(input, output, session) {
    result <- shiny::reactive({
      q <- trimws(input$query)
      fields <- if (identical(input$fields, "title")) "title" else c("title", "keywords", "description")
      out <- tryCatch({
        x <- if (nzchar(q)) suppressMessages(gd_search(q, data = data, fields = fields)) else data
        x <- gd_filter(x, theme = nz(input$theme), type = nz(input$type), platform = nz(input$platform),
                       region = nz(input$region), access = nz(input$access), core = isTRUE(input$core),
                       open_licence = isTRUE(input$open_licence), bbox = pair(input$bbox, 4),
                       bbox_mode = input$bbox_mode, resolution = pair(input$resolution, 2),
                       period = pair(input$period, 2),
                       years = if (isTRUE(all.equal(as.numeric(input$years), as.numeric(years)))) NULL else input$years)
        gd_sort(x, input$sort)
      }, error = function(e) e)
      shiny::validate(shiny::need(!inherits(out, "error"), if (inherits(out, "error")) conditionMessage(out) else ""))
      out
    })
    output$count <- shiny::renderText({
      x <- result()
      paste0(format(nrow(x), big.mark = ","), " entries (", format(sum(x$core %in% c(TRUE, "TRUE")), big.mark = ","),
             " in the core set)")
    })
    output$map <- shiny::renderPlot({
      gd_map(result(), max = 3000)
    })
    output$table <- shiny::renderTable({
      n <- suppressWarnings(as.integer(input$show))
      if (is.na(n)) n <- 200L
      x <- utils::head(result(), max(10L, min(5000L, n)))
      if (!nrow(x)) return(NULL)
      esc <- function(s) {
        s <- gsub("&", "&amp;", chr(s), fixed = TRUE)
        s <- gsub("<", "&lt;", s, fixed = TRUE)
        s <- gsub(">", "&gt;", s, fixed = TRUE)
        gsub("\"", "&quot;", s, fixed = TRUE)
      }
      res <- as_num(x$resolution_m)
      data.frame(Title = ifelse(grepl("^https?://", chr(x$link)),
                                paste0('<a href="', esc(x$link), '" target="_blank" rel="noopener">', esc(x$title), "</a>"),
                                esc(x$title)),
                 Year = esc(x$year), Themes = esc(gsub(";", ", ", x$themes)),
                 `Data types` = esc(gsub(";", ", ", x$data_types)),
                 Resolution = ifelse(is.na(res), "", ifelse(res >= 1000, paste0(signif(res / 1000, 3), " km"),
                                                            paste0(signif(res, 3), " m"))),
                 Regions = esc(gsub(";", ", ", x$regions)), Host = esc(x$host), Access = esc(x$access_route),
                 check.names = FALSE)
    }, sanitize.text.function = function(s) s, striped = TRUE, hover = TRUE, spacing = "s")
    output$csv <- shiny::downloadHandler(function() "geodatacat_results.csv",
                                         function(file) gd_export(result(), file, format = "csv"))
    output$geojson <- shiny::downloadHandler(function() "geodatacat_results.geojson",
                                             function(file) gd_export(result(), file, format = "geojson"))
    output$ris <- shiny::downloadHandler(function() "geodatacat_results.ris",
                                         function(file) gd_cite(result(), "ris", file = file))
    output$bib <- shiny::downloadHandler(function() "geodatacat_results.bib",
                                         function(file) gd_cite(result(), "bibtex", file = file))
  }
  app <- shiny::shinyApp(ui, server)
  if (launch) {
    shiny::runApp(app, ...)
    return(invisible(app))
  }
  app
}

#' NULL for empty selections
#' @noRd
nz <- function(v) if (length(v)) v else NULL
