class_name ResfriadorDeOvosDoAdega
extends RefCounted

## Fatia 3971: Resfriador de Ovos da Adega, O resfriador de ovos da adega mantinha os produtos frescos..

const PRECO_OVOS_3971 := 9634
const GORJETA_OVOS_3971 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_OVOS_3971)
	comprada = true

static func gorjeta_ovos_3971() -> int:
	return GORJETA_OVOS_3971 if comprada else 0
