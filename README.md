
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

Load the package and the sample Trackman dataset provided from an exhibition game

``` r
library(PitcherAnalytics)
data("sample_game")
```

