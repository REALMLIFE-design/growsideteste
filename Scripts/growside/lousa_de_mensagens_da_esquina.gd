class_name LousaDeMensagensDaEsquina
extends RefCounted

## Fatia 3824: Lousa de Mensagens da Esquina, A lousa de mensagens da esquina exibia as mensagens da banca com giz..

const PRECO_MENSAGENS := 9487
const GORJETA_MENSAGENS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MENSAGENS)
	comprada = true

static func gorjeta_mensagens() -> int:
	return GORJETA_MENSAGENS if comprada else 0
