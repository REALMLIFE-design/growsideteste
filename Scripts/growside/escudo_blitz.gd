class_name EscudoDaBlitz
extends RefCounted

## Escudo da Blitz: R$240 na Loja do celular. O guarda-chuva de
## lona na porta da hora do aperto: quando a blitz começa, o Calor
## sobe 6.0 pontos a menos.

const PRECO_ESCUDO := 240
const AMORTECIMENTO := 6.0

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_ESCUDO):
		return false
	comprada = true
	return true

static func amortecer() -> void:
	if comprada:
		Calor.nivel = maxf(Calor.nivel - AMORTECIMENTO, 0.0)
