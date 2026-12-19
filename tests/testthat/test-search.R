cat <- suppressMessages(gd_catalogue())

test_that("free text finds words in titles, keywords and descriptions", {
  x <- gd_search("glacier*", data = cat)
  expect_gt(nrow(x), 0)
  txt <- tolower(paste(x$title, x$keywords, x$description))
  expect_true(all(grepl("glacier", txt)))
  expect_true(all(c("match", "in_title", "rank") %in% names(x)))
})

test_that("aliases expand abbreviations and stay case-sensitive for word-like acronyms", {
  x <- gd_search("DEM", data = cat)
  expect_gt(nrow(x), 0)
  expect_true(all(x$match == "alias"))
  txt <- paste(x$title, x$keywords, x$description)
  expect_true(all(grepl("DEMs?|DTMs?|DSMs?|(?i:digital (elevation|terrain|surface) models?|elevation models?)", txt,
                        perl = TRUE)))
  y <- gd_search("DEM", data = cat, aliases = FALSE)
  expect_true(nrow(y) >= 0)
})

test_that("phrases, OR and exclusions follow the query syntax", {
  a <- gd_search('"land cover"', data = cat)
  b <- gd_search('"land cover" -forest*', data = cat)
  expect_true(nrow(b) <= nrow(a))
  # the wildcard excludes words that begin with forest (deforestation remains)
  expect_false(any(grepl("(?<![a-z])forest", tolower(paste(b$title, b$keywords, b$description)), perl = TRUE)))
  c2 <- gd_search("rainfall OR precipitation", data = cat, aliases = FALSE)
  expect_true(all(grepl("rainfall|precipitation", tolower(paste(c2$title, c2$keywords, c2$description)))))
})

test_that("several queries combine with any or all", {
  any_q <- gd_search(c("snow", "glacier*"), data = cat)
  all_q <- gd_search(c("snow", "glacier*"), data = cat, combine = "all")
  expect_true(nrow(all_q) <= nrow(any_q))
  expect_true("query" %in% names(any_q))
})

test_that("DOIs find entries and regular expressions work", {
  d <- cat$doi[nzchar(cat$doi)][1]
  x <- gd_search(paste0("https://doi.org/", d), data = cat)
  expect_true(d %in% x$doi)
  expect_equal(unique(x$match), "DOI")
  r <- gd_search("^Global", data = cat, regex = TRUE, fields = "title")
  expect_true(all(grepl("^Global", r$title, ignore.case = TRUE)))
  expect_error(gd_search("(", data = cat, regex = TRUE), "not a valid regular expression")
})

test_that("results are ranked and can be re-sorted", {
  x <- gd_search("satellite", data = cat)
  expect_true(all(diff(x$rank) >= 0))
  y <- gd_sort(x, "resolution")
  r <- y$resolution_m[!is.na(y$resolution_m)]
  expect_true(all(diff(r) >= 0))
  z <- gd_sort(x, "newest")
  yr <- z$year[!is.na(z$year)]
  expect_true(all(diff(yr) <= 0))
})

test_that("bad queries stop with clear messages", {
  expect_error(gd_search("", data = cat), "non-empty")
  expect_error(gd_search(NA_character_, data = cat), "non-empty")
  expect_message(gd_search("zzzxqqnotaword", data = cat), "No entries")
})

test_that("gd_doi finds dataset DOIs and member DOIs", {
  d <- cat$doi[nzchar(cat$doi)][2]
  x <- gd_doi(d, data = cat)
  expect_true(all(x$doi_role %in% c("dataset", "version or part", "related article")))
  expect_error(gd_doi("not a doi", data = cat), "Not a DOI")
})

test_that("gd_doi finds article DOIs that contain a semicolon", {
  x <- cat[1:2, , drop = FALSE]
  x$doi <- c("10.1234/data.one", "10.1234/data.two")
  x$member_dois <- x$doi
  x$related_paper_dois <- c("10.1175/1520-0442(2003)016<0206:eotmct>2.0.co%3b2;10.1234/paper.a", "10.1234/paper.b")
  y <- gd_doi("https://doi.org/10.1175/1520-0442(2003)016<0206:EOTMCT>2.0.CO;2", data = x)
  expect_equal(nrow(y), 1L)
  expect_equal(y$doi_role, "related article")
  expect_equal(nrow(gd_doi("10.1234/paper.a", data = x)), 1L)
})

test_that("the DEM alias leaves out other senses of DEM and DSM", {
  x <- cat[rep(1, 5), , drop = FALSE]
  x$title <- c("Copernicus DEM GLO-30", "UAV DSM of a quarry, 5 cm",
               "Age-related differences in DSM criteria for borderline personality disorder",
               "CFD-DEM simulation of granular flow in a silo", "DSM-5 symptom dimensions")
  x$keywords <- ""
  x$description <- ""
  y <- gd_search("DEM", data = x)
  expect_setequal(y$title, x$title[1:2])
})

test_that("ranking puts producer and platform collections first within a rank", {
  x <- cat[rep(1, 2), , drop = FALSE]
  x$title <- c("Sentinel-2 L2A derived index for one valley", "Sentinel-2 Level-2A")
  x$source_type <- c("repository", "cloud platform")
  x$core <- TRUE
  x$record_class <- "dataset"
  x$citations <- c("50", "")
  x$downloads <- c("900", "")
  y <- gd_search("Sentinel-2", data = x)
  expect_equal(y$title[1], "Sentinel-2 Level-2A")
})
