
# PitcherAnalytics

The goal of PitcherAnalytics is to provide baseball data analysts a tool to 
furthe evaluate pitcher performance using Trackman data or a pitch-tracking
.csv file. The package has tools to analyze pitch arsenals and pitch usage, and
visualizations for pitch movement and release point. It has a custom S3 class as
well to help with organization of the data.

## Installation

You can install the development version of PitcherAnalytics like so:

``` r
install.packages("devtools")
devtools::install_github("YOUR_GITHUB_USERNAME/PitcherAnalytics")
```

## Example

Load the package and the sample Trackman dataset provided from an exhibition game.
Use the pitch arsenal function to find the average shape from every pitcher that
pitched in the exhibition game.

``` r
library(PitcherAnalytics)
data("sample_game")
pitch_arsenal(sample_game)
```

## AI Use Statement

The AI tool ChatGPT was used for guidance with the outline of the project and 
for troubleshooting that appeared within technical aspects of the documentation 
and package checks. I researched many previous packages, developed the idea for 
the package, originated the functions, created the functions, wrote and 
troubleshooted the code, built the S3 class, wrote the documentation, and made 
all other decisions and writing.
