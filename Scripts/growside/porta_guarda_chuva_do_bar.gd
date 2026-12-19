class_name PortaGuardaChuvaDoBar
extends RefCounted

## Fatia 1468: o porta-guarda-chuva de lata na porta do bar juntava os guarda-chuva da chuva e a visita que esquecia o guarda-chuva voltava na outra tarde buscar e tomava outra gelada e cada visita rendia prata

const PRECO_portagchuva := 3253
const GORJETA_portagchuva := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_portagchuva)
	comprada = true

static func gorjeta_portagchuva() -> int:
	return GORJETA_portagchuva if comprada else 0
