class_name LampiãoDoPonto
extends RefCounted

## Fatia 1522: o lampião de vidro na porta do ponto clareava a chegada do fim de tarde e a visita que chegava na luz do lampião já entrava pra conversar e cada visita rendia prata

const PRECO_lampiaoponto := 3415
const GORJETA_lampiaoponto := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_lampiaoponto)
	comprada = true

static func gorjeta_lampiaoponto() -> int:
	return GORJETA_lampiaoponto if comprada else 0
