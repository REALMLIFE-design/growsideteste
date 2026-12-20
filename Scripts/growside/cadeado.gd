extends RefCounted
class_name CadeadoDaMochila

## O cadeado da mochila: ferro comprado na Loja do celular por R$250.
## Instalado, se o Levi cair na conducao, ate 3 brisa sobrevivem no
## fundo falso da mochila — a policia leva o resto, mas nao leva tudo.
## Contra cofre de delegacia nao existe chave.

const PRECO_CADEADO := 250
const PROTECAO := 3

static var instalado := false

static func instalar() -> bool:
	if instalado:
		return false
	if not Grana.gastar(PRECO_CADEADO):
		return false
	instalado = true
	return true
