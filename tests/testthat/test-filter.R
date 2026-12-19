cat <- suppressMessages(gd_catalogue())

test_that("classified columns filter by any of the values", {
  x <- gd_filter(cat, theme = c("soil", "agriculture"))
  expect_true(all(grepl("soil|agriculture", x$themes)))
  y <- gd_filter(cat, type = "gridded data", core = TRUE)
  expect_true(all(grepl("gridded data", y$data_types)) && all(y$core))
  z <- gd_filter(cat, kind = "observation network")
  expect_true(all(z$data_kind == "observation network"))
})

test_that("bounding boxes are compared in the three modes", {
  q <- c(124, 33, 131, 39)
  inter <- gd_filter(cat, bbox = q)
  cont <- gd_filter(cat, bbox = q, bbox_mode = "contains")
  within <- gd_filter(cat, bbox = q, bbox_mode = "within")
  expect_true(nrow(cont) <= nrow(inter) && nrow(within) <= nrow(inter))
  expect_true(all(cont$south <= 33 & cont$north >= 39))
  expect_true(all(within$south >= 33 & within$north <= 39))
})

test_that("antimeridian and 0-360 longitudes are handled", {
  toy <- data.frame(entry_id = c("a", "b", "c", "d"), west = c(170, 0, -10, 100), south = c(-50, -89, 40, 10),
                    east = c(-170, 360, 10, 110), north = c(-30, 89, 50, 20))
  expect_equal(gd_filter(toy, point = c(175, -40))$entry_id, c("a", "b"))
  expect_equal(gd_filter(toy, point = c(-175, -40))$entry_id, c("a", "b"))
  expect_equal(gd_filter(toy, point = c(5, 45))$entry_id, c("b", "c"))
  expect_equal(gd_filter(toy, bbox = c(160, -60, -160, -20), bbox_mode = "within")$entry_id, "a")
  expect_equal(gd_filter(toy, bbox = c(-20, 30, 20, 60), bbox_mode = "contains")$entry_id, "b")
})

test_that("resolution, years and period ranges filter numerically", {
  r <- gd_filter(cat, resolution = c(0, 100))
  expect_true(all(r$resolution_m <= 100))
  y <- gd_filter(cat, years = c(2015, 2020))
  expect_true(all(y$year >= 2015 & y$year <= 2020))
  p <- gd_filter(cat, period = c(2000, 2000))
  ok <- ifelse(is.na(p$period_end), p$period_start, p$period_end)
  expect_true(all(p$period_start <= 2000 | is.na(p$period_start)) && all(ok >= 2000))
})

test_that("licence, access, sources and text filters work", {
  o <- gd_filter(cat, open_licence = TRUE)
  expect_true(all(o$licence_class %in% c("CC0 or public domain", "CC BY (any)", "other open licence")))
  s <- gd_filter(cat, source = "datacite")
  expect_true(all(grepl("datacite", s$sources)))
  h <- gd_filter(cat, host = "Zenodo")
  expect_true(all(grepl("Zenodo", paste(h$host, h$publisher, h$also_listed_in), ignore.case = TRUE)))
  t <- gd_filter(cat, text = "ocean", exclude = "temperature")
  expect_false(any(grepl("temperature", tolower(paste(t$title, t$keywords, t$description)))))
})

test_that("bad filter arguments stop with clear messages", {
  expect_error(gd_filter(cat, bbox = c(1, 2, 3)), "four numbers")
  expect_error(gd_filter(cat, resolution = 10), "two numbers")
  expect_error(gd_filter(cat, core = NA), "TRUE or FALSE")
  expect_error(gd_filter("x"), "data frame")
})

test_that("counts and summaries describe the entries", {
  th <- gd_count(cat, "themes")
  expect_true(all(c("themes", "entries") %in% names(th)))
  expect_equal(gd_count(cat, "decade")$entries |> sum(), nrow(cat))
  rec <- gd_count(cat, "records")
  expect_true(sum(rec$records) >= nrow(cat))
  s <- gd_summary(cat)
  expect_s3_class(s, "gd_summary")
  expect_output(print(s), "entries")
})
