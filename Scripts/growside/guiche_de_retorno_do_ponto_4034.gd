class_name GuicheDeRetornoDoPontoLote4034
extends RefCounted

## Fatia 4034: Guiche de Retorno do Ponto, O guiche de retorno do ponto organizava as passagens da linha..

const PRECO_GUICHE_RETORNO_4034 := 9697
const GORJETA_GUICHE_RETORNO_4034 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GUICHE_RETORNO_4034)
	comprada = true

static func gorjeta_guiche_retorno_4034() -> int:
	return GORJETA_GUICHE_RETORNO_4034 if comprada else 0
