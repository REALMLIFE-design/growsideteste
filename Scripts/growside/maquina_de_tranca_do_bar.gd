class_name MaquinaDeTrancaDoBar
extends RefCounted

## Fatia 2448: A maquina de tranca heranca da tia que era costureira, encostada no balcao do bar, virando enfeite que toda freguesia pergunta.

const PRECO_maqtranca := 6193
const GORJETA_maqtranca := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_maqtranca)
	comprada = true

static func gorjeta_maqtranca() -> int:
	return GORJETA_maqtranca if comprada else 0
