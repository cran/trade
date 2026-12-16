## ----beer-cournot, message=FALSE----------------------------------------------
library(trade)
prodNames <- c("BUD", "OLD STYLE", "MILLER", "MILLER-LITE",
               "OTHER-LITE", "OTHER-REG")
owner <- c("BUD", "OLD STYLE", "MILLER", "MILLER",
           "OTHER-LITE", "OTHER-REG")
price <- c(.0441, .0328, .0409, .0396, .0387, .0497)
quantities <- c(.066, .172, .253, .187, .099, .223) * 100
margins <- c(.3830, .5515, .5421, .5557, .4453, .3769)
tariff <- c(0, 0, 0, 0, .1, .1)

result.logit.cournot <- logit_cournot_tariff(
  prices = price,
  quantities = quantities,
  margins = margins,
  owner = owner,
  tariffPost = tariff,
  labels = prodNames
)

round(cbind(before = calcPrices(result.logit.cournot),
            after = calcPrices(result.logit.cournot, FALSE)), 5)

## ----beer-alm-----------------------------------------------------------------
result.logit.cournot.alm <- logit_cournot_tariff(
  prices = price,
  quantities = quantities,
  margins = margins,
  owner = owner,
  mktElast = -1.5,
  calibration = "alm",
  tariffPost = tariff,
  labels = prodNames
)

summary(result.logit.cournot.alm, market = TRUE)

