class_name FaixaDeRecadosDaEsquina
extends RefCounted

## Fatia 3940: Faixa de Recados da Esquina, A faixa de recados da esquina exibia as mensagens da banca..

const PRECO_FAIXA_RECADOS := 9603
const GORJETA_FAIXA_RECADOS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FAIXA_RECADOS)
	comprada = true

static func gorjeta_faixa_recados() -> int:
	return GORJETA_FAIXA_RECADOS if comprada else 0
