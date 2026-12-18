class_name BalancaDaFrutaDaEsquina
extends RefCounted

## Fatia 2989: a balanca da fruta da esquina de dois pratos pesava o cacho da banca com bom senso e a visita que pesou na balanca da fruta saiu com o quilo a mais de agrado e cada visita rendia prata

const PRECO_BALANCAFRUTA := 7816
const GORJETA_BALANCAFRUTA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BALANCAFRUTA)
	comprada = true

static func gorjeta_balancafruta() -> int:
	return GORJETA_BALANCAFRUTA if comprada else 0
