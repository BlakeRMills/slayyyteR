# slayyyteR <img align="right" src="PaletteImages/Examples/AllPalettesDark.png" width=360>
Color palettes inspired by the music videos from Slayyyter's albums *WOR\$T GIRL IN AMERICA* and *wor\$t man in america*. There are 21 palettes, and 10 of them are colorblind-friendly.

This is the sister package to [`MetBrewer`](https://github.com/BlakeRMills/MetBrewer) and [`MoMAColors`](https://github.com/BlakeRMills/MoMAColors). Structure of the package was based on coding from the [`PNWColors`](https://github.com/jakelawlor/PNWColors) and [`wesanderson`](https://github.com/karthik/wesanderson) packages.

For requests, questions, comments, concerns, or any thing else, feel free to reach out to me:<br />
My Website: [Here](https://www.blakerobertmills.com)<br /> Twitter: [Here](https://x.com/BlakeRobMills)<br /> LinkedIn: [Here](https://www.linkedin.com/in/blakermills/) <br />Email: blakerobertmills@gmail.com

# Content
[Installation](#install-package)

[Palettes](#palettes)

[Functions](#functions)

[Displaying All Palettes](#displaying-all-palettes)

[ggplot2 Examples](#ggplot2-examples)

[Colorblind Checking](#colorblind-friendly-checking)

[Test Plots](#test-plots)

## Install Package
### R
slayyyteR is currently only available through GitHub. Use the following code to download it in R.

```r
# install.packages("remotes")
remotes::install_github("BlakeRMills/slayyyteR")
```

## Palettes

### All Palettes
![AllPals](PaletteImages/Examples/AllPalettes.png)

Palettes are listed in album track order. Each palette is called by its name in lowercase snake case (`"parking_lot"`, `"i_think_hes_got_a_girl"`), but the song title works too: `slayyyter.colors("I THINK HE'S GOT A GIRL")` and `slayyyter.colors("brand new chanel$")` both work, because case, spaces and punctuation are ignored. *OLD TECHNOLOGY* and *\$T.LOSER* don't have palettes, since their videos are black and white.

## WOR\$T GIRL IN AMERICA (2026)

### dance
![dance](PaletteImages/Palettes/dance.jpg)
- DANCE..., Track 1, *WOR\$T GIRL IN AMERICA*, 2026, [Music Video](https://www.youtube.com/watch?v=0W-N1DqpmiM)
- Colorblind-Friendly
***

### beat_up_chanels
![beat_up_chanels](PaletteImages/Palettes/beat_up_chanels.jpg)
- BEAT UP CHANEL\$, Track 2, *WOR\$T GIRL IN AMERICA*, 2026, [Music Video](https://www.youtube.com/watch?v=hhvW8qB-W3M)
***

### cannibalism
![cannibalism](PaletteImages/Palettes/cannibalism.jpg)
- CANNIBALISM!, Track 3, *WOR\$T GIRL IN AMERICA*, 2026, [Music Video](https://www.youtube.com/watch?v=UwzF9AZGhfY)
- Colorblind-Friendly
***

### crank
![crank](PaletteImages/Palettes/crank.jpg)
- CRANK, Track 5, *WOR\$T GIRL IN AMERICA*, 2026, [Music Video](https://www.youtube.com/watch?v=TZCE6PfaUWA)
***

### gas_station
![gas_station](PaletteImages/Palettes/gas_station.jpg)
- GAS STATION, Track 6, *WOR\$T GIRL IN AMERICA*, 2026, [Music Video](https://www.youtube.com/watch?v=t3jBDhnhS8U)
***

### yes_goddd
![yes_goddd](PaletteImages/Palettes/yes_goddd.jpg)
- YES GODDD, Track 7, *WOR\$T GIRL IN AMERICA*, 2026, [Music Video](https://www.youtube.com/watch?v=6BSDhyojoHQ)
***

### unknown_loverz
![unknown_loverz](PaletteImages/Palettes/unknown_loverz.jpg)
- UNKNOWN LOVERZ, Track 8, *WOR\$T GIRL IN AMERICA*, 2026, [Music Video](https://www.youtube.com/watch?v=hkmQyOhvKmo)
***

### old_flings
![old_flings](PaletteImages/Palettes/old_flings.jpg)
- OLD FLING\$, Track 9, *WOR\$T GIRL IN AMERICA*, 2026, [Music Video](https://www.youtube.com/watch?v=3DriW4DLzY8)
- Colorblind-Friendly
***

### im_actually_kinda_famous
![im_actually_kinda_famous](PaletteImages/Palettes/im_actually_kinda_famous.jpg)
- I'M ACTUALLY KINDA FAMOUS, Track 10, *WOR\$T GIRL IN AMERICA*, 2026, [Music Video](https://www.youtube.com/watch?v=5Ob4E1W3g7o)
***

### what_is_it_like_to_be_liked
![what_is_it_like_to_be_liked](PaletteImages/Palettes/what_is_it_like_to_be_liked.jpg)
- WHAT IS IT LIKE, TO BE LIKED?, Track 12, *WOR\$T GIRL IN AMERICA*, 2026, [Music Video](https://www.youtube.com/watch?v=YlL802lNarY)
- Colorblind-Friendly
***

### prayer
![prayer](PaletteImages/Palettes/prayer.jpg)
- \*PRAYER\*, Track 13, *WOR\$T GIRL IN AMERICA*, 2026, [Music Video](https://www.youtube.com/watch?v=Q1-fHCyOAxM)
- Colorblind-Friendly
***

### brittany_murphy
![brittany_murphy](PaletteImages/Palettes/brittany_murphy.jpg)
- BRITTANY MURPHY., Track 14, *WOR\$T GIRL IN AMERICA*, 2026, [Music Video](https://www.youtube.com/watch?v=0-nfnW9hl8o)
***

## wor\$t man in america (2026)

### brand_new_chanels
![brand_new_chanels](PaletteImages/Palettes/brand_new_chanels.jpg)
- brand new chanel\$, Track 1, *wor\$t man in america*, 2026, [Music Video](https://www.youtube.com/watch?v=oQfWa3WQXqg)
***

### crank_2
![crank_2](PaletteImages/Palettes/crank_2.jpg)
- crank 2, Track 2, *wor\$t man in america*, 2026, [Music Video](https://www.youtube.com/watch?v=L43gRv9Et2w)
- Colorblind-Friendly
***

### dollars
![dollars](PaletteImages/Palettes/dollars.jpg)
- \$\$\$, Track 3, *wor\$t man in america*, 2026, [Music Video](https://www.youtube.com/watch?v=5zX2uIM7MBo)
- Colorblind-Friendly
***

### nekromantik
![nekromantik](PaletteImages/Palettes/nekromantik.jpg)
- nekromantik!, Track 4, *wor\$t man in america*, 2026, [Music Video](https://www.youtube.com/watch?v=HChwSYA4NKo)
***

### i_think_hes_got_a_girl
![i_think_hes_got_a_girl](PaletteImages/Palettes/i_think_hes_got_a_girl.jpg)
- i think he's got a girl, Track 5, *wor\$t man in america*, 2026, [Music Video](https://www.youtube.com/watch?v=fPA28AfG-JY)
- Colorblind-Friendly
***

### hey_boyyy
![hey_boyyy](PaletteImages/Palettes/hey_boyyy.jpg)
- hey boyyy, Track 6, *wor\$t man in america*, 2026, [Music Video](https://www.youtube.com/watch?v=CY_mohRjzqM)
***

### parking_lot
![parking_lot](PaletteImages/Palettes/parking_lot.jpg)
- parking lot, Track 7, *wor\$t man in america*, 2026, [Music Video](https://www.youtube.com/watch?v=9IySpGmW9gw)
- Colorblind-Friendly
***

### perfect_woman
![perfect_woman](PaletteImages/Palettes/perfect_woman.jpg)
- perfect woman, Track 8, *wor\$t man in america*, 2026, [Music Video](https://www.youtube.com/watch?v=kFOk_GpY7wA)
- Colorblind-Friendly
***

### hymn
![hymn](PaletteImages/Palettes/hymn.jpg)
- \*hymn\*, Track 9, *wor\$t man in america*, 2026, [Music Video](https://www.youtube.com/watch?v=vZ6W_-BFGBs)
***

## Functions
You can retrieve palettes using various methods listed below. Printing a palette shows its colors with their hex codes.

```r
slayyyter.colors("brittany_murphy")
```
![Ex1](PaletteImages/Examples/Ex1.png)

```r
slayyyter.colors("parking_lot", n=5, type="discrete")
```
![Ex2](PaletteImages/Examples/Ex2.png)

```r
slayyyter.colors("dollars", 4, direction=-1)
```
![Ex3](PaletteImages/Examples/Ex3.png)

```r
slayyyter.colors("what_is_it_like_to_be_liked", n=100, type="continuous")
```
![Ex4](PaletteImages/Examples/Ex4.png)

Palettes can also be drawn on a dark background by setting the `slayyyteR.dark` option. This applies to every display function in the package.

```r
options(slayyyteR.dark = TRUE)
slayyyter.colors("hymn")
```
![Ex5](PaletteImages/Examples/Ex5.png)

## Displaying All Palettes
All palettes can be displayed at once using the display.all.slayyyter function. Palettes are grouped by album in track order. This returns all palettes in their entirety if no n is provided.

```r
display.all.slayyyter()
```
![Disp1](PaletteImages/Examples/AllPalettes.png)

You are also able to enter the desired number of colors to view all palettes at the specific level.

```r
display.all.slayyyter(5)
```
![Disp2](PaletteImages/Examples/Display5.png)

You are able to only view colorblind-friendly palettes with the colorblind_only parameter.

```r
display.all.slayyyter(colorblind_only = TRUE)
```
![Disp3](PaletteImages/Examples/DisplayColorblind.png)

All other parameters in slayyyter.colors can be passed into display.all.slayyyter, along with dark.

```r
display.all.slayyyter(n=4, override_order = TRUE, direction = -1)
```
![Disp4](PaletteImages/Examples/DisplayReverse.png)

```r
display.all.slayyyter(dark = TRUE)
```
![Disp5](PaletteImages/Examples/AllPalettesDark.png)

## ggplot2 Examples

Here are also some ways you can incorporate this package into {ggplot2}. The examples below also use {dplyr}, {gapminder}, and {urbnmapr}.

```r
mpg %>%
  group_by(class) %>%
  summarise(hwy = mean(hwy)) %>%
  mutate(class = reorder(class, -hwy)) %>%
  ggplot(aes(x = class, y = hwy, fill = class)) +
  geom_col(width = 0.75) +
  scale_fill_slayyyter_d("hymn") +
  labs(x = NULL, y = "Average highway MPG") +
  theme_minimal() +
  theme(legend.position = "none", panel.grid.major.x = element_blank())
```
![gg1](PaletteImages/Examples/BarExample.png)

```r
ggplot(diamonds, aes(x = cut, fill = clarity)) +
  geom_bar(position = "fill", width = 0.8, colour = "white", linewidth = 0.25) +
  scale_y_continuous(labels = scales::label_percent()) +
  scale_fill_slayyyter_d("brand_new_chanels") +
  labs(x = NULL, y = NULL) +
  theme_minimal() +
  theme(panel.grid.major.x = element_blank())
```
![gg2](PaletteImages/Examples/StackedBarExample.png)

```r
library(gapminder)
gapminder %>%
  filter(year == 2007) %>%
  ggplot(aes(x = gdpPercap, y = lifeExp, size = pop, fill = continent)) +
  geom_point(shape = 21, colour = "white", stroke = 0.3, alpha = 0.9) +
  scale_x_log10(labels = scales::label_dollar(accuracy = 1)) +
  scale_size(range = c(1.5, 14), guide = "none") +
  scale_fill_slayyyter_d("cannibalism") +
  guides(fill = guide_legend(override.aes = list(size = 5))) +
  labs(x = "GDP per capita", y = "Life expectancy", fill = NULL) +
  theme_minimal()
```
![gg3](PaletteImages/Examples/ScatterExample.png)

```r
air <- data.frame(year = rep(1949:1960, each = 12),
                  month = factor(rep(month.abb, 12), levels = month.abb),
                  passengers = as.numeric(AirPassengers))

ggplot(air, aes(x = year, y = month, fill = passengers)) +
  geom_tile(colour = "white", linewidth = 0.5) +
  scale_fill_slayyyter_c("dance") +
  scale_x_continuous(breaks = 1949:1960, expand = c(0, 0)) +
  scale_y_discrete(limits = rev) +
  labs(x = NULL, y = NULL, fill = "Passengers\n(thousands)") +
  theme_minimal() +
  theme(panel.grid = element_blank())
```
![gg4](PaletteImages/Examples/HeatmapExample.png)

```r
library(urbnmapr)
countydata %>%
  left_join(counties, by = "county_fips") %>%
  filter(state_name == "Nebraska") %>%
  ggplot(aes(long, lat, group = group, fill = medhhincome)) +
  geom_polygon(colour = "white", linewidth = 0.25) +
  scale_fill_slayyyter_c("prayer", labels = scales::label_dollar()) +
  coord_fixed(1.3) +
  labs(fill = "Median household\nincome") +
  theme_void()
```
![gg5](PaletteImages/Examples/NebraskaExample.png)


## Colorblind Friendly Checking
Colorblind-friendliness was checked using the [`colorblindcheck`](https://nowosad.github.io/colorblindcheck/) package by Jakub Nowosad, under deuteranopia, protanopia, and tritanopia.
You can list out the colorblind-friendly palettes with the following code
```r
slayyyteR::colorblind_slayyyter_palettes

[ 1] "dance"                       "cannibalism"                 "old_flings"
[ 4] "what_is_it_like_to_be_liked" "prayer"                      "crank_2"
[ 7] "dollars"                     "i_think_hes_got_a_girl"      "parking_lot"
[10] "perfect_woman"
```

You can also test if a palette is colorblind friendly using the function provided

```r
slayyyteR::colorblind.friendly.slayyyter("parking_lot")
[1] TRUE

slayyyteR::colorblind.friendly.slayyyter("hymn")
[1] FALSE
```

## Test Plots
You can see how a palette looks on four sample charts (stacked areas, a scatter plot, a line chart, and a continuous gradient) using test.plots.slayyyter. The sample data is the same every time, so palettes can be compared side by side.

```r
test.plots.slayyyter("nekromantik")
```
![Test1](PaletteImages/Examples/TestPlots.png)

```r
test.plots.slayyyter("i_think_hes_got_a_girl", dark = TRUE)
```
![Test2](PaletteImages/Examples/TestPlotsDark.png)

***
slayyyteR is a fan project and is not affiliated with Slayyyter or her label. All music videos belong to their creators.
