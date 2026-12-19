class_name CachepoDeJanelaDoPonto
extends RefCounted

## Fatia 2602: cachepo de cimento pendurado na janela do ponto

const PRECO_CACHEPOJANELA := 6655
const GORJETA_CACHEPOJANELA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CACHEPOJANELA)
	comprada = true

static func gorjeta_cachepojanela() -> int:
	return GORJETA_CACHEPOJANELA if comprada else 0
