data <- read.csv("PiscinasAnom.csv", sep=";")
#grafica y vs x
plot(data$speed, data$y, pch=19)
# Ajustar el modelo de regresión logística
modelo1 <- glm(ANOMALAS~.,family = binomial(link = "logit"), data=data)
summary(modelo1)


prob_pred <- predict(modelo1, data, type="response")


y_pred <- ifelse(prob_pred >= 0.5, 1, 0)

#matriz de confusión
conf_matrix <- table(Predicho = y_pred, Observado = data$ANOMALAS)
