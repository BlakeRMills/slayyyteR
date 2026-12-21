# List of Color Palettes and the order in which they are printed

# =============================================================================
#  ADD YOUR PALETTES HERE
# =============================================================================
#
#  Each palette is one entry in the list below:
#
#    palette_name = list(c("#hex1", "#hex2", ...), c(order), colorblind = TRUE,
#                        title = "Song Title"),
#
#  palette_name The name shown in the docs and README. Snake case, all
#               lowercase: the song title in lowercase, words joined by "_",
#               punctuation dropped and "$" read as "s" (OLD FLING$ becomes
#               old_flings). Users can also type the song title or any other
#               spelling: matching ignores case, spaces and punctuation.
#
#  c("#hex")    The colors, in the order the full palette is shown.
#
#  c(order)     The rank of each color, in the same positions as the colors.
#               Asking for n colors uses the colors ranked 1 to n (shown in
#               palette order). c(1:5) just takes them left to right. Needs
#               exactly one number per color, from 1 up to the number of colors.
#
#  colorblind   TRUE if all colors stay distinguishable with deuteranopia,
#               protanopia and tritanopia. dev/check_palettes.R tests this.
#
#  title        The song title as styled on the album, in plain ASCII
#               ("DANCE..." rather than the ellipsis character). Typing it also
#               finds the palette, so a palette whose name can't be built from
#               its title (dollars, from "$$$") is still reachable.
#
#  Palettes are listed in album track order: WOR$T GIRL IN AMERICA, then
#  wor$t man in america. OLD TECHNOLOGY and $T. LOSER have no palette (their
#  videos are black and white).
#
#  Separate entries with a comma (no comma after the last one).
#  Then run devtools::document() and devtools::test(). The palette-name lists
#  in the help pages and colorblind_slayyyter_palettes update by themselves.
# =============================================================================

#' Complete list of palettes
#'
#' Use \code{names(SlayyyterPalettes)} to return all possible palette names.
#' Each palette is a list of its hex colors, the order colors are picked in,
#' whether it is colorblind-friendly, and the title of the song it comes from.
#' Palettes come from the music videos on Slayyyter's albums WOR$T GIRL IN AMERICA
#' and wor$t man in america, listed in album track order.
#' Use \code{\link{slayyyter.colors}} to construct palettes.
#'
#' @eval palette_names_doc("@format A named list of palettes. Current choices are:")
#' @export
SlayyyterPalettes <- list(

  # ---- WOR$T GIRL IN AMERICA (2026) ----
  # Track 1
  dance = list(c("#20a688", "#96cbbb", "#e8a776", "#d16a1d", "#a20833", "#a04d76", "#9a8cbb", "#594484", "#212a5d"), c(2, 8, 6, 4, 1, 7, 3, 9, 5), colorblind = TRUE, title = "DANCE..."),
  # Track 2
  beat_up_chanels = list(c("#05122d", "#274368", "#5c77ac", "#a0b0dc", "#e0e7fa", "#cc90c0", "#af477f", "#6e1b37", "#350612"), c(3, 7, 1, 4, 8, 6, 2, 5, 9), colorblind = FALSE, title = "BEAT UP CHANEL$"),
  # Track 3
  cannibalism = list(c("#1d080b", "#165735", "#4fa662", "#53dfc8", "#c457a3", "#e1c38b", "#bc5512", "#6e040b"), c(4, 6, 8, 1, 3, 5, 7, 2), colorblind = TRUE, title = "CANNIBALISM!"),
  # Track 5
  crank = list(c("#283620", "#60754d", "#276783", "#88b7c0", "#e5d6f7", "#b1a8d3", "#af8560", "#895e3a", "#8f011a", "#542c14"), c(5, 6, 4, 9, 8, 2, 3, 10, 1, 7), colorblind = FALSE, title = "CRANK"),
  # Track 6
  gas_station = list(c("#302f4f", "#546086", "#a3c7e5", "#e8e4df", "#d1ada8", "#bf4961", "#ad9a57", "#3b7b45", "#233f27"), c(7, 2, 4, 9, 6, 1, 3, 5, 8), colorblind = FALSE, title = "GAS STATION"),
  # Track 7
  yes_goddd = list(c("#2b1113", "#532225", "#6a393a", "#bab7a4", "#b0d2c7", "#74a7a4", "#467a87", "#243b56"), c(4, 7, 2, 8, 3, 6, 1, 5), colorblind = FALSE, title = "YES GODDD"),
  # Track 8
  unknown_loverz = list(c("#cbace4", "#aa77b9", "#653761", "#5a1928", "#b83c5f", "#f0829d", "#a9e4ea", "#41709b", "#0a2b52"), c(4, 9, 8, 5, 7, 1, 3, 6, 2), colorblind = FALSE, title = "UNKNOWN LOVERZ"),
  # Track 9
  old_flings = list(c("#050c29", "#152d60", "#406981", "#5ab6d2", "#e9eaf6", "#ceb99d", "#a87b58", "#4c0000"), c(8, 4, 7, 1, 6, 3, 5, 2), colorblind = TRUE, title = "OLD FLING$"),
  # Track 10
  im_actually_kinda_famous = list(c("#181d2b", "#1e4d69", "#7a0011", "#d13239", "#e8818d", "#cba267", "#eed9d0", "#b290bd", "#7f4669"), c(5, 2, 7, 1, 8, 3, 6, 4, 9), colorblind = FALSE, title = "I'M ACTUALLY KINDA FAMOUS"),
  # Track 12
  what_is_it_like_to_be_liked = list(c("#451405", "#7b4529", "#b37a4e", "#edd4ae", "#6deded", "#139baa", "#0d636f", "#04343c"), c(6, 2, 5, 3, 7, 1, 8, 4), colorblind = TRUE, title = "WHAT IS IT LIKE, TO BE LIKED?"),
  # Track 13
  prayer = list(c("#323366", "#2a667b", "#61a499", "#f3dbc1", "#e19b4a", "#b75b30", "#78101f", "#3a0f17"), c(3, 7, 1, 5, 2, 6, 4, 8), colorblind = TRUE, title = "*PRAYER*"),
  # Track 14
  brittany_murphy = list(c("#101b30", "#073752", "#2394a4", "#afd7d5", "#f4e3e7", "#bd94c3", "#d06091", "#a8203d", "#571735"), c(3, 7, 1, 9, 4, 6, 2, 5, 8), colorblind = FALSE, title = "BRITTANY MURPHY."),

  # ---- wor$t man in america (2026) ----
  # Track 1
  brand_new_chanels = list(c("#271b4b", "#6860ae", "#b8b4f1", "#45dfee", "#56ac24", "#5a852d", "#dbc4a1", "#eae298", "#dfb967", "#ef6250", "#d82834", "#7e0232"), c(5, 2, 9, 3, 10, 6, 7, 12, 4, 11, 1, 8), colorblind = FALSE, title = "brand new chanel$"),
  # Track 2
  crank_2 = list(c("#080808", "#474747", "#9b9b9b", "#f2f2f2", "#de827a", "#cc3c38", "#8a0700", "#500a08"), c(2, 5, 3, 4, 6, 7, 1, 8), colorblind = TRUE, title = "crank 2"),
  # Track 3
  dollars = list(c("#5e1a13", "#b8500d", "#e08a1a", "#eebf4b", "#8cb08f", "#63866f", "#394e46", "#1b1716"), c(4, 8, 1, 5, 3, 7, 2, 6), colorblind = TRUE, title = "$$$"),
  # Track 4
  nekromantik = list(c("#161110", "#5e0004", "#8a0003", "#b80054", "#561f80", "#095187", "#31bcaa", "#317e1b", "#9f7c1e", "#d9bb5c"), c(5, 10, 1, 7, 3, 8, 6, 2, 4, 9), colorblind = FALSE, title = "nekromantik!"),
  # Track 5
  i_think_hes_got_a_girl = list(c("#5062aa", "#8a8dd4", "#d47796", "#e2ae8a", "#e6dacc", "#b09255", "#7f793a", "#357e73", "#5cb1b2"), c(3, 7, 2, 9, 6, 4, 8, 5, 1), colorblind = TRUE, title = "i think he's got a girl"),
  # Track 6
  hey_boyyy = list(c("#445615", "#8e8a4a", "#c8a65d", "#984141", "#ac5b62", "#c38baa", "#c6abce", "#6fa3cb", "#6e72a2"), c(2, 8, 5, 1, 9, 6, 3, 4, 7), colorblind = FALSE, title = "hey boyyy"),
  # Track 7
  parking_lot = list(c("#190f37", "#5d4f7a", "#aa9dc5", "#eacec2", "#ed7f98", "#ca3052", "#6a3829", "#c8a46e"), c(3, 7, 2, 5, 8, 1, 6, 4), colorblind = TRUE, title = "parking lot"),
  # Track 8
  perfect_woman = list(c("#291409", "#53301d", "#857b3e", "#b8b393", "#b8bfe9", "#9494e2", "#5a5180", "#271736"), c(6, 2, 3, 5, 7, 1, 4, 8), colorblind = TRUE, title = "perfect woman"),
  # Track 9
  hymn = list(c("#072142", "#777dc3", "#004ca2", "#1abcb8", "#8eb347", "#efd7ad", "#c25500", "#d63a80", "#a0061b"), c(8, 6, 2, 3, 4, 9, 5, 1, 7), colorblind = FALSE, title = "*hymn*")
)
