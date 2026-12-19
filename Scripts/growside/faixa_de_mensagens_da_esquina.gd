class_name FaixaDeMensagensDaEsquina
extends RefCounted

## Fatia 3950: Faixa de Mensagens da Esquina, A faixa de mensagens da esquina exibia os recados da banca..

const PRECO_FAIXA_MENSAGENS := 9613
const GORJETA_FAIXA_MENSAGENS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FAIXA_MENSAGENS)
	comprada = true

static func gorjeta_faixa_mensagens() -> int:
	return GORJETA_FAIXA_MENSAGENS if comprada else 0
