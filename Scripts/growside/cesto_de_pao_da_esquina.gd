class_name CestoDePaoDaEsquina
extends RefCounted

## Fatia 3589: Cesto de Pao da Esquina, O cesto de pao da esquina esquentava o pao frances antes do cafe da manha..

const PRECO_PAO := 9252
const GORJETA_PAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PAO)
	comprada = true

static func gorjeta_pao() -> int:
	return GORJETA_PAO if comprada else 0
