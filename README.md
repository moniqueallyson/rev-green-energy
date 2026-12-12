# Green Energy Adoption and Revenue Growth for Top U.S Public Companies
## EDS 222 Final Project: A Statistical Analysis on revenue growth and Green Energy Adoption

<p align="center">
  <img src="images/windy.avif" alt="solar energy in Morocco" width="600">
</p>


Link to access the [blog post](https://moniqueallyson.github.io/rev-green-energy/reports/blog-post.html).

# Purpose of repository

This repository contains the materials for the [Final Project](https://eds-222-stats-f26.github.io/final-project.html) for [EDS 222: Statistics for Environmental Data Science](https://bren.ucsb.edu/courses/eds-222), a course that is part of the Master of Environmental Data Science program completed at the Bren School of Environmental Science and Management.


 # Background

Top 100 public companies generate billions in revenue in the U.S. alone and are seeking solutions to minimize their carbon emissions and adhere to environmental policies, as well as societal pressure from conscious consumers (REI 2025). Companies on a global scale are committing to and transitioning to green, or renewable, energy, and steering away from traditional reserves, fossil fuels, as depletion occurs through intense usage. Renewable energy offers a challenge and an opportunity for companies, as solutions may differ between sectors and across regions.

The purpose of this analysis is to investigate the association between top public companies in the U.S. with at least 50% shares of renewable energy and their revenue growth. As of 2026, large public companies like FAANG (Facebook or *Meta*, Apple, Amazon, and Google) have been committing to be carbon neutral by 2030, specifically Apple, across their supply chain and products categorized as a Scope 3 set by Greenhouse Gas protocols (Apple Newsroom 2020).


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

 The raw data is not included in this repository, but can be found in my personal Google Sheet [here](https://docs.google.com/spreadsheets/d/15gJIm1T7x-wzhQlHjp4cBOVwXJJOORfB6DpMnTWYvTs/edit?usp=sharing). The data was compiled from different websites and is uncleaned.

 For the clean data, you can access it through the `outputs` folder. There are four datasets that were cleaned, with a pair combined as well.

 For the green energy, it was recieved from EPA's Green Power Partnership National Top 100 accessed [here](https://www.epa.gov/greenpower/green-power-partnership-national-top-100).

 For the company size (number of employees) the data was retrieved [here](https://www.financecharts.com/screener/biggest-private-employers-country-us).

 For revenue, it was retreived from Pyzia[here](https://www.pyzia.app/indicators/total-revenue/2017). This dataset comes from SEC EDGAR dataset.

 For GHG, acquire it from this Google Sheet [here](https://docs.google.com/spreadsheets/d/19MQbZbrCu4HpAWe6NU92CioYQ7KE8FvD9vl-r9qSjJg/edit?gid=1986052149#gid=1986052149), last accessed December 11, 2026.


# Author and Contributers

**Author:** Monique Hernandez

**Instructor:** Max Czapanskiy

**Teaching Assistant:** Sloane Stephenson

 # References

Apple. (2020, July 21). Apple commits to be 100 percent carbon neutral for its supply chain and products by 2030. Apple Newsroom. [available here](https://www.apple.com/newsroom/2020/07/apple-commits-to-be-100-percent-carbon-neutral-for-its-supply-chain-and-products-by-2030/)

Biggest private employers in the US for October 2026. (2026). FinanceCharts.[available here](https://www.financecharts.com/screener/biggest-private-employers-country-us)

Pyzia. (n.d.). Total revenue by company in 2017. [available here](https://www.pyzia.app/indicators/total-revenue/2017)(accessed December 11, 2026)

Renewable Energy Institute. (2025, April 2). Corporate sustainability & renewable energy: How businesses are transitioning to a greener future. [available here](https://www.renewableinstitute.org/corporate-sustainability-renewable-energy-how-businesses-are-transitioning-to-a-greener-future/)

U.S. Environmental Protection Agency. (2016, February 22). Green Power Partnership national top 100. [available here](https://www.epa.gov/greenpower/green-power-partnership-national-top-100)

U.S. Environmental Protection Agency. (2020). Scope 1 and scope 2 inventory guidance. [available here](https://www.epa.gov/climateleadership/scope-1-and-scope-2-inventory-guidance)