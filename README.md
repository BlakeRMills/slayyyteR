# slayyyteR

Color palettes inspired by the music videos from Slayyyter's albums
*WOR$T GIRL IN AMERICA* and *wor$t man in america*: 21 palettes, 10 of them
colorblind-friendly, ready to use in base R and ggplot2.

## Installation

```r
# install.packages("remotes")
remotes::install_github("BlakeRMills/slayyyteR")
```

## Usage

```r
library(slayyyteR)

# All palette names, in album track order
names(SlayyyterPalettes)

# A palette, or the first n colors of one
slayyyter.colors("parking_lot")
slayyyter.colors("i_think_hes_got_a_girl", n = 4)

# Song titles work too: case, spaces and punctuation are ignored
slayyyter.colors("I THINK HE'S GOT A GIRL")

# ggplot2
library(ggplot2)
ggplot(mpg, aes(displ, hwy, color = class)) +
  geom_point(size = 3) +
  scale_color_slayyyter_d("cannibalism")

# See every palette, or only the colorblind-friendly ones
display.all.slayyyter()
display.all.slayyyter(colorblind_only = TRUE)
```
