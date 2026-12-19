class_name CruzaMastroDaEsquina
extends RefCounted

## Fatia 1649: o cruza-mastro da esquina amarrava a corda da bandeira da festa da rua e a visita que dependurava o mastro garantia o dia da quermesse e cada visita rendia prata

const PRECO_cruzamastro := 3796
const GORJETA_cruzamastro := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_cruzamastro)
	comprada = true

static func gorjeta_cruzamastro() -> int:
	return GORJETA_cruzamastro if comprada else 0
