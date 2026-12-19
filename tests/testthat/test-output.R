cat <- suppressMessages(gd_catalogue())

test_that("maps are drawn to a file", {
  f <- tempfile(fileext = ".png")
  drawn <- gd_map(gd_filter(cat, core = TRUE), file = f)
  expect_true(file.exists(f))
  expect_true(all(c("entry_id", "west", "south", "east", "north") %in% names(drawn)))
})

test_that("exports write tables, citations and GeoJSON", {
  x <- utils::head(gd_filter(cat, core = TRUE), 20)
  f1 <- tempfile(fileext = ".csv")
  gd_export(x, f1)
  expect_equal(nrow(utils::read.csv(f1)), nrow(x))
  f2 <- tempfile(fileext = ".geojson")
  suppressMessages(gd_export(x, f2))
  g <- jsonlite::fromJSON(f2, simplifyVector = FALSE)
  expect_equal(g$type, "FeatureCollection")
  expect_true(length(g$features) <= nrow(x))
  ris <- gd_cite(x, "ris")
  expect_equal(sum(ris == "TY  - DATA"), nrow(x))
  bib <- gd_cite(x, "bibtex")
  expect_equal(sum(grepl("^@misc\\{", bib)), nrow(x))
  expect_error(gd_export(x, tempfile(fileext = ".xyz")), "Give `format`")
})

test_that("results can be browsed as an HTML page", {
  f <- gd_browse(utils::head(cat, 30), open = FALSE)
  expect_true(file.exists(f))
  expect_true(any(grepl("<table", readLines(f, warn = FALSE))))
})

test_that("the app object is created", {
  skip_if_not_installed("shiny")
  app <- gd_app(data = utils::head(cat, 200), launch = FALSE)
  expect_s3_class(app, "shiny.appobj")
})
