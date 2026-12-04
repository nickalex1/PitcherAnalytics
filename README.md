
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
devtools::install_github("nickalex1/PitcherAnalytics")
```

## Example

Load the package and the sample Trackman dataset provided from an exhibition 
game. Use the select_pitcher function to select a pitcher who appeared in the
exhibition game. Use the pitch_arsenal function to find the pitch metrics from 
that pitcher during the exhibition game.

``` r
library(PitcherAnalytics)
tweedy_data <- select_pitcher(sample_game, "Tweedy, Brisen")
pitch_arsenal(tweedy_data)
```

## AI Use Statement

The AI tool ChatGPT was used for guidance with the outline of the project and 
for troubleshooting that appeared within technical aspects of the documentation,
package checks, and pushing the project to GitHub. I researched many previous 
packages, developed the idea for the package, originated and created the 
functions, wrote and troubleshooted the code, built the S3 class, wrote the 
documentation, and made all other decisions and writing. Updates have since
been made to the project following Dr. Friedman's suggestions and feedback.
