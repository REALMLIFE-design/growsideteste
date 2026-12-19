class_name CordinhaDaFilaDaEsquina
extends RefCounted

## Fatia 2824: a cordinha da fila da esquina organizava a fila do pão da padaria da esquina e a visita que puxava o assunto na cordinha da fila saía com o pedido da conversa e cada visita rendia prata

const PRECO_CORDINHA := 7321
const GORJETA_CORDINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CORDINHA)
	comprada = true

static func gorjeta_cordinha() -> int:
	return GORJETA_CORDINHA if comprada else 0
