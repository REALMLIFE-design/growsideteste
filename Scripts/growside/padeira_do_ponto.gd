class_name PadeiraDoPonto
extends RefCounted

## Fatia 1302: a padeira da vila deixava o pão da manhã na janela do ponto e o cheiro de pão quente puxava fila antes do sol nascer e cada visita rendia prata

const PRECO_PADEIRA := 2755
const GORJETA_PADEIRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PADEIRA)
	comprada = true

static func gorjeta_padeira() -> int:
	return GORJETA_PADEIRA if comprada else 0
