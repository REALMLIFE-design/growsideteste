extends RefCounted
class_name CoracaoDoCorredor

## Fatia 178: o coração do Corredor, comprado na Loja por R$230: a
## imagem de santo de bolso que o Corredor carrega desde menino —
## empresta pra soletrar o caderninho: com a caderneta em dia, o
## santo amolece o coração dele: os juros do empréstimo caem pra
## 1.05 em vez de 1.10. Santo de bolso não vira agiota.

const PRECO_CORACAO := 230
const DESCONTO_EXTRA := 0.05

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_CORACAO):
		return false
	comprado = true
	return true

static func desconto_extra() -> float:
	if comprado:
		return DESCONTO_EXTRA
	return 0.0
