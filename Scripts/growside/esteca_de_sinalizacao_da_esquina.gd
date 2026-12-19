class_name EstecaDeSinalizacaoDaEsquina
extends RefCounted

## Fatia 3875: Esteca de Sinalizacao da Esquina, A esteca de sinalizacao da esquina apontava as direcoes da banca..

const PRECO_SINALIZACAO_3875 := 9538
const GORJETA_SINALIZACAO_3875 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SINALIZACAO_3875)
	comprada = true

static func gorjeta_sinalizacao_3875() -> int:
	return GORJETA_SINALIZACAO_3875 if comprada else 0
