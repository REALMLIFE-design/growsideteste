class_name CuscuzDaPanelaDaAdega
extends RefCounted

## Fatia 1425: o cuscuz da panela de barro na adega era o café da manhã do fregues da feira e quem provava o cuscuz no barro jurava que o milho sabia mais doce e cada visita rendia prata

const PRECO_CUSCUZPANELA := 3124
const GORJETA_CUSCUZPANELA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CUSCUZPANELA)
	comprada = true

static func gorjeta_cuscuzpanela() -> int:
	return GORJETA_CUSCUZPANELA if comprada else 0
