class_name TrocoDaGuichetaDoPonto
extends RefCounted

## Fatia 2822: o troco da guicheta do ponto voltava nas moedas pequenas da cobradora e a visita que recebia o troco da guicheta conferia a moeda no brilho da portinhola e cada visita rendia prata

const PRECO_TROCOTROCO := 7315
const GORJETA_TROCOTROCO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TROCOTROCO)
	comprada = true

static func gorjeta_troco() -> int:
	return GORJETA_TROCOTROCO if comprada else 0
