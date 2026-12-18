class_name BilheteDoOnibusDoPonto
extends RefCounted

## Fatia 2807: o bilhete do onibus do ponto carimbado pela cobradora guardava a viagem da semana e a visita que guardava o bilhete da volta recontava a viagem inteira na espera e cada visita rendia prata

const PRECO_BILHETEONIBUS := 7270
const GORJETA_BILHETEONIBUS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BILHETEONIBUS)
	comprada = true

static func gorjeta_bilheteonibus() -> int:
	return GORJETA_BILHETEONIBUS if comprada else 0
