# Green Energy Adoption and Revenue Growth for Top U.S Public Companies
## EDS 222 Final Project: A Statistical Analysis on revenue growth and Green Energy Adoption

<p align="center">
  <img src="images/windy.avif" alt="solar energy in Morocco" width="600">
</p>


Link to access the [blog post](https://moniqueallyson.github.io/rev-green-energy/reports/blog-post.html).

# Purpose of repository

This repository contains the materials for the [Final Project](https://eds-222-stats-f26.github.io/final-project.html) for [EDS 222: Statistics for Environmental Data Science](https://bren.ucsb.edu/courses/eds-222), a course that is part of the Master of Environmental Data Science program completed at the Bren School of Environmental Science and Management.


 # Background

Top public companies aquired billions in revenue and are seeking solutions to minimize their carbon emissions in order to adhere to environmental policies and continue making profit. In comparision, an average individual's emissions are minimal. Company ransitions may vary when transitiong from non-renewable energy to renewable energy depending on local coordination with energy providers and policymakers. The analysis for this is to find a positive correlation between companies in the U.S. increasing revenue growth with green energy adoption of 50% shares or more. As of 2026, large public companies like FAANG (Facebook, now Meta, Apple, Amazon, and Googlde) have been emerging leaders in the adoption of green energy.


 # Repository structure


The following is the structure for this repository:

 ```
 rev-green-energy
├── _quarto.yml
├── data
|── images
├── docs
├── R
│   └── names.R
├── outputs
│   ├── employees_26.csv
│   ├── ghg20_22.csv
│   ├── green_rev20_24.csv
│   ├── green20_24.csv
│   └── revenue15_26.csv
├── scratch
│   ├── eda.qmd
│   ├── proposal.qmd
│   └── scratch.qmd
├── README.md
└── reports
|    └── blog-post.qmd
├── scripts
│   └── 1_clean_data.R
└── styles.scss
 ```

The `blog-post.qmd` hosts the entirety of the analysis. The `scratch` folder hosts the two ungraded final project check-points called `eda.qmd` and `proposal.qmd`, as well as a `scratch.qmd`. 

 # Data

 The data is not included, but can be found [here](https://docs.google.com/spreadsheets/d/15gJIm1T7x-wzhQlHjp4cBOVwXJJOORfB6DpMnTWYvTs/edit?usp=sharing). The data was compiled from different websites.

 For the green energy, it was recieved from EPA's Green Power Partnership National Top 100 accessed [here](https://www.epa.gov/greenpower/green-power-partnership-national-top-100).

 For the company size (number of employees) the data was retrieved [here](https://www.financecharts.com/screener/biggest-private-employers-country-us).


# Author and Contributers

**Author:** Monique Hernandez

**Instructor:** Max Czapanskiy

**Teaching Assistant:** Sloane Stephenson

 # References

Biggest employers in the US for oct 2026. (2026). Financecharts.Com; FinanceCharts. https://www.financecharts.com/screener/biggest-private-employers-country-us

US EPA, O. (2016, February 22). Green Power Partnership National Top 100. Www.Epa.Gov. https://www.epa.gov/greenpower/green-power-partnership-national-top-100