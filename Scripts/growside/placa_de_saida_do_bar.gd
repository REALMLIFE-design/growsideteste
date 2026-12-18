class_name PlacaDeSaidaDoBar
extends RefCounted

## Fatia 1273: a placa de SAIDA luminosa acima da porta do bar mostrava o caminho pro fregues bêbado e a visita saia pela porta certa sem derrubar o copo e cada visita rendia prata

const PRECO_SAIDA := 2668
const GORJETA_SAIDA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SAIDA)
	comprada = true

static func gorjeta_saida() -> int:
	return GORJETA_SAIDA if comprada else 0
