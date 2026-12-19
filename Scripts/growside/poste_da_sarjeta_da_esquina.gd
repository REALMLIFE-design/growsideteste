class_name PosteDaSarjetaDaEsquina
extends RefCounted

## Fatia 1729: o poste da sarjeta da esquina segurava a placa da rua torta da chuva e a visita que olhava o poste da sarjeta da esquina confirmava o endereço do recado e cada visita rendia prata

const PRECO_postesarjeta := 4036
const GORJETA_postesarjeta := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_postesarjeta)
	comprada = true

static func gorjeta_postesarjeta() -> int:
	return GORJETA_postesarjeta if comprada else 0
