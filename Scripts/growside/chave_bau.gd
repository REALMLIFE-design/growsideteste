extends RefCounted
class_name ChaveDoBau

## Fatia 180: a chave do baú, comprada na Loja por R$280: a chave
## enferrujada que abre o baú de metal no fundo da laje — espaço de
## quarentena que o antigo morador deixou escondido: com o cofre
## guardando a poupança, o baú soma +R$500 de teto a mais.

const PRECO_CHAVE := 280
const TETO_EXTRA := 500

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CHAVE):
		return false
	comprada = true
	return true

static func teto_extra() -> int:
	if comprada:
		return TETO_EXTRA
	return 0
