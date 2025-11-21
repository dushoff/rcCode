library(shellpipes)
library(ggplot2); theme_set(theme_bw())

startGraphics(height=3)

loadEnvironments()

cPlot <- (ggplot(IBM_v1_results_rep)
	+ aes(num_cases, after_stat(prop), group=1)
	+ geom_bar()
	+ xlab("Secondary cases per infector")
)

print(cPlot + facet_wrap(~beta))
