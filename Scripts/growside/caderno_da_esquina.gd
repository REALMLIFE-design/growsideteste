class_name CadernoDaEsquina
extends RefCounted

## Fatia 3704: Caderno da Esquina, O caderno da esquina anotava os pedidos da visita e as dividas da banca..

const PRECO_NOTAS := 9367
const GORJETA_NOTAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_NOTAS)
	comprada = true

static func gorjeta_notas() -> int:
	return GORJETA_NOTAS if comprada else 0
