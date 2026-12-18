class_name MoedaDaGuichetaDoPonto
extends RefCounted

## Fatia 3162: a moeda da guicheta do ponto de brilho novo voltou no troco da manha com a data da linha gravada e a visita que guardou a moeda da guicheta voltou no dia certo pra viagem e cada visita rendia prata

const PRECO_MOEDAGUICHETA := 8335
const GORJETA_MOEDAGUICHETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MOEDAGUICHETA)
	comprada = true

static func gorjeta_moedaguicheta() -> int:
	return GORJETA_MOEDAGUICHETA if comprada else 0
