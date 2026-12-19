class_name CalendarioDaEsquina
extends RefCounted

## Fatia 3684: Calendario da Esquina, O calendario da esquina marcava os feriados e datas importantes da visita..

const PRECO_DATA := 9347
const GORJETA_DATA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_DATA)
	comprada = true

static func gorjeta_data() -> int:
	return GORJETA_DATA if comprada else 0
