class_name CestaDaUvaDaEsquina
extends RefCounted

## Fatia 3074: a cesta da uva da esquina de vime trançado mostrava o cacho inteiro da vitrine da tarde e a visita que segurou a cesta da uva ganhou o bago doce de brinde e cada visita rendia prata

const PRECO_CESTAUVA := 8071
const GORJETA_CESTAUVA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CESTAUVA)
	comprada = true

static func gorjeta_cestauva() -> int:
	return GORJETA_CESTAUVA if comprada else 0
