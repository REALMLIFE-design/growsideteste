class_name TampaDaCaixaSom
extends RefCounted

## Tampa da Caixa de Som: R$260 na Loja do celular. A tampa
## forrada de alto-falante extra na caixa do sedan: instalar o som
## da garagem devolve +R$25 de bônus do fornecedor.

const PRECO_TAMPA := 260
const BONUS_SOM := 25

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_TAMPA):
		return false
	comprada = true
	return true

static func bonus_som() -> int:
	if comprada:
		return BONUS_SOM
	return 0
