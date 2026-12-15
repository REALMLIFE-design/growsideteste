extends RefCounted
class_name BoneAbaReta

## Bone aba reta: o Nino puxa a aba sobre o rosto e o rosto vira
## generico. R$120 na Loja do celular: com o bone no pe (na cabeca,
## no caso), a patrulha demora a reconhecer quem ta correndo — o
## policial perseguia 10% mais devagar. Fugir continuo possivel sem
## o bone; com ele, cada segundo de corrida rende mais chao.

const PRECO_BONE := 120
const FATOR_RECONHECIMENTO := 0.9

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_BONE):
		return false
	comprado = true
	return true

static func fator_reconhecimento() -> float:
	if comprado:
		return FATOR_RECONHECIMENTO
	return 1.0
