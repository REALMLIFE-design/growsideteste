class_name CadernoDaPassagemDoPonto
extends RefCounted

## Fatia 2847: o caderno da passagem do ponto anotava a viagem do passageiro da roça no papel de pauta e a visita que assinava o caderno da passagem devia pro fim do mes e cada visita rendia prata

const PRECO_CADERNO := 7390
const GORJETA_CADERNO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CADERNO)
	comprada = true

static func gorjeta_caderno() -> int:
	return GORJETA_CADERNO if comprada else 0
