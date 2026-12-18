class_name CordinhaDaBancaDaEsquina
extends RefCounted

## Fatia 2944: a cordinha da banca da esquina amarrava o papelao do preco na perna da mesa e a visita que leu a cordinha da banca regateou rindo do feirante e cada visita rendia prata

const PRECO_CORDINHABANCA := 7681
const GORJETA_CORDINHABANCA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CORDINHABANCA)
	comprada = true

static func gorjeta_cordinhabanca() -> int:
	return GORJETA_CORDINHABANCA if comprada else 0
