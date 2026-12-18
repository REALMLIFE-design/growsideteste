class_name PortaGuardachuvaDoPonto
extends RefCounted

## Fatia 2627: o porta-guarda-chuva encostado na parede do ponto, sempre pronto pra chuva caprichosa da vila

const PRECO_PORTAGUARDACHUVA := 6730
const GORJETA_PORTAGUARDACHUVA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PORTAGUARDACHUVA)
	comprada = true

static func gorjeta_portaguardachuva() -> int:
	return GORJETA_PORTAGUARDACHUVA if comprada else 0
