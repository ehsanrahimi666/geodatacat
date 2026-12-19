#' Map the bounding boxes of catalogue entries
#'
#' Draws the bounding boxes of entries on a world map (longitude and latitude,
#' with country outlines from Natural Earth 1:110m), so that the places covered
#' by search results can be seen at a glance. Boxes smaller than `min_size`
#' degrees are drawn as points. Boxes that cross the antimeridian are drawn in
#' two parts.
#'
#' @param x A data frame from [gd_search()], [gd_filter()] or [gd_catalogue()].
#' @param max Maximum number of entries drawn (the first `max` rows).
#' @param global Logical. Also draw entries whose box spans the whole world.
#' @param col Colour of the boxes and points.
#' @param min_size Boxes narrower and lower than this (in degrees) are drawn as
#'   points.
#' @param main Title of the map.
#' @param file Optional PNG file to draw into (2,000 by 1,000 pixels).
#' @return A data frame of the boxes drawn (`entry_id`, `west`, `south`,
#'   `east`, `north`), invisibly.
#' @examples
#' cat <- gd_catalogue()
#' lidar <- gd_filter(cat, type = "lidar or point cloud")
#' gd_map(lidar, main = "Lidar and point-cloud datasets")
#' @export
gd_map <- function(x, max = 5000, global = FALSE, col = "#1B7F79", min_size = 0.5, main = NULL, file = NULL) {
  check_entries(x, "gd_map()")
  check_columns(x, c("west", "south", "east", "north"), "gd_map()")
  b <- utils::head(x, max)
  w <- as_num(b$west)
  s <- as_num(b$south)
  e <- as_num(b$east)
  n <- as_num(b$north)
  ok <- !is.na(w) & !is.na(s) & !is.na(e) & !is.na(n)
  iv <- lon_intervals(w, e)
  whole <- ok & iv$a1 <= -179.9 & iv$b1 >= 179.9 & (n - s) >= 100
  if (!global) ok <- ok & !whole
  if (!is.null(file)) {
    grDevices::png(file, width = 2000, height = 1000, res = 200)
    on.exit(grDevices::dev.off(), add = TRUE)
  }
  old <- graphics::par(mar = c(2.5, 2.5, if (is.null(main)) 0.8 else 2, 0.8), mgp = c(1.4, 0.4, 0), tcl = -0.25,
                       bg = "white")
  on.exit(graphics::par(old), add = TRUE)
  graphics::plot(NA, xlim = c(-180, 180), ylim = c(-90, 90), xaxs = "i", yaxs = "i", asp = 1, xlab = "",
                 ylab = "", axes = FALSE, main = main, cex.main = 0.95, font.main = 1)
  graphics::axis(1, at = seq(-180, 180, 60), cex.axis = 0.7, col = "grey60", col.axis = "grey30")
  graphics::axis(2, at = seq(-90, 90, 30), cex.axis = 0.7, las = 1, col = "grey60", col.axis = "grey30")
  graphics::abline(h = seq(-60, 60, 30), v = seq(-120, 120, 60), col = "grey92", lwd = 0.6)
  world <- utils::read.csv(system.file("extdata", "world_110m.csv.gz", package = "geodatacat", mustWork = TRUE))
  graphics::polygon(world$lon, world$lat, col = "grey88", border = "grey70", lwd = 0.4)
  graphics::box(col = "grey60")
  small <- ok & (iv$b1 - iv$a1) < min_size & (n - s) < min_size & is.na(iv$a2)
  big <- ok & !small
  fill <- grDevices::adjustcolor(col, alpha.f = 0.12)
  for (i in which(big)) {
    graphics::rect(iv$a1[i], s[i], iv$b1[i], n[i], col = fill, border = grDevices::adjustcolor(col, 0.6), lwd = 0.5)
    if (!is.na(iv$a2[i])) {
      graphics::rect(iv$a2[i], s[i], iv$b2[i], n[i], col = fill, border = grDevices::adjustcolor(col, 0.6), lwd = 0.5)
    }
  }
  if (any(small)) {
    graphics::points((iv$a1[small] + iv$b1[small]) / 2, (s[small] + n[small]) / 2, pch = 16, cex = 0.45,
                     col = grDevices::adjustcolor(col, 0.7))
  }
  n_none <- sum(!(!is.na(w) & !is.na(s) & !is.na(e) & !is.na(n)))
  note <- paste0(sum(ok), " of ", nrow(b), " entries drawn",
                 if (n_none) paste0("; ", n_none, " without a bounding box") else "",
                 if (!global && any(whole)) paste0("; ", sum(whole), " whole-world boxes not drawn") else "")
  graphics::mtext(note, side = 1, line = 1.4, adj = 1, cex = 0.65, col = "grey30")
  invisible(data.frame(entry_id = if ("entry_id" %in% names(b)) b$entry_id[ok] else which(ok),
                       west = w[ok], south = s[ok], east = e[ok], north = n[ok]))
}
