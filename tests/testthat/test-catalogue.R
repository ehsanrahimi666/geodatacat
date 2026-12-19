test_that("the example catalogue loads with typed columns", {
  cat <- suppressMessages(gd_catalogue())
  expect_gt(nrow(cat), 1000)
  expect_true(all(c("entry_id", "title", "link", "themes", "data_types", "west", "core") %in% names(cat)))
  expect_type(cat$core, "logical")
  expect_type(cat$resolution_m, "double")
  expect_true(anyDuplicated(cat$entry_id) == 0)
  expect_true(all(cat$record_class %in% c("dataset", "series", "supplement", "reference resource")))
})

test_that("the vocabulary lists values and aliases", {
  v <- gd_vocabulary()
  expect_true(all(c("themes", "data_types", "aliases") %in% v$field))
  expect_equal(nrow(gd_vocabulary("themes")), 22)
  expect_error(gd_vocabulary("nonsense"), "must be one of")
})

test_that("series items are returned for series entries", {
  cat <- suppressMessages(gd_catalogue())
  s <- cat[cat$record_class == "series", ]
  it <- suppressMessages(gd_items(s$entry_id[1]))
  expect_gt(nrow(it), 0)
  expect_true(all(it$entry_id == s$entry_id[1]))
  expect_equal(names(it), c("entry_id", "source", "source_id", "doi", "title", "link", "year"))
})

test_that("releases are listed", {
  r <- gd_releases()
  expect_true(all(c("version", "doi", "url", "md5") %in% names(r)))
})

test_that("compressed files are read with or without R.utils", {
  path <- system.file("extdata", "catalogue_example.csv.gz", package = "geodatacat")
  direct <- utils::read.csv(path, stringsAsFactors = FALSE, colClasses = "character", na.strings = character(0),
                            encoding = "UTF-8")
  x <- geodatacat:::read_table_file(path)
  expect_equal(dim(x), dim(direct))
  expect_identical(x$entry_id, direct$entry_id)
  plain <- tempfile(fileext = ".csv")
  on.exit(unlink(plain))
  geodatacat:::gunzip_file(path, plain)
  expect_identical(readLines(plain, warn = FALSE), readLines(gzfile(path), warn = FALSE))
})
