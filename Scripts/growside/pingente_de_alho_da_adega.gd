class_name PingenteDeAlhoDaAdega
extends RefCounted

## Fatia 1330: o pingente de alho trançado no batente da adega era a proteção da casa e o fregues que comprava uma cabeça levava a sorte de brinde e cada visita rendia prata

const PRECO_ALHO := 2839
const GORJETA_ALHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ALHO)
	comprada = true

static func gorjeta_alho() -> int:
	return GORJETA_ALHO if comprada else 0
