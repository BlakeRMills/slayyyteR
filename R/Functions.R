# Function for generating palettes

#' Slayyyter Palette Generator
#'
#' Color palettes inspired by the colors in the music videos from Slayyyter's albums WOR$T GIRL IN AMERICA
#' and wor$t man in america. Complete list of palette colors and the videos that inspired them can be found \href{https://github.com/BlakeRMills/slayyyteR}{on GitHub}.
#' Use \code{\link{colorblind.friendly.slayyyter}} to check whether palettes are colorblind-friendly.
#'
#' @eval palette_names_doc("@param palette_name Name of palette, such as \\code{\"parking_lot\"}. The song title works too (\\code{\"PARKING LOT\"}, \\code{\"i think he's got a girl\"}): case, spaces and punctuation are ignored. Choices are:")
#' @param n Number of desired colors. If number of requested colors is beyond the scope of the palette,
#' colors are automatically interpolated. If n is not provided, the length of the palette is used.
#' @param type Either "continuous" or "discrete". Use continuous if you want to automatically
#' interpolate between colors.
#' @param direction Sets order of colors. Default palette is 1. If direction is -1, palette color order is reversed
#' @param override_order Colors are picked from palette to maximize readability and aesthetics. This means
#' that colors are not always selected in sequential order from the full palette. If override_order is set to TRUE,
#' colors are selected in sequential order from the full palette instead. Default is FALSE.
#' @param return_hex Default is FALSE. If TRUE, hex codes of colors will be returned in addition to the palette.
#' @return A vector of colors.
#' @examples
#' slayyyter.colors(names(SlayyyterPalettes)[1])
#' slayyyter.colors(names(SlayyyterPalettes)[1], n = 3)
#' slayyyter.colors(names(SlayyyterPalettes)[1], n = 50, type = "continuous")
#' @keywords colors
#' @export
slayyyter.colors <- function(palette_name, n, type = c("discrete", "continuous"), direction = c(1, -1), override_order = FALSE, return_hex = FALSE) {

  `%notin%` <- Negate(`%in%`)

  palette_name <- resolve_slayyyter_name(palette_name)
  palette <- SlayyyterPalettes[[palette_name]]

  if (missing(n)) {
    n <- length(palette[[1]])
  }

  if (missing(direction)) {
    direction <- 1
  }

  if (direction %notin% c(1, -1)){
    stop("Direction not valid. Please use 1 for standard palette or -1 for reversed palette.")
  }

  if (missing(type)) {
    if(n > length(palette[[1]])){type <- "continuous"}
    else{type <- "discrete"}
  }

  type <- match.arg(type)


  if (type == "discrete" && n > length(palette[[1]])) {
    stop("Number of requested colors greater than what discrete palette can offer, \n use continuous instead.")
  }

  continuous <-  if(direction==1){grDevices::colorRampPalette(palette[[1]])(n)
  }else{
    grDevices::colorRampPalette(rev(palette[[1]]))(n)}

  discrete <- if(direction==1 & override_order==FALSE){
    palette[[1]][which(palette[[2]] %in% c(1:n)==TRUE)]
  }else if(direction==-1 & override_order==FALSE){
    rev(palette[[1]][which(palette[[2]] %in% c(1:n)==TRUE)])
  } else if(direction==1 & override_order==TRUE){
    palette[[1]][1:n]
  } else{
    rev(palette[[1]])[1:n]
  }

  out <- switch(type,
                continuous = continuous,
                discrete = discrete
  )
  if(return_hex==TRUE){print(as.vector(out))}
  structure(out, class = "slayyyter_palette", name = palette_name)

}


# Function for printing palette

#' Print a slayyyteR palette
#'
#' Draws the palette with its name above the colors and each color's hex code
#' underneath. Set \code{options(slayyyteR.dark = TRUE)} to draw on a dark background.
#'
#' @param x A palette made by \code{\link{slayyyter.colors}}.
#' @param ... Not used.
#' @export
#' @importFrom graphics par plot.new plot.window points rect strheight strwidth text
print.slayyyter_palette <- function(x, ...) {
  cols <- as.vector(x)
  n <- length(cols)
  name <- attr(x, "name")
  dark <- isTRUE(getOption("slayyyteR.dark", FALSE))

  bg  <- if(dark){"#0d0b0f"}else{"white"}
  ink <- if(dark){"#f4eef2"}else{"#1a1a1a"}
  sub <- if(dark){"#8f8790"}else{"#8a8a8a"}

  old <- par(bg = bg, mar = c(0.6, 0.8, 0.6, 0.8))
  on.exit(par(old))
  plot.new()
  plot.window(xlim = c(0, 1), ylim = c(0, 1), xaxs = "i", yaxs = "i")

  show_hex <- n <= 16
  m_height <- strheight("M", units = "user", cex = 1, font = 2)

  # Name and colorblind marker above the colors
  name_cex <- min(1.6, 0.8 / strwidth(name, units = "user", cex = 1, font = 2), 0.08 / m_height)
  text(0, 0.93, name, adj = c(0, 0.5), font = 2, col = ink, cex = name_cex)
  if(isTRUE(SlayyyterPalettes[[name]]$colorblind)){
    lab_cex <- name_cex * 0.55
    text(1, 0.93, "colorblind-friendly", adj = c(1, 0.5), col = sub, cex = lab_cex)
    lab_w <- strwidth("colorblind-friendly", units = "user", cex = lab_cex)
    points(1 - lab_w - 0.02, 0.93, pch = 16, col = ink, cex = lab_cex * 1.3)
  }

  # Colors, with a thin gap between them when there are few enough to tell apart
  yb <- if(show_hex){0.11}else{0.02}
  yt <- 0.85
  w <- 1 / n
  g <- if(n <= 30){w * 0.04}else{0}
  rect((seq_len(n) - 1) * w + g / 2, yb, seq_len(n) * w - g / 2, yt, col = cols,
       border = if(g == 0){cols}else{NA}, lwd = 0.5)

  # Hex codes under each color
  if(show_hex){
    hex <- toupper(cols)
    hex_cex <- min(0.8, (w - g) * 0.9 / max(strwidth(hex, units = "user", cex = 1)),
                   0.045 / strheight("M", units = "user", cex = 1))
    text((seq_len(n) - 0.5) * w, 0.05, hex, col = sub, cex = hex_cex)
  }
  invisible(x)
}


#' Names of colorblind-friendly palettes
#'
#' Lists all palettes that are colorblind-friendly in the package.
#' To be colorblind-friendly, all colors in the palettes must be distinguishable with deuteranopia, protanopia, and tritanopia.
#' Built from the \code{colorblind} value of each palette in \code{\link{SlayyyterPalettes}}.
#' Use \code{\link{slayyyter.colors}} to construct palettes or \code{\link{colorblind.friendly.slayyyter}} to test for colorblind-friendliness.
#'
#' @export
colorblind_slayyyter_palettes <- names(Filter(function(x) isTRUE(x$colorblind), SlayyyterPalettes))

# Checks whether a palette is colorblind-friendly

#' Colorblind-Friendly Palette Check
#'
#' Checks whether a palette is colorblind-friendly. Colorblind-friendliness tested using the 'colorblindcheck' package.
#' To be colorblind-friendly, all colors in the palettes must be distinguishable with deuteranopia, protanopia, and tritanopia.
#'
#' @inheritParams slayyyter.colors
#' @examples
#' colorblind.friendly.slayyyter(names(SlayyyterPalettes)[1])
#' @return TRUE/FALSE value whether palette is colorblind-friendly
#' @export
colorblind.friendly.slayyyter <- function(palette_name){

  palette_name <- resolve_slayyyter_name(palette_name)
  friendly <- palette_name %in% colorblind_slayyyter_palettes

  return(friendly)
}



# slayyyteR palettes for plotting with ggplot2

#' slayyyteR palettes for plotting with ggplot2
#'
#' Function for using \code{slayyyteR} color schemes in \code{ggplot2}. Use \code{\link{scale_color_slayyyter_d}} and \code{\link{scale_fill_slayyyter_d}}
#' for discrete scales and \code{\link{scale_color_slayyyter_c}} and \code{\link{scale_fill_slayyyter_c}} for continuous scales.
#'
#' @inheritParams slayyyter.colors
#' @param ... Other arguments passed on to \code{\link[ggplot2]{discrete_scale}}
#' @import ggplot2
#' @examples
#' library(ggplot2)
#' ggplot(data=iris, aes(x=Sepal.Length, y=Sepal.Width, color=Species)) +
#' geom_point() +
#' scale_color_slayyyter_d(names(SlayyyterPalettes)[1])
#' @export
scale_color_slayyyter_d <- function(palette_name, direction = 1, override_order = FALSE, ...) {
  ggplot2::discrete_scale(
    aesthetics = "colour",
    palette = function(n) slayyyter.colors(palette_name = palette_name, n = n, direction = direction, override_order = override_order),
    ...
  )
}

#' @rdname scale_color_slayyyter_d
#' @export
scale_colour_slayyyter_d <- scale_color_slayyyter_d

#' slayyyteR palettes for plotting with ggplot2
#'
#' Function for using \code{slayyyteR} color schemes in \code{ggplot2}. Use \code{\link{scale_color_slayyyter_d}} and \code{\link{scale_fill_slayyyter_d}}
#' for discrete scales and \code{\link{scale_color_slayyyter_c}} and \code{\link{scale_fill_slayyyter_c}} for continuous scales.
#'
#' @inheritParams slayyyter.colors
#' @param ... Other arguments passed on to \code{\link[ggplot2]{discrete_scale}}
#' @import ggplot2
#' @examples
#' library(ggplot2)
#' ggplot(data=iris, aes(x=Species, y=Sepal.Length, fill=Species)) +
#' geom_violin() +
#' scale_fill_slayyyter_d(names(SlayyyterPalettes)[1])
#' @export
scale_fill_slayyyter_d <- function(palette_name, direction = 1, override_order = FALSE, ...) {
  ggplot2::discrete_scale(
    aesthetics = "fill",
    palette = function(n) slayyyter.colors(palette_name = palette_name, n = n, direction = direction, override_order = override_order),
    ...
  )
}

#' slayyyteR palettes for plotting with ggplot2
#'
#' Function for using \code{slayyyteR} color schemes in \code{ggplot2}. Use \code{\link{scale_color_slayyyter_d}} and \code{\link{scale_fill_slayyyter_d}}
#' for discrete scales and \code{\link{scale_color_slayyyter_c}} and \code{\link{scale_fill_slayyyter_c}} for continuous scales.
#'
#' @inheritParams slayyyter.colors
#' @param ... Other arguments passed on to \code{\link[ggplot2]{scale_color_gradientn}}
#' @import ggplot2
#' @examples
#' library(ggplot2)
#' ggplot(data=iris, aes(x=Sepal.Length, y=Sepal.Width, color=Sepal.Length)) +
#' geom_point() +
#' scale_color_slayyyter_c(names(SlayyyterPalettes)[1], direction=-1)
#' @export
scale_color_slayyyter_c <- function(palette_name, direction=1, ...){

  `%notin%` <- Negate(`%in%`)

  if (direction %notin% c(1, -1)){
    stop("Direction not valid. Please use 1 for standard palette or -1 for reversed palette.")
  }

  scale_color_gradientn(colors=slayyyter.colors(palette_name=palette_name, direction=direction, override_order = FALSE),
                        ...)
}

#' @rdname scale_color_slayyyter_c
#' @export
scale_colour_slayyyter_c <- scale_color_slayyyter_c

#' slayyyteR palettes for plotting with ggplot2
#'
#' Function for using \code{slayyyteR} color schemes in \code{ggplot2}. Use \code{\link{scale_color_slayyyter_d}} and \code{\link{scale_fill_slayyyter_d}}
#' for discrete scales and \code{\link{scale_color_slayyyter_c}} and \code{\link{scale_fill_slayyyter_c}} for continuous scales.
#'
#' @inheritParams slayyyter.colors
#' @param ... Other arguments passed on to \code{\link[ggplot2]{scale_fill_gradientn}}
#' @import ggplot2
#' @examples
#' library(ggplot2)
#' ggplot(data=faithfuld, aes(x=waiting, y=eruptions, fill=density)) +
#' geom_raster() +
#' scale_fill_slayyyter_c(names(SlayyyterPalettes)[1])
#' @export
scale_fill_slayyyter_c <- function(palette_name, direction=1, ...){

  `%notin%` <- Negate(`%in%`)

  if (direction %notin% c(1, -1)){
    stop("Direction not valid. Please use 1 for standard palette or -1 for reversed palette.")
  }

  scale_fill_gradientn(colors=slayyyter.colors(palette_name=palette_name, direction=direction, override_order = FALSE),
                       ...)
}



#' View all Available Palettes
#'
#' Shows every palette as a tracklist, grouped by album in track order. Each palette's name
#' sits above its colors. A dot marks colorblind-friendly palettes.
#'
#' @param n Number of requested colors. If n is left blank, the full palette is shown.
#' @param colorblind_only Should only colorblind friendly palettes be shown? Default is FALSE.
#' @param sequential Should palettes be displayed all at once, or one at a time. Default is all at once (FALSE).
#' @param dark Draw on a dark background? Defaults to \code{getOption("slayyyteR.dark", FALSE)}.
#' @inheritParams slayyyter.colors
#' @examples
#' # All Palettes
#' display.all.slayyyter()
#'
#' # On a dark background
#' display.all.slayyyter(dark = TRUE)
#'
#' # All Colorblind Palettes
#' display.all.slayyyter(colorblind_only = TRUE)
#'
#' # 3 Colors of all Palettes
#' display.all.slayyyter(3)
#' @export
#' @importFrom graphics par plot.new plot.window points rect segments strheight strwidth text

display.all.slayyyter <- function(n, sequential = FALSE, colorblind_only = FALSE, direction = 1,
                                  override_order = FALSE, dark = getOption("slayyyteR.dark", FALSE)){

  if(colorblind_only){
    pal_names <- if(missing(n)){colorblind_slayyyter_palettes}else{
      names(Filter(function(x) isTRUE(x$colorblind) && length(x[[1]]) >= n, SlayyyterPalettes))
    }
  }else{
    pal_names <- names(SlayyyterPalettes)
  }

  if(length(pal_names) == 0){stop("No palettes matching search criteria exist.")}

  old_par <- par(no.readonly = TRUE)
  on.exit(par(old_par))

  # Colors for one palette: the full palette left to right, or the first n by call order
  has_n <- !missing(n)
  get_cols <- function(name){
    if(!has_n){
      cols <- SlayyyterPalettes[[name]][[1]]
      if(direction == -1){rev(cols)}else{cols}
    }else{
      as.vector(slayyyter.colors(name, n, direction = direction, override_order = override_order))
    }
  }

  if(sequential){
    for(i in seq_along(pal_names)){
      slayyyter_tracklist(pal_names[i], get_cols, dark = dark, show_title = FALSE)
      if(i < length(pal_names)){cat("Hit 'Enter' for next palette"); readline()}
    }
  }else{
    slayyyter_tracklist(pal_names, get_cols, dark = dark, show_title = TRUE)
  }
  invisible(pal_names)
}

# Draws palettes as an album tracklist: one column per album, one row per palette,
# with the palette name above its colors
slayyyter_tracklist <- function(pal_names, get_cols, dark = FALSE, show_title = TRUE){

  all_names <- names(SlayyyterPalettes)
  split_at <- which(all_names == "brand_new_chanels")
  albums <- list(
    list(title = "WOR$T GIRL IN AMERICA", pals = intersect(all_names[seq_len(split_at - 1)], pal_names)),
    list(title = "wor$t man in america", pals = intersect(all_names[split_at:length(all_names)], pal_names))
  )
  albums <- Filter(function(a) length(a$pals) > 0, albums)

  bg   <- if(dark){"#0d0b0f"}else{"white"}
  ink  <- if(dark){"#f4eef2"}else{"#1a1a1a"}
  sub  <- if(dark){"#8f8790"}else{"#8a8a8a"}
  rule <- if(dark){"#2c272e"}else{"#e6e6e6"}

  n_cols <- length(albums)
  rows <- max(vapply(albums, function(a) length(a$pals), integer(1)))
  top <- if(show_title){1.75}else{0.9}
  any_cb <- any(vapply(pal_names, function(x) isTRUE(SlayyyterPalettes[[x]]$colorblind), logical(1)))

  par(bg = bg, mar = c(0.5, 0.8, 0.5, 0.8))
  plot.new()
  plot.window(xlim = c(0, n_cols), ylim = c(-(rows + if(any_cb){0.5}else{0.1}), top),
              xaxs = "i", yaxs = "i")

  # One shared text size for every palette name, so the rows look even:
  # the largest size at which the longest name still fits
  shown <- unlist(lapply(albums, `[[`, "pals"))
  m_height <- strheight("M", units = "user", cex = 1, font = 2)
  name_cex <- min(0.85,
                  0.87 / max(strwidth(shown, units = "user", cex = 1, font = 2)),
                  0.20 / m_height)
  album_titles <- vapply(albums, `[[`, "", "title")
  head_cex <- min(1.05,
                  0.94 / max(strwidth(album_titles, units = "user", cex = 1, font = 2)),
                  0.45 / m_height)

  if(show_title){
    text(n_cols / 2, 1.3, "slayyyteR", font = 2, col = ink, cex = head_cex * 1.8)
  }

  for(k in seq_along(albums)){
    a <- albums[[k]]
    x0 <- (k - 1) + 0.03
    x1 <- k - 0.03
    text(x0, 0.45, a$title, adj = c(0, 0.5), font = 2, col = ink, cex = head_cex)
    segments(x0, 0.08, x1, 0.08, col = ink, lwd = 1.2)

    for(i in seq_along(a$pals)){
      nm <- a$pals[i]
      y <- -i + 0.5
      cols <- get_cols(nm)
      nn <- length(cols)

      text(x0, y + 0.31, nm, adj = c(0, 0.5), font = 2, col = ink, cex = name_cex)

      yb <- y - 0.42
      yt <- y + 0.1
      sx1 <- x1 - 0.05
      w <- (sx1 - x0) / nn
      g <- if(nn <= 30){w * 0.05}else{0}
      rect(x0 + (seq_len(nn) - 1) * w + g / 2, yb, x0 + seq_len(nn) * w - g / 2, yt,
           col = cols, border = NA)

      if(isTRUE(SlayyyterPalettes[[nm]]$colorblind)){
        points(x1 - 0.022, (yb + yt) / 2, pch = 16, cex = 1.1, col = ink)
      }
      if(i < length(a$pals)){segments(x0, y - 0.5, x1, y - 0.5, col = rule, lwd = 0.6)}
    }
  }

  if(any_cb){
    points(0.038, -(rows + 0.15), pch = 16, cex = 0.9, col = ink)
    text(0.055, -(rows + 0.15), "colorblind-friendly", adj = c(0, 0.5),
         cex = max(0.7, name_cex * 0.85), col = sub)
  }
}

#' View Sample Visualization for Palettes
#'
#' Shows a palette on four sample charts: stacked areas, a scatter plot, a line chart
#' and a continuous gradient. The sample data is the same every time, so palettes can
#' be compared side by side.
#'
#' @inheritParams slayyyter.colors
#' @param dark Draw on a dark background? Defaults to \code{getOption("slayyyteR.dark", FALSE)}.
#' @examples
#' test.plots.slayyyter("cannibalism")
#' test.plots.slayyyter("parking_lot", dark = TRUE)
#' @export
#' @importFrom cowplot ggdraw plot_grid draw_label
#' @importFrom stats rnorm runif setNames spline
#' @importFrom utils adist head

test.plots.slayyyter <- function(palette_name, n, direction = 1, override_order = FALSE,
                                 dark = getOption("slayyyteR.dark", FALSE)){

  palette_name <- resolve_slayyyter_name(palette_name)
  full_n <- length(SlayyyterPalettes[[palette_name]][[1]])

  if(missing(n)){n <- full_n}
  if(n > 26){
    stop("Cannot create visualization when requesting more than 26 colors.")
  }

  type <- if(n > full_n){"continuous"}else{"discrete"}
  test_pal <- as.vector(slayyyter.colors(palette_name, n, type, direction, override_order))
  gradient <- as.vector(slayyyter.colors(palette_name, 100, "continuous", direction))
  groups <- factor(LETTERS[seq_len(n)], levels = LETTERS[seq_len(n)])

  bg   <- if(dark){"#0d0b0f"}else{"white"}
  ink  <- if(dark){"#f4eef2"}else{"#1a1a1a"}
  sub  <- if(dark){"#8f8790"}else{"#8a8a8a"}
  grid <- if(dark){"#241f26"}else{"#ececec"}

  # Same sample data every time, without changing the user's random seed
  if(exists(".Random.seed", envir = globalenv())){
    old_seed <- get(".Random.seed", envir = globalenv())
    on.exit(assign(".Random.seed", old_seed, envir = globalenv()), add = TRUE)
  }else{
    on.exit(suppressWarnings(rm(".Random.seed", envir = globalenv())), add = TRUE)
  }
  set.seed(2026)

  chart_theme <- theme_minimal(base_size = 9) +
    theme(legend.position = "none",
          plot.title = element_text(colour = sub, size = 9, margin = margin(b = 6)),
          plot.background = element_rect(colour = bg, fill = bg),
          panel.grid.major = element_line(colour = grid, linewidth = 0.3),
          panel.grid.minor = element_blank(),
          axis.text = element_blank(),
          axis.title = element_blank(),
          plot.margin = margin(10, 12, 10, 12))

  # Stacked areas: smooth bumps for each group
  x <- seq(1, 12, length.out = 120)
  area <- do.call(rbind, lapply(seq_len(n), function(i){
    pts <- runif(12, 0.4, 2)
    data.frame(x = x, y = spline(1:12, pts, n = 120)$y, g = groups[i])
  }))
  area$y <- pmax(area$y, 0.05)
  area_plot <- ggplot(area, aes(.data$x, .data$y, fill = .data$g)) +
    geom_area(colour = bg, linewidth = 0.25) +
    scale_fill_manual(values = test_pal) +
    scale_x_continuous(expand = c(0, 0)) +
    scale_y_continuous(expand = expansion(c(0, 0.05))) +
    labs(title = "Stacked areas") +
    chart_theme

  # Scatter: one cluster per group, spread around a circle so each color has its own space
  angle <- 2 * pi * (seq_len(n) - 1) / n + runif(n, -0.15, 0.15)
  centers <- data.frame(cx = 5 + 3.6 * cos(angle), cy = 5 + 3.6 * sin(angle))
  spread <- min(0.9, 6 / n)
  pts <- do.call(rbind, lapply(seq_len(n), function(i){
    data.frame(x = rnorm(22, centers$cx[i], spread), y = rnorm(22, centers$cy[i], spread), g = groups[i])
  }))
  scatter_plot <- ggplot(pts, aes(.data$x, .data$y, fill = .data$g)) +
    geom_point(shape = 21, size = 2.4, colour = bg, stroke = 0.35, alpha = 0.95) +
    scale_fill_manual(values = test_pal) +
    labs(title = "Scatter") +
    chart_theme

  # Lines: a smooth trend for each group
  lines <- do.call(rbind, lapply(seq_len(n), function(i){
    pts <- cumsum(rnorm(10, 0.15, 1)) + i * 0.4
    data.frame(x = x[x <= 10], y = spline(1:10, pts, n = sum(x <= 10))$y, g = groups[i])
  }))
  line_plot <- ggplot(lines, aes(.data$x, .data$y, colour = .data$g)) +
    geom_line(linewidth = 1, lineend = "round") +
    scale_colour_manual(values = test_pal) +
    scale_x_continuous(expand = c(0, 0)) +
    labs(title = "Lines") +
    chart_theme

  # Continuous: a smooth field drawn with the full palette as a gradient
  field <- expand.grid(x = seq(0, 1, length.out = 70), y = seq(0, 1, length.out = 50))
  field$z <- sin(field$x * 5.5) * cos(field$y * 4) + 0.6 * sin((field$x + field$y) * 7) +
    0.3 * cos(field$x * 11 - field$y * 3)
  gradient_plot <- ggplot(field, aes(.data$x, .data$y, fill = .data$z)) +
    geom_raster(interpolate = TRUE) +
    scale_fill_gradientn(colours = gradient) +
    scale_x_continuous(expand = c(0, 0)) +
    scale_y_continuous(expand = c(0, 0)) +
    labs(title = "Continuous") +
    chart_theme +
    theme(panel.grid.major = element_blank())

  # Title row: palette name, plus a colorblind label when it applies
  cb <- isTRUE(SlayyyterPalettes[[palette_name]]$colorblind)
  title <- ggdraw() +
    theme(plot.background = element_rect(colour = bg, fill = bg)) +
    draw_label(palette_name, fontface = "bold", colour = ink, size = 18,
               x = 0.02, hjust = 0)
  if(cb){
    title <- title + draw_label("\u25CF colorblind-friendly", colour = sub, size = 9,
                                x = 0.98, hjust = 1)
  }

  charts <- plot_grid(area_plot, scatter_plot, line_plot, gradient_plot, nrow = 2)
  test_grid <- plot_grid(title, charts, ncol = 1, rel_heights = c(0.09, 1)) +
    theme(plot.background = element_rect(colour = bg, fill = bg))

  print(test_grid)
  invisible(test_grid)
}


# Writes the list of palette names into the help pages each time
# devtools::document() runs, so the lists never need editing by hand.
palette_names_doc <- function(prefix) {
  paste(prefix, paste0("\\code{", names(SlayyyterPalettes), "}", collapse = ", "))
}


# Palette name matching ----------------------------------------------------

# Turns any spelling of a palette name or song title into one matching key:
# lowercase, "$" read as "s", and everything except letters and numbers
# removed. "I THINK HE'S GOT A GIRL", "i_think_hes_got_a_girl" and
# "IThinkHesGotAGirl" all become "ithinkhesgotagirl".
slayyyter_key <- function(x) {
  x <- tolower(x)
  x <- gsub("$", "s", x, fixed = TRUE)
  gsub("[^a-z0-9]", "", x)
}

# Every key that reaches a palette: one from its name, one from its song title,
# and one from the title with "$" left out (so "brand new chanel" works as well
# as "brand new chanel$"). Returns a named vector, key = palette name.
slayyyter_keys <- function() {
  pal_names <- names(SlayyyterPalettes)
  titles <- vapply(SlayyyterPalettes, function(p) {
    if (is.null(p$title)) "" else p$title
  }, character(1), USE.NAMES = FALSE)
  keys <- c(slayyyter_key(pal_names), slayyyter_key(titles),
            slayyyter_key(gsub("$", "", titles, fixed = TRUE)))
  owners <- rep(pal_names, 3)
  keep <- nzchar(keys) & !duplicated(paste(keys, owners))
  stats::setNames(owners[keep], keys[keep])
}

# Up to three palette names that look like what the user typed: names that
# contain it (or are contained in it), or that are a few letters away.
suggest_slayyyter_names <- function(key) {
  if (!nzchar(key)) return(character(0))
  pal_names <- names(SlayyyterPalettes)
  keys <- slayyyter_key(pal_names)
  contains <- vapply(keys, function(k) grepl(key, k, fixed = TRUE) || grepl(k, key, fixed = TRUE), logical(1))
  dist <- as.vector(utils::adist(key, keys))
  close <- dist <= max(2, ceiling(nchar(key) * 0.3))
  hits <- which(contains | close)
  hits <- hits[order(dist[hits])]
  utils::head(pal_names[hits], 3)
}

# Returns the palette name that `palette_name` refers to, or stops with a
# message that suggests the closest palettes.
resolve_slayyyter_name <- function(palette_name) {
  if (!is.character(palette_name) || length(palette_name) != 1 || is.na(palette_name)) {
    stop("palette_name must be a single palette name, such as \"parking_lot\". ",
         "Use names(SlayyyterPalettes) to see all palettes.", call. = FALSE)
  }

  key <- slayyyter_key(palette_name)
  lookup <- slayyyter_keys()
  match <- unique(lookup[names(lookup) == key])
  if (length(match) == 1) return(match)

  msg <- paste0("Palette \"", palette_name, "\" does not exist.")
  suggestions <- suggest_slayyyter_names(key)
  if (length(suggestions) > 0) {
    msg <- paste0(msg, " Did you mean ", paste0("\"", suggestions, "\"", collapse = " or "), "?")
  }
  stop(msg, "\nUse names(SlayyyterPalettes) to see all palettes.", call. = FALSE)
}
