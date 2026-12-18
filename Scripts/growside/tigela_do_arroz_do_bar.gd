class_name TigelaDoArrozDoBar
extends RefCounted

## Fatia 3038: a tigela do arroz do bar de barro grosso manteve o arroz quente até o fim da rodada e a visita que raspou a tigela do arroz ganhou o farelo dourado do fundo e cada visita rendia prata

const PRECO_TIGELAARROZ := 7963
const GORJETA_TIGELAARROZ := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TIGELAARROZ)
	comprada = true

static func gorjeta_tigelaarroz() -> int:
	return GORJETA_TIGELAARROZ if comprada else 0
