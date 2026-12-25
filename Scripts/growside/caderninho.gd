extends Node
class_name Caderninho

## O Caderninho do Levi: o save completo do GROWSIDE. Enquanto o save da
## base guarda so carteira e posicao, o Caderninho grava TODA a vida:
## carteira do Grana, Calor, Bicos, Clientes, Gangue, Ponto, quintal,
## Comendador, Da Mare e Temporada. JSON em user:// com save_version,
## autosave de minuto em minuto e no fechamento do app.

const SAVE_PATH := "user://growside_save.json"
const SAVE_VERSION := 2
const VERSOES_ACEITAS := [1, 2]
const INTERVALO_AUTOSAVE := 60.0

var _tick := 0.0

func _ready() -> void:
	carregar()

func _process(delta: float) -> void:
	_tick += delta
	if _tick >= INTERVALO_AUTOSAVE:
		_tick = 0.0
		salvar()

func _notification(what: int) -> void:
	if what == NOTIFICATION_WM_CLOSE_REQUEST:
		salvar()

func coletar() -> Dictionary:
	var dados := {
		"save_version": SAVE_VERSION,
		"grana": Grana.grana,
		"grana_suja": Grana.grana_suja,
		"brisa": Grana.brisa,
		"diamantes": Grana.diamantes,
		"sementes": Grana.sementes,
		"mochila": MochilaTermica.comprada,
		"corrente": CorrenteDaBoca.seguidas,
		"corrente_recorde": CorrenteDaBoca.recorde,
		"adega": AdegaDoSet.estoque,
		"fm": FmPirata.comprada,
		"fm_propagandas": FmPirata.propagandas,
		"boletins": BoletimDoSet.boletins_fechados,
		"cachorro": CachorroDoQuintal.adotada,
		"banquetes": BanqueteDoSet.banquetes,
		"mutiroes": MutiraoDaFaxina.mutiroes,
		"seguro": SeguroDoSet.cobertura,
		"apolices": SeguroDoSet.apolices,
		"estatua": EstatuaDoSet.construida,
		"faxinas": Bicos.faxinas,
		"cadeado": CadeadoDaMochila.instalado,
		"compras_no_bar": BarDoPixote.compras_no_bar,
		"rota": RotaDaMoto.comprada,
		"adubo": AduboDoPeixeiro.ativo,
		"camera": CameraDoQuintal.instalada,
		"contrato": ContratoDaDona.assinado,
		"guilda": GuildaDosMotos.filiada,
		"rifas": RifaDoSet.bilhetes,
		"rifas_ganhas": RifaDoSet.premios,
		"acordo": AcordoDaMare.firmado,
		"andar": SegundoAndar.construido,
		"voz": VozDoChefao.instalada,
		"cobradas": Bicos.cobradas,
		"zeladas": Bicos.zeladas,
		"boca": BocaDoCorredor.fechada,
		"bone": BoneAbaReta.comprado,
		"carteira": CarteiraFalsa.comprada,
		"panela": PanelaDePressao.comprada,
		"dede": PacoteDoDede.fechado,
		"fidelidade": FidelidadeDaEsquina.comprado,
		"sacola": SacolaDoCorredor.comprada,
		"farol": FarolDeLed.comprado,
		"ventilador": VentiladorDoQuintal.comprado,
		"amuleto": AmuletoDaMadrinha.comprado,
		"antena": AntenaNovinha.comprada,
		"caderneta": CadernetaDoFiado.comprada,
		"advogado": AdvogadoDoSet.contratado,
		"balanca": BalancaDePrecisao.comprada,
		"fita": FitaDePiso.comprada,
		"sino": SinoDaPorta.comprado,
		"sinos": SinoDaPorta.duplas,
		"vela": VelaDoAltar.comprada,
		"capuz": CapuzDoSilencio.comprado,
		"nome": NomeNaRua.comprado,
		"caixa": CaixaDeSomDoSet.comprada,
		"sinal": SinalDoComendador.comprado,
		"lampiao": LampiaoDoQuintal.comprado,
		"termometro": TermometroDoCorredor.comprado,
		"veludo": CarteiraDeVeludo.comprada,
		"varal": ChaveDoVaral.comprada,
		"colete": ColeteDoVaranda.comprado,
		"copo": CopoDoPandao.comprado,
		"cordao": CordaoDeOuro.comprado,
		"apito": ApitoDoVigia.comprado,
		"pote": PoteDoCofre.comprado,
		"cartao_taxi": CartaoDoTaxi.comprado,
		"bilhete_premiado": BilhetePremiado.comprado,
		"gravata": GravataDoFechamento.comprado,
		"gelo_seco": GeloSecoDaFesta.comprado,
		"peneira": PeneiraDeTela.comprada,
		"valvula": ValvulaNova.comprada,
		"bag_lona": BagDeLona.comprada,
		"grito": GritoDaPraca.comprado,
		"bolsa": BolsaCosturada.comprada,
		"apostila": ApostilaDaPraca.comprada,
		"garrafa": GarrafaDoRecado.comprada,
		"luva": LuvaDeCouro.comprada,
		"estojo": EstojoDoCobrador.comprado,
		"chaveiro": ChaveiroDoSindicato.comprado,
		"fone": FoneDoPinho.comprado,
		"gelo": CaixaDeGelo.comprada,
		"tapete": TapeteDaPorta.comprado,
		"sobremesa": SobremesaDaVo.comprada,
		"dado": DadoDoVinte.comprado,
		"capa": CapaDeChuva.comprada,
		"lanche": LancheDaGalera.comprado,
		"placa": PlacaDeCobre.comprada,
		"colete_guilda": ColeteDaGuilda.comprado,
		"radinho": RadinhoDaBoca.comprado,
		"torneira": TorneiraDoQuintal.comprada,
		"luva_jardinagem": LuvaDeJardinagem.comprada,
		"selo": SeloDaApolice.comprada,
		"nitro": KitDoNitro.comprada,
		"relogio": RelogioDaVo.comprada,
		"camiseta": CamisetaDoSet.comprada,
		"fardo": FardoDoAtacado.comprada,
		"buzina": BuzinaDoCorre.comprada,
		"ficha": FichaDoCorredor.comprada,
		"isqueiro": IsqueiroDaEsquina.comprada,
		"geladeira": GeladeiraDoPonto.comprada,
		"caixa_som": CaixaDeSomDoSetDoBaile.comprada,
		"terno": TernoDoNino.no_corpo,
		"sobretudo": SobretudoDoCorre.no_corpo,
		"quadro": QuadroDoFundador.pendurado,
		"sofa_sede": SofaDaSede.comprada,
		"luva_chefao": LuvaDoChefao.comprada,
		"chaveiro_apolice": ChaveiroDaApolice.comprada,
		"moeda_reves": MoedaDoReves.comprada,
		"chinelo_placa": ChineloDaPlaca.comprada,
		"galao_oleo": GalaoDoOleo.comprada,
		"copinho_evento": CopinhoDoEvento.comprada,
		"tampa_cofre": TampaDoCofre.comprada,
		"antena_som": AntenaDoSom.comprada,
		"farol_neblina": FarolDeNeblina.comprada,
		"confete_virada": ConfeteDaVirada.comprada,
		"caneta_rifa": CanetaDaRifa.comprada,
		"palete_armazem": PaleteDoArmazem.comprada,
		"papeleira_balcao": PapeleiraDoBalcao.comprada,
		"carbono_acordo": CarbonoDoAcordo.comprada,
		"gaveta_troco": GavetaDoTroco.comprada,
		"florinte_sala": FlorinteDaSala.comprada,
		"apito_mestre": ApitoDoMestre.comprado,
		"bala_de_menta": BalaDeMenta.comprada,
		"cesta_do_cuidador": CestaDoCuidador.comprada,
		"barrica_da_roca": BarricaDaRoca.comprada,
		"regador_de_cobre": RegadorDeCobre.comprado,
		"aba_da_banca": AbaDaBanca.comprada,
		"ampulheta_do_bar": AmpulhetaDoBar.comprada,
		"porta_isopor": PortaIsopor.comprada,
		"bau_da_moto": BauDaMoto.comprado,
		"filtro_de_barro": FiltroDeBarro.comprado,
		"casaco_do_despachante": CasacoDoDespachante.comprado,
		"trevo_de_quatro_folhas": TrevoDeQuatroFolhas.comprado,
		"lata_de_tinta": LataDeTinta.comprada,
		"funil_de_zinco": FunilDeZinco.comprado,
		"coxim_do_evento": CoximDoEvento.comprado,
		"fita_de_cetim": FitaDeCetim.comprado,
		"aromatizante_do_taxi": AromatizanteDoTaxi.comprado,
		"pano_do_cofre": PanoDoCofre.comprado,
		"cartucho_da_rifa": CartuchoDaRifa.comprado,
		"cera_da_carroceria": CeraDaCarroceria.comprado,
		"balanca_do_quiosque": BalancaDoQuiosque.comprado,
		"corda_do_fardo": CordaDoFardo.comprado,
		"palha_de_aco": PalhaDeAco.comprado,
		"carimbo_da_firma": CarimboDaFirma.comprado,
		"canetinha_do_boletim": CanetinhaDoBoletim.comprado,
		"ventinho_da_virada": VentinhoDaVirada.comprado,
		"pingente_do_chefao": PingenteDoChefao.comprado,
		"guardanapo_da_sede": GuardanapoDaSede.comprado,
		"porta_retrato_da_sala": PortaRetratoDaSala.comprado,
		"luminoso_do_bar": LuminosoDoBar.comprado,
		"toalha_da_adega": ToalhaDaAdega.comprado,
		"capa_de_chuva_do_frete": CapaDeChuvaDoFrete.comprado,
		"fita_de_luz_do_baile": FitaDeLuzDoBaile.comprado,
		"pingente_da_vitrine": PingenteDaVitrine.comprado,
		"mochila_da_apolice": MochilaDaApolice.comprado,
		"pata_da_sorte": PataDaSorte.comprado,
		"pincel_da_risca": PincelDaRisca.comprado,
		"bico_da_tinta": BicoDaTinta.comprado,
		"cerdinha_do_canteiro": CerdinhaDoCanteiro.comprado,
		"pastilha_da_esquina": PastilhaDaEsquina.comprado,
		"toalhinha_da_banca": ToalhinhaDaBanca.comprado,
		"espiral_do_zelador": EspiralDoZelador.comprado,
		"pendrive_da_playlist": PendriveDaPlaylist.comprado,
		"pote_de_biscoito_da_sede": PoteDeBiscoitoDaSede.comprado,
		"bobina_do_caixa": BobinaDoCaixa.comprada,
		"almofada_do_carimbo": AlmofadaDoCarimbo.comprada,
		"ventosa_do_painel": VentosaDoPainel.comprada,
		"globo_da_pista": GloboDaPista.comprado,
		"estepe_da_roca": EstepeDaRoca.comprado,
		"lupa_da_clausula": LupaDaClausula.comprada,
		"papelao_do_lote": PapelaoDoLote.comprado,
		"regua_da_margem": ReguaDaMargem.comprada,
		"tigela_do_saque": TigelaDoSaque.comprada,
		"pizarra_do_bar": PizarraDoBar.comprada,
		"faixa_refletiva_do_frete": FaixaRefletivaDoFrete.comprada,
		"bandeja_da_sede": BandejaDaSede.comprada,
		"encosto_do_banco": EncostoDoBanco.comprada,
		"carrinho_de_feira": CarrinhoDeFeira.comprada,
		"prateleira_do_fiado": PrateleiraDoFiado.comprada,
		"ventilador_da_garagem": VentiladorDaGaragem.comprada,
		"cortina_do_baile": CortinaDoBaile.comprada,
		"fita_gomada": FitaGomada.comprada,
		"grampeador_da_mesa": GrampeadorDaMesa.comprada,
		"palete_do_atacado": PaleteDoAtacado.comprada,
		"apontador_do_boletim": ApontadorDoBoletim.comprada,
		"carteirinha_do_cofre": CarteirinhaDoCofre.comprada,
		"porta_copos_da_sede": PortaCoposDaSede.comprada,
		"casquinha_do_bar": CasquinhaDoBar.comprada,
		"amendoim_do_bar": AmendoimDoBar.comprada,
		"campo_de_trigo_da_vila": CampoDeTrigoDaVila.comprada,
		"vento_na_plantacao": VentoNaPlantation.comprada,
		"por_do_sol_da_vila": DouradoDaVila.comprada,
		"posfx_tela": PosFxTela.comprada,
		"placa_smoke_way_do_ponto": PlacaSmokeWayDoPonto.comprada,
		"orelhao_do_ponto": OrelhaoDoPonto.comprada,
		"balanca_da_adega": BalancaDaAdega.comprada,
		"caixa_de_correio_da_esquina": CaixaDeCorreioDaEsquina.comprada,
		"geladeira_do_bar": GeladeiraDoBar.comprada,
		"barril_de_gelo_do_ponto": BarrilDeGeloDoPonto.comprada,
		"toalha_vermelha_do_bar": ToalhaVermelhaDoBar.comprada,
		"bicicleta_da_esquina": BicicletaDaEsquina.comprada,
		"balde_da_adega": BaldeDaAdega.comprada,
		"pia_do_quintal": PiaDoQuintal.comprada,
		"radio_do_ponto": RadioDoPonto.comprada,
		"jukebox_do_bar": JukeboxDoBar.comprada,
		"bola_de_gude_da_esquina": BolaDeGudeDaEsquina.comprada,
		"vela_da_adega": VelaDaAdega.comprada,
		"mesa_do_quintal": MesaDoQuintal.comprada,
		"prateleira_do_ponto": PrateleiraDoPonto.comprada,
		"porta_chaves_do_bar": PortaChavesDoBar.comprada,
		"floreira_da_esquina": FloreiraDaEsquina.comprada,
		"porta_guardanapo_da_adega": PortaGuardanapoDaAdega.comprada,
		"vassoura_do_quintal": VassouraDoQuintal.comprada,
		"mural_de_avisos_do_ponto": MuralDeAvisosDoPonto.comprada,
		"placa_de_saida_do_bar": PlacaDeSaidaDoBar.comprada,
		"lixeira_da_esquina": LixeiraDaEsquina.comprada,
		"cumbuca_da_adega": CumbucaDaAdega.comprada,
		"portao_novo_do_quintal": PortaoNovoDoQuintal.comprada,
		"ventilador_de_teto_do_ponto": VentiladorDeTetoDoPonto.comprada,
		"espelho_do_bar": EspelhoDoBar.comprada,
		"ferradura_da_esquina": FerraduraDaEsquina.comprada,
		"cesto_de_vime_da_adega": CestoDeVimeDaAdega.comprada,
		"comedouro_do_quintal": ComedouroDoQuintal.comprada,
		"quadro_do_time_do_ponto": QuadroDoTimeDoPonto.comprada,
		"abridor_de_parede_do_bar": AbridorDeParedeDoBar.comprada,
		"guitarra_da_esquina": GuitarraDaEsquina.comprada,
		"abajur_da_adega": AbajurDaAdega.comprada,
		"cadeira_de_balanco_do_quintal": CadeiraDeBalancoDoQuintal.comprada,
		"espiral_do_ponto": EspiralDoPonto.comprada,
		"palpiteiro_do_bar": PalpiteiroDoBar.comprada,
		"grafite_da_esquina": GrafiteDaEsquina.comprada,
		"tampa_de_barro_da_adega": TampaDeBarroDaAdega.comprada,
		"regador_do_quintal": RegadorDoQuintal.comprada,
		"livro_de_contas_do_ponto": LivroDeContasDoPonto.comprada,
		"cortininha_do_bar": CortininhaDoBar.comprada,
		"tabuleiro_de_dama_da_esquina": TabuleiroDeDamaDaEsquina.comprada,
		"viola_da_adega": ViolaDaAdega.comprada,
		"banco_de_tronco_do_quintal": BancoDeTroncoDoQuintal.comprada,
		"porta_bilhete_do_ponto": PortaBilheteDoPonto.comprada,
		"quadro_de_recorde_do_bar": QuadroDeRecordeDoBar.comprada,
		"faixa_de_pedestre_da_esquina": FaixaDePedestreDaEsquina.comprada,
		"garrafao_de_vidro_da_adega": GarrafaoDeVidroDaAdega.comprada,
		"caminho_de_pedra_do_quintal": CaminhoDePedraDoQuintal.comprada,
		"padeira_do_ponto": PadeiraDoPonto.comprada,
		"porta_dentes_do_bar": PortaDentesDoBar.comprada,
		"campainha_da_esquina": CampainhaDaEsquina.comprada,
		"castical_da_adega": CasticalDaAdega.comprada,
		"lampiao_de_querosene_do_quintal": LampiaoDeQueroseneDoQuintal.comprada,
		"bandeija_do_ponto": BandeijaDoPonto.comprada,
		"cesto_de_lata_do_bar": CestoDeLataDoBar.comprada,
		"caixa_dagua_da_esquina": CaixaDaguaDaEsquina.comprada,
		"porta_tampa_da_adega": PortaTampaDaAdega.comprada,
		"pedra_da_sorte_do_quintal": PedraDaSorteDoQuintal.comprada,
		"ferro_de_passar_do_ponto": FerroDePassarDoPonto.comprada,
		"bola_de_bilhar_do_bar": BolaDeBilharDoBar.comprada,
		"planta_pendurada_da_esquina": PlantaPenduradaDaEsquina.comprada,
		"cepo_de_corte_da_adega": CepoDeCorteDaAdega.comprada,
		"porta_ferramenta_do_quintal": PortaFerramentaDoQuintal.comprada,
		"coador_de_pano_do_ponto": CoadorDePanoDoPonto.comprada,
		"porta_guardanapo_do_bar": PortaGuardanapoDoBar.comprada,
		"ponto_de_onibus_da_esquina": PontoDeOnibusDaEsquina.comprada,
		"radio_velho_da_adega": RadioVelhoDaAdega.comprada,
		"tanque_de_lavar_do_quintal": TanqueDeLavarDoQuintal.comprada,
		"caderno_de_encomenda_do_ponto": CadernoDeEncomendaDoPonto.comprada,
		"porta_canudos_do_bar": PortaCanudosDoBar.comprada,
		"orelhao_da_esquina": OrelhaoDaEsquina.comprada,
		"barril_de_vinagre_da_adega": BarrilDeVinagreDaAdega.comprada,
		"galinha_caipira_do_quintal": GalinhaCaipiraDoQuintal.comprada,
		"garrafa_termica_do_ponto": GarrafaTermicaDoPonto.comprada,
		"sinuca_de_lata_do_bar": SinucaDeLataDoBar.comprada,
		"banca_de_jornal_da_esquina": BancaDeJornalDaEsquina.comprada,
		"pingente_de_alho_da_adega": PingenteDeAlhoDaAdega.comprada,
		"chiqueiro_do_quintal": ChiqueiroDoQuintal.comprada,
		"pote_de_canela_do_ponto": PoteDeCanelaDoPonto.comprada,
		"lousa_de_giz_do_bar": LousaDeGizDoBar.comprada,
		"bomba_de_gasolina_da_esquina": BombaDeGasolinaDaEsquina.comprada,
		"rede_de_descanso_da_adega": RedeDeDescansoDaAdega.comprada,
		"cisterna_do_quintal": CisternaDoQuintal.comprada,
		"horta_da_vovo_do_quintal": HortaDaVovoDoQuintal.comprada,
		"banco_de_praca_do_ponto": BancoDePracaDoPonto.comprada,
		"estante_de_garrafas_da_adega": EstanteDeGarrafasDaAdega.comprada,
		"poste_de_luz_da_esquina": PosteDeLuzDaEsquina.comprada,
		"fliperama_do_bar": FliperamaDoBar.comprada,
		"varal_de_roupa_do_quintal": VaralDeRoupaDoQuintal.comprada,
		"tonel_dourado_da_adega": TonelDouradoDaAdega.comprada,
		"lanterna_verde_da_esquina": LanternaVerdeDaEsquina.comprada,
		"cavaquinho_do_bar": CavaquinhoDoBar.comprada,
		"rede_de_descanso_do_quintal": RedeDeDescansoDoQuintal.comprada,
		"balcao_de_fumeway_do_ponto": BalcaoDeFumewayDoPonto.comprada,
		"barril_de_carvalho_da_adega": BarrilDeCarvalhoDaAdega.comprada,
		"caixa_de_som_da_esquina": CaixaDeSomDaEsquina.comprada,
		"placa_de_neon_do_bar": PlacaDeNeonDoBar.comprada,
		"cerca_de_madeira_do_quintal": CercaDeMadeiraDoQuintal.comprada,
		"cinta_da_carga_do_frete": CintaDaCargaDoFrete.comprada,
		"tecido_do_teto_do_taxi": TecidoDoTetoDoTaxi.comprada,
		"balanca_digital_do_mercado": BalancaDigitalDoMercado.comprada,
		"sineta_do_fiado": SinetaDoFiado.comprada,
		"mangueira_da_garagem": MangueiraDaGaragem.comprada,
		"estroboscopio_do_baile": EstroboscopioDoBaile.comprada,
		"fita_metrica_da_encomenda": FitaMetricaDaEncomenda.comprada,
		"etiqueteira_dos_contratos": EtiqueteiraDosContratos.comprada,
		"bandeja_de_gondola_do_atacado": BandejaDeGondolaDoAtacado.comprada,
		"fichario_do_boletim": FicharioDoBoletim.comprada,
		"estante_da_adega": EstanteDaAdega.comprada,
		"lampada_da_placa": LampadaDaPlaca.comprada,
		"filtro_do_oleo": FiltroDoOleo.comprada,
		"lanterna_do_seguro": LanternaDoSeguro.comprada,
		"trevo_da_sorte": TrevoDaSorte.comprada,
		"almofada_da_sala": AlmofadaDaSala.comprada,
		"luminaria_do_evento": LuminariaDoEvento.comprada,
		"gaveta_da_rifa": GavetaDaRifa.comprada,
		"cachimbo_do_chefao": CachimboDoChefao.comprada,
		"caixa_som_da_banca": CaixaSomDaBanca.comprada,
		"espantalho_do_quintal": EspantalhoDoQuintal.comprada,
		"balde_do_zelador": BaldeDoZelador.comprada,
		"banco_da_esquina": BancoDaEsquina.comprada,
		"fosforo_da_esquina": FosforoDaEsquina.comprada,
		"fita_da_virada": FitaDaVirada.comprada,
		"coador_da_sede": CoadorDaSede.comprada,
		"caneta_do_boletim": CanetaDoBoletim.comprada,
		"taca_da_adega": TacaDaAdega.comprada,
		"pregos_da_placa": PregosDaPlaca.comprada,
		"vareta_do_oleo": VaretaDoOleo.comprada,
		"funil_do_oleo": FunilDoOleo.comprada,
		"peneira_do_oleo": PeneiraDoOleo.comprada,
		"coador_do_oleo": CoadorDoOleo.comprada,
		"balde_do_oleo": BaldeDoOleo.comprada,
		"borra_do_oleo": BorraDoOleo.comprada,
		"bico_do_oleo": BicoDoOleo.comprada,
		"pano_do_oleo": PanoDoOleo.comprada,
		"tampa_do_oleo": TampaDoOleo.comprada,
		"sifao_do_oleo": SifaoDoOleo.comprada,
		"guarda_chuva_do_seguro": GuardaChuvaDoSeguro.comprada,
		"vistoria_do_seguro": VistoriaDoSeguro.comprada,
		"guincho_do_seguro": GuinchoDoSeguro.comprada,
		"apolice_do_seguro": ApoliceDoSeguro.comprada,
		"frigideira_do_seguro": FrigideiraDoSeguro.comprada,
		"boleto_do_seguro": BoletoDoSeguro.comprada,
		"chinelo_do_seguro": ChineloDoSeguro.comprada,
		"triangulo_do_seguro": TrianguloDoSeguro.comprada,
		"step_do_seguro": StepDoSeguro.comprada,
		"cinto_do_seguro": CintoDoSeguro.comprada,
		"ferradura_da_sorte": FerraduraDaSorte.comprada,
		"moeda_da_sorte": MoedaDaSorte.comprada,
		"dado_da_sorte": DadoDaSorte.comprada,
		"amuleto_da_sorte": AmuletoDoSorte.comprada,
		"chaveiro_da_sorte": ChaveiroDaSorte.comprada,
		"patu_da_sorte": PatuDaSorte.comprada,
		"ficha_da_sorte": FichaDaSorte.comprada,
		"coelho_da_sorte": CoelhoDaSorte.comprada,
		"fumaca_da_sorte": FumacaDaSorte.comprada,
		"carta_da_sorte": CartaDaSorte.comprada,
		"cortina_da_sala": CortinaDaSala.comprada,
		"lustre_do_vip": LustreDoVip.comprada,
		"toalha_do_vip": ToalhaDoVip.comprada,
		"cordao_do_vip": CordaoDoVip.comprada,
		"sanduiche_do_vip": SanduicheDoVip.comprada,
		"refri_do_vip": RefriDoVip.comprada,
		"gelo_do_vip": GeloDoVip.comprada,
		"canudo_do_vip": CanudoDoVip.comprada,
		"prato_do_vip": PratoDoVip.comprada,
		"sobremesa_do_vip": SobremesaDoVip.comprada,
		"balao_do_evento": BalaoDoEvento.comprada,
		"confete_do_evento": ConfeteDoEvento.comprada,
		"serpentina_do_evento": SerpentinaDoEvento.comprada,
		"confete_da_festa": ConfeteDaFesta.comprada,
		"serpentado_de_eventos": SerpentadoEventos.comprada,
		"fogos_de_eventos": FogosEventos.comprada,
		"som_de_eventos": SomDoEventos.comprada,
		"palco_de_eventos": PalcoDoEventos.comprada,
		"bandeirinha_de_eventos": BandeirinhaDoEventos.comprada,
		"farol_de_eventos": FarolDoEventos.comprada,
		"selo_da_rifa": SeloDaRifa.comprada,
		"bola_de_cristal_da_rifa": BolaDeCristalDaRifa.comprada,
		"tambor_da_rifa": TamborDaRifa.comprada,
		"bilhete_do_premio": BilheteDoPremio.comprada,
		"prensa_da_rifa": PrensaDaRifa.comprada,
		"cartela_da_rifa": CartelaDaRifa.comprada,
		"bola_da_rifa": BolaDaRifa.comprada,
		"globo_da_rifa": GloboDaRifa.comprada,
		"banquinho_da_rifa": BanquinhoDaRifa.comprada,
		"titulo_da_rifa": TituloDaRifa.comprada,
		"bengala_do_chefao": BengalaDoChefao.comprada,
		"cronometro_do_ponto": CronometroDoPonto.comprada,
		"enxada_do_quintal": EnxadaDoQuintal.comprada,
		"gamela_da_sede": GamelaDaSede.comprada,
		"tinteiro_do_boletim": TinteiroDoBoletim.comprada,
		"saca_rolhas_da_adega": SacaRolhasDaAdega.comprada,
		"parafuso_da_placa": ParafusoDaPlaca.comprada,
		"alicate_do_oleo": AlicateDoOleo.comprada,
		"extintor_do_seguro": ExtintorDoSeguro.comprada,
		"estrela_da_sorte": EstrelaDaSorte.comprada,
		"poltrona_do_vip": PoltronaDoVip.comprada,
		"tenda_do_eventos": TendaDoEventos.comprada,
		"cofrinho_da_rifa": CofrinhoDaRifa.comprada,
		"medalha_do_chefao": MedalhaDoChefao.comprada,
		"guarda_sol_do_ponto": GuardaSolDoPonto.comprada,
		"covo_do_quintal": CovoDoQuintal.comprada,
		"moringa_da_sede": MoringaDaSede.comprada,
		"lousa_do_boletim": LousaDoBoletim.comprada,
		"alambique_da_adega": AlambiqueDaAdega.comprada,
		"trena_da_placa": TrenaDaPlaca.comprada,
		"junta_do_oleo": JuntaDoOleo.comprada,
		"macaco_do_seguro": MacacoDoSeguro.comprada,
		"cravo_da_sorte": CravoDaSorte.comprada,
		"cristaleira_do_vip": CristaleiraDoVip.comprada,
		"eco_do_eventos": EcoDoEventos.comprada,
		"raspadinha_da_rifa": RaspadinhaDaRifa.comprada,
		"gravata_do_chefao": GravataDoChefao.comprada,
		"leque_do_ponto": LequeDoPonto.comprada,
		"borrifador_do_quintal": BorrifadorDoQuintal.comprada,
		"garrafao_da_sede": GarrafaoDaSede.comprada,
		"pauta_do_boletim": PautaDoBoletim.comprada,
		"destilado_da_adega": DestiladoDaAdega.comprada,
		"esquadro_da_placa": EsquadroDaPlaca.comprada,
		"dosador_do_oleo": DosadorDoOleo.comprada,
		"capacete_do_seguro": CapaceteDoSeguro.comprada,
		"figa_da_sorte": FigaDaSorte.comprada,
		"alcapa_do_vip": AlcapaDoVip.comprada,
		"holofote_do_eventos": HolofoteDoEventos.comprada,
		"pandeiro_da_rifa": PandeiroDaRifa.comprada,
		"tramela_do_chefao": TramelaDoChefao.comprada,
		"banqueta_do_ponto": BanquetaDoPonto.comprada,
		"galinheiro_do_quintal": GalinheiroDoQuintal.comprada,
		"quartinha_da_sede": QuartinhaDaSede.comprada,
		"clampo_do_boletim": ClampoDoBoletim.comprada,
		"pipa_da_adega": PipaDaAdega.comprada,
		"broca_da_placa": BrocaDaPlaca.comprada,
		"carter_do_oleo": CarterDoOleo.comprada,
		"airbag_do_seguro": AirbagDoSeguro.comprada,
		"medalhinha_da_sorte": MedalhinhaDaSorte.comprada,
		"xicara_do_vip": XicaraDoVip.comprada,
		"salgadinho_do_vip": SalgadinhoDoVip.comprada,
		"mastro_do_eventos": MastroDoEventos.comprada,
		"roleta_da_rifa": RoletaDaRifa.comprada,
		"bigode_do_chefao": BigodeDoChefao.comprada,
		"palhinha_do_ponto": PalhinhaDoPonto.comprada,
		"pe_de_cabra_do_quintal": PeDeCabraDoQuintal.comprada,
		"suqueira_da_sede": SuqueiraDaSede.comprada,
		"borrao_do_boletim": BorraoDoBoletim.comprada,
		"cocho_da_adega": CochoDaAdega.comprada,
		"rebite_da_placa": RebiteDaPlaca.comprada,
		"espatula_do_oleo": EspatulaDoOleo.comprada,
		"chave_de_roda_do_seguro": ChaveDeRodaDoSeguro.comprada,
		"espiga_da_sorte": EspigaDaSorte.comprada,
		"coquetel_do_vip": CoquetelDoVip.comprada,
		"palanque_do_eventos": PalanqueDoEventos.comprada,
		"cesta_da_rifa": CestaDaRifa.comprada,
		"abotoadura_do_chefao": AbotoaduraDoChefao.comprada,
		"vassourinha_do_ponto": VassourinhaDoPonto.comprada,
		"sarrafo_do_quintal": SarrafoDoQuintal.comprada,
		"cervejeira_da_sede": CervejeiraDaSede.comprada,
		"carimbo_do_boletim": CarimboDoBoletim.comprada,
		"conhaque_da_adega": ConhaqueDaAdega.comprada,
		"lixa_da_placa": LixaDaPlaca.comprada,
		"esmeril_da_placa": EsmerilDaPlaca.comprada,
		"sulco_da_placa": SulcoDaPlaca.comprada,
		"lampana_da_placa": LampanaDaPlaca.comprada,
		"fantasia_da_placa": FantasiaDaPlaca.comprada,
		"gaxeta_do_oleo": GaxetaDoOleo.comprada,
		"graxa_do_oleo": GraxaDoOleo.comprada,
		"bisnaga_do_oleo": BisnagaDoOleo.comprada,
		"botija_do_oleo": BotijaDoOleo.comprada,
		"jericoca_do_seguro": JericocaDoSeguro.comprada,
		"costeleta_da_sorte": CosteletaDaSorte.comprada,
		"guarana_do_vip": GuaranaDoVip.comprada,
		"cavaco_do_eventos": CavacoDoEventos.comprada,
		"rolinho_da_rifa": RolinhoDaRifa.comprada,
		"acendedor_do_chefao": AcendedorDoChefao.comprada,
		"cadeirinha_do_ponto": CadeirinhaDoPonto.comprada,
		"jalapao_do_quintal": JalapaoDoQuintal.comprada,
		"geladinho_da_sede": GeladinhoDaSede.comprada,
		"edital_do_boletim": EditalDoBoletim.comprada,
		"torneirinha_da_adega": TorneirinhaDaAdega.comprada,
		"estencil_da_placa": EstencilDaPlaca.comprada,
		"meguinha_do_oleo": MeguinhaDoOleo.comprada,
		"sabonete_do_seguro": SaboneteDoSeguro.comprada,
		"guardinha_da_entrada": GuardinhaDaEntrada.comprada,
		"trevozinho_da_sorte": TrevozinhoDaSorte.comprada,
		"dominho_da_fifa": DominhoDaFifa.comprada,
		"abanico_do_vip": AbanicoDoVip.comprada,
		"litrinha_do_cadeirao": LitrinhaDoCadeirao.comprada,
		"pescaria_do_eventos": PescariaDoEventos.comprada,
		"siriguela_do_toldo": SiriguelaDoToldo.comprada,
		"tombola_da_rifa": TombolaDaRifa.comprada,
		"pitanga_da_rifa": PitangaDaRifa.comprada,
		"traguinho_do_chefao": TraguinhoDoChefao.comprada,
		"tamarindo_do_chefao": TamarindoDoChefao.comprada,
		"pastelzinho_do_ponto": PastelzinhoDoPonto.comprada,
		"goiabinha_do_ponto": GoiabinhaDoPonto.comprada,
		"bananeira_do_quintal": BananeiraDoQuintal.comprada,
		"jaca_do_quintal": JacaDoQuintal.comprada,
		"cajuzinho_da_sede": CajuzinhoDaSede.comprada,
		"mangaba_da_sede": MangabaDaSede.comprada,
		"diario_do_boletim": DiarioDoBoletim.comprada,
		"coruja_do_boletim": CorujaDoBoletim.comprada,
		"gotinha_da_adega": GotinhaDaAdega.comprada,
		"corote_da_adega": CoroteDaAdega.comprada,
		"letrinha_da_placa": LetrinhaDaPlaca.comprada,
		"giz_da_placa": GizDaPlaca.comprada,
		"golesinho_do_oleo": GolesinhoDoOleo.comprada,
		"sambura_do_seguro": SamburaDoSeguro.comprada,
		"deboas_da_sorte": DeboasDaSorte.comprada,
		"cotonete_do_vip": CotoneteDoVip.comprada,
		"coqueiro_do_eventos": CoqueiroDoEventos.comprada,
		"manga_rosa_da_rifa": MangaRosaDaRifa.comprada,
		"charutinho_do_chefao": CharutinhoDoChefao.comprada,
		"pracinha_do_ponto": PracinhaDoPonto.comprada,
		"limoeiro_do_quintal": LimoeiroDoQuintal.comprada,
		"goiaba_da_sede": GoiabaDaSede.comprada,
		"colinha_do_boletim": ColinhaDoBoletim.comprada,
		"gargalo_da_adega": GargaloDaAdega.comprada,
		"gelinho_da_placa": GelinhoDaPlaca.comprada,
		"mentirinha_do_oleo": MentirinhaDoOleo.comprada,
		"pitangueira_do_seguro": PitangueiraDoSeguro.comprada,
		"carambola_da_sorte": CarambolaDaSorte.comprada,
		"melancia_do_vip": MelanciaDoVip.comprada,
		"pitaia_do_eventos": PitaiaDoEventos.comprada,
		"sertanejo_da_rifa": SertanejoDaRifa.comprada,
		"farofa_do_chefao": FarofaDoChefao.comprada,
		"cajaa_do_ponto": CajaaDoPonto.comprada,
		"cajuinha_do_quintal": CajuinhaDoQuintal.comprada,
		"ursinho_da_sede": UrsinhoDaSede.comprada,
		"tangerina_do_boletim": TangerinaDoBoletim.comprada,
		"amendoim_da_adega": AmendoimDaAdega.comprada,
		"xerife_da_placa": XerifeDaPlaca.comprada,
		"bujao_do_oleo": BujaoDoOleo.comprada,
		"ferrolho_do_seguro": FerrolhoDoSeguro.comprada,
		"candeia_da_sorte": CandeiaDaSorte.comprada,
		"luneta_do_vip": LunetaDoVip.comprada,
		"fogueira_do_eventos": FogueiraDoEventos.comprada,
		"galheta_da_rifa": GalhetaDaRifa.comprada,
		"mocao_do_chefao": MocaoDoChefao.comprada,
		"espinha_do_ponto": EspinhaDoPonto.comprada,
		"sururu_do_quintal": SururuDoQuintal.comprada,
		"monoculo_da_sede": MonoculoDaSede.comprada,
		"pifano_do_boletim": PifanoDoBoletim.comprada,
		"pescoca_da_adega": PescocaDaAdega.comprada,
		"graveto_da_placa": GravetoDaPlaca.comprada,
		"roseta_do_oleo": RosetaDoOleo.comprada,
		"tamboril_do_seguro": TamborilDoSeguro.comprada,
		"breu_da_sorte": BreuDaSorte.comprada,
		"torradeira_do_vip": TorradeiraDoVip.comprada,
		"rolamento_do_eventos": RolamentoDoEventos.comprada,
		"sereno_da_rifa": SerenoDaRifa.comprada,
		"lenha_do_chefao": LenhaDoChefao.comprada,
		"camboa_do_ponto": CamboaDoPonto.comprada,
		"jangada_do_quintal": JangadaDoQuintal.comprada,
		"biruta_da_sede": BirutaDaSede.comprada,
		"galeao_do_boletim": GaleaoDoBoletim.comprada,
		"boia_da_adega": BoiaDaAdega.comprada,
		"ponte_da_placa": PonteDaPlaca.comprada,
		"canoa_do_oleo": CanoaDoOleo.comprada,
		"candeeiro_do_seguro": CandeeiroDoSeguro.comprada,
		"guaiaca_da_sorte": GuaiacaDaSorte.comprada,
		"gergelim_do_vip": GergelimDoVip.comprada,
		"moenda_do_eventos": MoendaDoEventos.comprada,
		"jarrinha_da_rifa": JarrinhaDaRifa.comprada,
		"xereta_do_chefao": XeretaDoChefao.comprada,
		"colmeia_do_ponto": ColmeiaDoPonto.comprada,
		"pe_de_manga_do_quintal": PeDeMangaDoQuintal.comprada,
		"floreira_da_sede": FloreiraDaSede.comprada,
		"brigadeiro_do_boletim": BrigadeiroDoBoletim.comprada,
		"copo_raso_da_adega": CopoRasoDaAdega.comprada,
		"baliza_da_placa": BalizaDaPlaca.comprada,
		"sirete_do_oleo": SireteDoOleo.comprada,
		"trigal_do_seguro": TrigalDoSeguro.comprada,
		"fivela_da_sorte": FivelaDaSorte.comprada,
		"lapeleira_do_vip": LapeleiraDoVip.comprada,
		"palhico_do_eventos": PalhicoDoEventos.comprada,
		"cumba_da_rifa": CumbaDaRifa.comprada,
		"caserna_do_chefao": CasernaDoChefao.comprada,
		"zangao_do_ponto": ZangaoDoPonto.comprada,
		"macieira_do_quintal": MacieiraDoQuintal.comprada,
		"gaveteiro_da_sede": GaveteiroDaSede.comprada,
		"biblioteca_do_boletim": BibliotecaDoBoletim.comprada,
		"despensa_da_adega": DespensaDaAdega.comprada,
		"flecha_da_placa": FlechaDaPlaca.comprada,
		"pipeta_do_oleo": PipetaDoOleo.comprada,
		"janeleira_do_seguro": JaneleiraDoSeguro.comprada,
		"penca_da_sorte": PencaDaSorte.comprada,
		"andor_do_vip": AndorDoVip.comprada,
		"chilli_do_eventos": ChilliDoEventos.comprada,
		"algibeira_da_rifa": AlgibeiraDaRifa.comprada,
		"engenho_do_chefao": EngenhoDoChefao.comprada,
		"tarrafa_do_ponto": TarrafaDoPonto.comprada,
		"viveiro_do_quintal": ViveiroDoQuintal.comprada,
		"camareira_da_sede": CamareiraDaSede.comprada,
		"aplique_do_boletim": ApliqueDoBoletim.comprada,
		"damajuana_da_adega": DamajuanaDaAdega.comprada,
		"tonelica_da_placa": TonelicaDaPlaca.comprada,
		"cantimplora_do_oleo": CantimploraDoOleo.comprada,
		"rezadeira_do_seguro": RezadeiraDoSeguro.comprada,
		"benzedeira_da_sorte": BenzedeiraDaSorte.comprada,
		"coxia_do_vip": CoxiaDoVip.comprada,
		"sanfona_do_eventos": SanfonaDoEventos.comprada,
		"carretel_da_rifa": CarretelDaRifa.comprada,
		"cacique_do_chefao": CaciqueDoChefao.comprada,
		"argola_do_ponto": ArgolaDoPonto.comprada,
		"valente_do_quintal": ValenteDoQuintal.comprada,
		"bilha_da_sede": BilhaDaSede.comprada,
		"rolima_do_boletim": RolimaDoBoletim.comprada,
		"pistola_da_adega": PistolaDaAdega.comprada,
		"boleadeiras_da_placa": BoleadeirasDaPlaca.comprada,
		"chiqueiro_do_oleo": ChiqueiroDoOleo.comprada,
		"doutor_do_seguro": DoutorDoSeguro.comprada,
		"berrante_da_sorte": BerranteDaSorte.comprada,
		"doceira_do_vip": DoceiraDoVip.comprada,
		"coxo_do_eventos": CoxoDoEventos.comprada,
		"foice_da_rifa": FoiceDaRifa.comprada,
		"arroio_do_chefao": ArroioDoChefao.comprada,
		"bombacha_do_ponto": BombachaDoPonto.comprada,
		"rezende_do_quintal": RezendeDoQuintal.comprada,
		"charrua_da_sede": CharruaDaSede.comprada,
		"vargueiro_do_boletim": VargueiroDoBoletim.comprada,
		"minuano_da_adega": MinuanoDaAdega.comprada,
		"cuias_da_placa": CuiasDaPlaca.comprada,
		"tarro_do_oleo": TarroDoOleo.comprada,
		"poncho_do_seguro": PonchoDoSeguro.comprada,
		"poleiro_da_sorte": PoleiroDaSorte.comprada,
		"palenque_do_vip": PalenqueDoVip.comprada,
		"tropa_do_eventos": TropaDoEventos.comprada,
		"talabarte_da_rifa": TalabarteDaRifa.comprada,
		"rebenque_do_chefao": RebenqueDoChefao.comprada,
		"cangalha_do_ponto": CangalhaDoPonto.comprada,
		"manilha_do_quintal": ManilhaDoQuintal.comprada,
		"botina_da_sede": BotinaDaSede.comprada,
		"abano_do_boletim": AbanoDoBoletim.comprada,
		"bachicha_da_adega": BachichaDaAdega.comprada,
		"borrego_da_placa": BorregoDaPlaca.comprada,
		"borralheira_do_oleo": BorralheiraDoOleo.comprada,
		"bule_do_seguro": BuleDoSeguro.comprada,
		"cuspideira_da_sorte": CuspideiraDaSorte.comprada,
		"guampa_do_vip": GuampaDoVip.comprada,
		"trincheta_do_eventos": TrinchetaDoEventos.comprada,
		"cutelo_da_rifa": CuteloDaRifa.comprada,
		"peia_do_chefao": PeiaDoChefao.comprada,
		"curro_do_ponto": CurroDoPonto.comprada,
		"curinga_do_quintal": CuringaDoQuintal.comprada,
		"batente_da_sede": BatenteDaSede.comprada,
		"surrao_do_boletim": SurraoDoBoletim.comprada,
		"alqueire_da_adega": AlqueireDaAdega.comprada,
		"esporao_da_placa": EsporaoDaPlaca.comprada,
		"frasco_do_oleo": FrascoDoOleo.comprada,
		"botas_do_seguro": BotasDoSeguro.comprada,
		"truco_da_sorte": TrucoDaSorte.comprada,
		"sombrero_do_vip": SombreroDoVip.comprada,
		"carreta_do_eventos": CarretaDoEventos.comprada,
		"boleadora_da_rifa": BoleadoraDaRifa.comprada,
		"cassino_do_chefao": CassinoDoChefao.comprada,
		"sorongo_do_ponto": SorongoDoPonto.comprada,
		"taquara_do_quintal": TaquaraDoQuintal.comprada,
		"chiripa_da_sede": ChiripaDaSede.comprada,
		"mosca_do_boletim": MoscaDoBoletim.comprada,
		"pinguela_da_adega": PinguelaDaAdega.comprada,
		"banderilha_da_placa": BanderilhaDaPlaca.comprada,
		"cadimba_do_oleo": CadimbaDoOleo.comprada,
		"fralda_do_seguro": FraldaDoSeguro.comprada,
		"jaez_da_sorte": JaezDaSorte.comprada,
		"lacaca_do_vip": LacacaDoVip.comprada,
		"retreta_do_eventos": RetretaDoEventos.comprada,
		"urna_da_rifa": UrnaDaRifa.comprada,
		"cavalo_de_pau_do_chefao": CavaloDePauDoChefao.comprada,
		"mata_burro_do_ponto": MataBurroDoPonto.comprada,
		"mamoeiro_do_quintal": MamoeiroDoQuintal.comprada,
		"caneco_da_sede": CanecoDaSede.comprada,
		"lacre_do_boletim": LacreDoBoletim.comprada,
		"cachaca_da_adega": CachacaDaAdega.comprada,
		"prancha_da_placa": PranchaDaPlaca.comprada,
		"bagaceira_do_oleo": BagaceiraDoOleo.comprada,
		"reboco_do_seguro": RebocoDoSeguro.comprada,
		"chinela_da_sorte": ChinelaDaSorte.comprada,
		"faisca_do_vip": FaiscaDoVip.comprada,
		"bastiao_do_eventos": BastiaoDoEventos.comprada,
		"reco_reco_da_rifa": RecoRecoDaRifa.comprada,
		"tocaia_do_chefao": TocaiaDoChefao.comprada,
		"marfim_do_ponto": MarfimDoPonto.comprada,
		"pessegueiro_do_quintal": PessegueiroDoQuintal.comprada,
		"alpendre_da_sede": AlpendreDaSede.comprada,
		"capa_de_couro_do_boletim": CapaDeCouroDoBoletim.comprada,
		"tamanco_da_adega": TamancoDaAdega.comprada,
		"cerne_da_placa": CerneDaPlaca.comprada,
		"bica_do_oleo": BicaDoOleo.comprada,
		"correnteza_do_seguro": CorrentezaDoSeguro.comprada,
		"moeda_dourada_da_sorte": MoedaDouradaDaSorte.comprada,
		"lua_de_prata_do_vip": LuaDePrataDoVip.comprada,
		"facho_do_eventos": FachoDoEventos.comprada,
		"pedra_firme_da_rifa": PedraFirmeDaRifa.comprada,
		"chumbo_frio_do_chefao": ChumboFrioDoChefao.comprada,
		"bule_de_ferro_do_ponto": BuleDeFerroDoPonto.comprada,
		"laranjeira_do_quintal": LaranjeiraDoQuintal.comprada,
		"vitrola_da_sede": VitrolaDaSede.comprada,
		"bico_de_pena_do_boletim": BicoDePenaDoBoletim.comprada,
		"copo_baixo_da_adega": CopoBaixoDaAdega.comprada,
		"lousao_da_placa": LousaoDaPlaca.comprada,
		"mancal_do_oleo": MancalDoOleo.comprada,
		"avalista_do_seguro": AvalistaDoSeguro.comprada,
		"pata_de_coelho_da_sorte": PataDeCoelhoDaSorte.comprada,
		"cadeira_de_pausa_do_vip": CadeiraDePausaDoVip.comprada,
		"palheta_do_eventos": PalhetaDoEventos.comprada,
		"minhoca_da_rifa": MinhocaDaRifa.comprada,
		"chicote_do_chefao": ChicoteDoChefao.comprada,
		"cafezeiro_do_ponto": CafezeiroDoPonto.comprada,
		"jabuticabeira_do_quintal": JabuticabeiraDoQuintal.comprada,
		"mesa_de_jantar_da_sede": MesaDeJantarDaSede.comprada,
		"estilete_do_boletim": EstileteDoBoletim.comprada,
		"pregao_da_placa": PregaoDaPlaca.comprada,
		"virola_do_oleo": VirolaDoOleo.comprada,
		"fiador_do_seguro": FiadorDoSeguro.comprada,
		"domingo_da_sorte": DomingoDaSorte.comprada,
		"copo_de_prata_do_vip": CopoDePrataDoVip.comprada,
		"lampeao_do_eventos": LampeaoDoEventos.comprada,
		"gaiola_da_rifa": GaiolaDaRifa.comprada,
		"cacete_do_chefao": CaceteDoChefao.comprada,
		"broa_do_ponto": BroaDoPonto.comprada,
		"goiabeira_do_quintal": GoiabeiraDoQuintal.comprada,
		"toalha_bordada_da_sede": ToalhaBordadaDaSede.comprada,
		"rubrica_do_boletim": RubricaDoBoletim.comprada,
		"letra_de_forma_da_placa": LetraDeFormaDaPlaca.comprada,
		"almotolia_do_oleo": AlmotoliaDoOleo.comprada,
		"garantia_real_do_seguro": GarantiaRealDoSeguro.comprada,
		"sezinho_da_sorte": SezinhoDaSorte.comprada,
		"fumaceiro_do_vip": FumaceiroDoVip.comprada,
		"come_come_do_eventos": ComeComeDoEventos.comprada,
		"cantiga_da_rifa": CantigaDaRifa.comprada,
		"pomba_do_chefao": PombaDoChefao.comprada,
		"fartura_do_ponto": FarturaDoPonto.comprada,
		"jambo_do_quintal": JamboDoQuintal.comprada,
		"salinha_da_sede": SalinhaDaSede.comprada,
		"smalto_do_boletim": SmaltoDoBoletim.comprada,
		"rolhador_da_adega": RolhadorDaAdega.comprada,
		"esmalte_da_placa": EsmalteDaPlaca.comprada,
		"pistao_do_oleo": PistaoDoOleo.comprada,
		"testemunha_do_seguro": TestemunhaDoSeguro.comprada,
		"cartomante_da_sorte": CartomanteDaSorte.comprada,
		"paliteiro_do_vip": PaliteiroDoVip.comprada,
		"bexiga_do_eventos": BexigaDoEventos.comprada,
		"tabuleta_da_rifa": TabuletaDaRifa.comprada,
		"guarda_costas_do_chefao": GuardaCostasDoChefao.comprada,
		"ralador_do_ponto": RaladorDoPonto.comprada,
		"cajueiro_do_quintal": CajueiroDoQuintal.comprada,
		"campanhia_da_sede": CampanhiaDaSede.comprada,
		"enceradeira_da_sede": EnceradeiraDaSede.comprada,
		"goiabinheira_da_sede": GoiabinheiraDaSede.comprada,
		"varandao_da_sede": VarandaoDaSede.comprada,
		"escumadeira_da_sede": EscumadeiraDaSede.comprada,
		"amortecedor_da_sede": AmortecedorDaSede.comprada,
		"martelinho_da_sede": MartelinhoDaSede.comprada,
		"bicadeira_da_sede": BicadeiraDaSede.comprada,
		"cumbuquinha_da_sede": CumbuquinhaDaSede.comprada,
		"estampa_do_boletim": EstampaDoBoletim.comprada,
		"clampinho_do_boletim": ClampinhoDoBoletim.comprada,
		"coluna_de_lata_do_boletim": ColunaDeLataDoBoletim.comprada,
		"tachao_do_boletim": TachaoDoBoletim.comprada,
		"cabide_do_boletim": CabideDoBoletim.comprada,
		"pedra_de_amolar_do_boletim": PedraDeAmolarDoBoletim.comprada,
		"gamelao_do_boletim": GamelaoDoBoletim.comprada,
		"pebete_do_boletim": PebeteDoBoletim.comprada,
		"alcaravia_da_adega": AlcaraviaDaAdega.comprada,
		"funilinho_da_adega": FunilinhoDaAdega.comprada,
		"pinguela_dupla_da_adega": PinguelaDuplaDaAdega.comprada,
		"cunhinha_da_adega": CunhinhaDaAdega.comprada,
		"palha_de_milho_da_adega": PalhaDeMilhoDaAdega.comprada,
		"tricota_da_adega": TricotaDaAdega.comprada,
		"rosquinha_da_adega": RosquinhaDaAdega.comprada,
		"tulha_da_adega": TulhaDaAdega.comprada,
		"marquise_da_placa": MarquiseDaPlaca.comprada,
		"beiral_da_placa": BeiralDaPlaca.comprada,
		"cumeeira_da_placa": CumeeiraDaPlaca.comprada,
		"sarrafao_da_placa": SarrafaoDaPlaca.comprada,
		"maracazinho_da_placa": MaracazinhoDaPlaca.comprada,
		"jiquinho_da_placa": JiquinhoDaPlaca.comprada,
		"varginha_da_placa": VarginhaDaPlaca.comprada,
		"aguadeiro_da_placa": AguadeiroDaPlaca.comprada,
		"balaizinha_da_placa": BalaizinhaDaPlaca.comprada,
		"lampiao_da_placa": LampiaoDaPlaca.comprada,
		"escadinha_da_placa": EscadinhaDaPlaca.comprada,
		"manometro_do_oleo": ManometroDoOleo.comprada,
		"gotejador_do_oleo": GotejadorDoOleo.comprada,
		"medidor_do_oleo": MedidorDoOleo.comprada,
		"borbulhador_do_oleo": BorbulhadorDoOleo.comprada,
		"viscosimetro_do_oleo": ViscosimetroDoOleo.comprada,
		"colher_de_pau_do_oleo": ColherDePauDoOleo.comprada,
		"borboletinha_do_oleo": BorboletinhaDoOleo.comprada,
		"seringa_do_oleo": SeringaDoOleo.comprada,
		"copo_de_rede_do_oleo": CopoDeRedeDoOleo.comprada,
		"vidro_de_relogio_do_oleo": VidroDeRelogioDoOleo.comprada,
		"guardiao_do_seguro": GuardiaoDoSeguro.comprada,
		"perito_do_seguro": PeritoDoSeguro.comprada,
		"atendente_do_seguro": AtendenteDoSeguro.comprada,
		"bilhetinho_de_prata_do_seguro": BilhetinhoDePrataDoSeguro.comprada,
		"pescoco_de_cisne_do_seguro": PescocoDeCisneDoSeguro.comprada,
		"lamparina_do_seguro": LamparinaDoSeguro.comprada,
		"seladora_do_seguro": SeladoraDoSeguro.comprada,
		"azarado_do_seguro": AzaradoDoSeguro.comprada,
		"tarja_do_seguro": TarjaDoSeguro.comprada,
		"selinho_do_seguro": SelinhoDoSeguro.comprada,
		"cometa_da_sorte": CometaDaSorte.comprada,
		"sete_de_ouros_da_sorte": SeteDeOurosDaSorte.comprada,
		"dama_de_ouros_da_sorte": DamaDeOurosDaSorte.comprada,
		"cuia_de_sorte": CuiaDeSorte.comprada,
		"batedor_da_sorte": BatedorDaSorte.comprada,
		"palminha_da_sorte": PalminhaDaSorte.comprada,
		"dezeninha_da_sorte": DezeninhaDaSorte.comprada,
		"milhar_dourada_da_sorte": MilharDouradaDaSorte.comprada,
		"lanterna_de_mao_da_sorte": LanternaDeMaoDaSorte.comprada,
		"palito_de_frente_da_sorte": PalitoDeFrenteDaSorte.comprada,
		"charuteira_do_vip": CharuteiraDoVip.comprada,
		"porta_cigarros_do_vip": PortaCigarrosDoVip.comprada,
		"cinzeiro_de_prata_do_vip": CinzeiroDePrataDoVip.comprada,
		"ferro_de_sala_do_vip": FerroDeSalaDoVip.comprada,
		"ictericia_do_vip": IctericiaDoVip.comprada,
		"lencinho_do_vip": LencinhoDoVip.comprada,
		"lustrinha_do_vip": LustrinhaDoVip.comprada,
		"tapecinha_do_vip": TapecinhaDoVip.comprada,
		"cipo_de_arrastao_do_vip": CipoDeArrastaoDoVip.comprada,
		"cacetinho_do_vip": CacetinhoDoVip.comprada,
		"matraca_do_eventos": MatracaDoEventos.comprada,
		"zabumba_do_eventos": ZabumbaDoEventos.comprada,
		"pandeireta_do_eventos": PandeiretaDoEventos.comprada,
		"berimbauzinho_do_eventos": BerimbauzinhoDoEventos.comprada,
		"funa_do_eventos": FunaDoEventos.comprada,
		"florzinha_do_eventos": FlorzinhaDoEventos.comprada,
		"pratinho_do_eventos": PratinhoDoEventos.comprada,
		"bandeijinha_do_eventos": BandeijinhaDoEventos.comprada,
		"acucar_mascavo_do_eventos": AcucarMascavoDoEventos.comprada,
		"chinelinho_do_eventos": ChinelinhoDoEventos.comprada,
		"tarraxa_da_rifa": TarraxaDaRifa.comprada,
		"gaiolinha_da_rifa": GaiolinhaDaRifa.comprada,
		"peruinha_da_rifa": PeruinhaDaRifa.comprada,
		"balao_multicolorido_da_rifa": BalaoMulticoloridoDaRifa.comprada,
		"peneirinha_de_lata_da_rifa": PeneirinhaDeLataDaRifa.comprada,
		"galinho_da_rifa": GalinhoDaRifa.comprada,
		"cumbucas_da_rifa": CumbucasDaRifa.comprada,
		"funilzinha_da_rifa": FunilzinhaDaRifa.comprada,
		"chapeu_de_palha_da_rifa": ChapeuDePalhaDaRifa.comprada,
		"sarilho_da_rifa": SarilhoDaRifa.comprada,
		"tirano_do_chefao": TiranoDoChefao.comprada,
		"cetro_do_chefao": CetroDoChefao.comprada,
		"trono_de_pau_do_chefao": TronoDePauDoChefao.comprada,
		"trezinho_do_chefao": TrezinhoDoChefao.comprada,
		"palheiro_de_prata_do_chefao": PalheiroDePrataDoChefao.comprada,
		"cinzeiro_de_lata_do_chefao": CinzeiroDeLataDoChefao.comprada,
		"rapadura_do_chefao": RapaduraDoChefao.comprada,
		"caixinha_de_zinco_do_chefao": CaixinhaDeZincoDoChefao.comprada,
		"tinta_de_ovo_do_chefao": TintaDeOvoDoChefao.comprada,
		"gangorra_do_chefao": GangorraDoChefao.comprada,
		"garfo_do_ponto": GarfoDoPonto.comprada,
		"saleiro_do_ponto": SaleiroDoPonto.comprada,
		"garrofa_do_ponto": GarrofaDoPonto.comprada,
		"solar_do_ponto": SolarDoPonto.comprada,
		"isqueiro_de_ouro_do_ponto": IsqueiroDeOuroDoPonto.comprada,
		"espetinho_do_ponto": EspetinhoDoPonto.comprada,
		"sambura_do_ponto": SamburaDoPonto.comprada,
		"broinha_do_ponto": BroinhaDoPonto.comprada,
		"palha_de_palmeira_do_ponto": PalhaDePalmeiraDoPonto.comprada,
		"cinzeiro_do_ponto": CinzeiroDoPonto.comprada,
		"salete_do_ponto": SaleteDoPonto.comprada,
		"abacaxi_do_quintal": AbacaxiDoQuintal.comprada,
		"maracujazeiro_do_quintal": MaracujazeiroDoQuintal.comprada,
		"jaboticabeira_do_quintal": JaboticabeiraDoQuintal.comprada,
		"pinheira_do_quintal": PinheiraDoQuintal.comprada,
		"cajuzeiro_do_quintal": CajuzeiroDoQuintal.comprada,
		"figueira_do_quintal": FigueiraDoQuintal.comprada,
		"pimenta_rosa_do_quintal": PimentaRosaDoQuintal.comprada,
		"ourique_do_quintal": OuriqueDoQuintal.comprada,
		"palmatoria_do_quintal": PalmatoriaDoQuintal.comprada,
		"pano_de_prato_do_quintal": PanoDePratoDoQuintal.comprada,
		"esponjinha_do_oleo": EsponjinhaDoOleo.comprada,
		"funilaria_do_seguro": FunilariaDoSeguro.comprada,
		"parabrisa_do_seguro": ParabrisaDoSeguro.comprada,
		"bigodeira_do_seguro": BigodeiraDoSeguro.comprada,
		"pimentinha_da_sorte": PimentinhaDaSorte.comprada,
		"ferradurinha_da_sorte": FerradurinhaDaSorte.comprada,
		"figuinha_da_sorte": FiguinhaDaSorte.comprada,
		"torradinha_do_vip": TorradinhaDoVip.comprada,
		"sorvetinho_do_vip": SorvetinhoDoVip.comprada,
		"coquinho_do_vip": CoquinhoDoVip.comprada,
		"tocha_do_eventos": TochaDoEventos.comprada,
		"cotufa_do_eventos": CotufaDoEventos.comprada,
		"pandeirinho_do_eventos": PandeirinhoDoEventos.comprada,
		"cordinha_da_rifa": CordinhaDaRifa.comprada,
		"fichinha_da_rifa": FichinhaDaRifa.comprada,
		"patazinha_da_rifa": PatazinhaDaRifa.comprada,
		"cavanhaque_do_chefao": CavanhaqueDoChefao.comprada,
		"cartola_do_chefao": CartolaDoChefao.comprada,
		"chumaco_do_chefao": ChumacoDoChefao.comprada,
		"plantinha_do_ponto": PlantinhaDoPonto.comprada,
		"palmeira_do_ponto": PalmeiraDoPonto.comprada,
		"tapetinho_do_ponto": TapetinhoDoPonto.comprada,
		"adubinho_do_quintal": AdubinhoDoQuintal.comprada,
		"cipo_do_quintal": CipoDoQuintal.comprada,
		"gambiarra_do_quintal": GambiarraDoQuintal.comprada,
		"pipoquinha_da_sede": PipoquinhaDaSede.comprada,
		"trempe_da_sede": TrempeDaSede.comprada,
		"cangote_da_sede": CangoteDaSede.comprada,
		"duplicata_do_boletim": DuplicataDoBoletim.comprada,
		"etiquetinha_do_boletim": EtiquetinhaDoBoletim.comprada,
		"cartazzinho_do_boletim": CartazzinhoDoBoletim.comprada,
		"licor_da_adega": LicorDaAdega.comprada,
		"absinto_da_adega": AbsintoDaAdega.comprada,
		"lorgon_da_adega": LorgonDaAdega.comprada,
		"microfone_do_eventos": MicrofoneDoEventos.comprada,
		"almofadinha_da_rifa": AlmofadinhaDaRifa.comprada,
		"panama_do_chefao": PanamaDoChefao.comprada,
		"quiosque_do_ponto": QuiosqueDoPonto.comprada,
		"girassol_do_quintal": GirassolDoQuintal.comprada,
		"mateira_da_sede": MateiraDaSede.comprada,
		"agenda_do_boletim": AgendaDoBoletim.comprada,
		"garrafeira_da_adega": GarrafeiraDaAdega.comprada,
		"bucha_da_placa": BuchaDaPlaca.comprada,
		"vedacao_do_oleo": VedacaoDoOleo.comprada,
		"franquia_do_seguro": FranquiaDoSeguro.comprada,
		"fava_da_sorte": FavaDaSorte.comprada,
		"anel_do_chefao": AnelDoChefao.comprada,
		"charuto_do_chefao": CharutoDoChefao.comprada,
		"caveira_do_chefao": CaveiraDoChefao.comprada,
		"chapeu_do_chefao": ChapeuDoChefao.comprada,
		"fita_do_chefao": FitaDoChefao.comprada,
		"cadeira_do_chefao": CadeiraDoChefao.comprada,
		"cinzeiro_do_chefao": CinzeiroDoChefao.comprada,
		"relogio_do_chefao": RelogioDoChefao.comprada,
		"fraque_do_chefao": FraqueDoChefao.comprada,
		"bandeirola_do_ponto": BandeirolaDoPonto.comprada,
		"luminoso_do_ponto": LuminosoDoPonto.comprada,
		"ampola_do_ponto": AmpolaDoPonto.comprada,
		"letreiro_do_ponto": LetreiroDoPonto.comprada,
		"neon_do_ponto": NeonDoPonto.comprada,
		"toldo_listrado_do_ponto": ToldoListradoDoPonto.comprada,
		"banca_do_ponto": BancaDoPonto.comprada,
		"corda_do_ponto": CordaDoPonto.comprada,
		"gaveta_do_ponto": GavetaDoPonto.comprada,
		"cerca_do_quintal": CercaDoQuintal.comprada,
		"tanque_do_quintal": TanqueDoQuintal.comprada,
		"estufa_do_quintal": EstufaDoQuintal.comprada,
		"bancada_do_quintal": BancadaDoQuintal.comprada,
		"varal_do_quintal": VaralDoQuintal.comprada,
		"mangueira_do_quintal": MangueiraDoQuintal.comprada,
		"poco_de_pedra_do_quintal": PocoDePedraDoQuintal.comprada,
		"ferro_de_barrar_do_ponto": FerroDeBarrarDoPonto.comprada,
		"cofre_de_tampinha_do_bar": CofreDeTampinhaDoBar.comprada,
		"relogio_de_sol_da_esquina": RelogioDeSolDaEsquina.comprada,
		"almofada_de_costura_da_adega": AlmofadaDeCosturaDaAdega.comprada,
		"espantalho_da_horta_do_quintal": EspantalhoDaHortaDoQuintal.comprada,
		"escorredor_de_louca_do_ponto": EscorredorDeLoucaDoPonto.comprada,
		"cinzeiro_de_coco_do_bar": CinzeiroDeCocoDoBar.comprada,
		"carrinho_de_pipa_da_esquina": CarrinhoDePipaDaEsquina.comprada,
		"pesebre_da_adega": PesebreDaAdega.comprada,
		"cerca_de_arame_do_quintal": CercaDeArameDoQuintal.comprada,
		"cuscuzeira_do_ponto": CuscuzeiraDoPonto.comprada,
		"porta_limonada_do_bar": PortaLimonadaDoBar.comprada,
		"parquinho_da_esquina": ParquinhoDaEsquina.comprada,
		"caixa_de_biscoito_da_adega": CaixaDeBiscoitoDaAdega.comprada,
		"caramanchao_do_quintal": CaramanchaoDoQuintal.comprada,
		"bule_de_chaleira_do_ponto": BuleDeChaleiraDoPonto.comprada,
		"espelho_da_rodada_do_bar": EspelhoDaRodadaDoBar.comprada,
		"fonte_da_esquina": FonteDaEsquina.comprada,
		"balanca_de_feira_da_adega": BalancaDeFeiraDaAdega.comprada,
		"calca_da_vara_do_quintal": CalcaDaVaraDoQuintal.comprada,
		"forma_de_bolo_do_ponto": FormaDeBoloDoPonto.comprada,
		"gaveta_de_naipes_do_bar": GavetaDeNaipesDoBar.comprada,
		"quadro_de_aviso_da_esquina": QuadroDeAvisoDaEsquina.comprada,
		"rolo_de_massa_da_adega": RoloDeMassaDaAdega.comprada,
		"jardineira_do_quintal": JardineiraDoQuintal.comprada,
		"caxixi_do_ponto": CaxixiDoPonto.comprada,
		"aparelho_de_vapor_do_bar": AparelhoDeVaporDoBar.comprada,
		"banco_de_onibus_da_esquina": BancoDeOnibusDaEsquina.comprada,
		"cobertura_de_vidro_da_adega": CoberturaDeVidroDaAdega.comprada,
		"fogareiro_do_quintal": FogareiroDoQuintal.comprada,
		"peneira_de_cafe_do_ponto": PeneiraDeCafeDoPonto.comprada,
		"mesinha_de_domino_do_bar": MesinhaDeDominóDoBar.comprada,
		"canteiro_de_ervas_da_esquina": CanteiroDeErvasDaEsquina.comprada,
		"prateleira_de_conservas_da_adega": PrateleiraDeConservasDaAdega.comprada,
		"banco_de_cipo_do_quintal": BancoDeCipóDoQuintal.comprada,
		"manteigueira_do_ponto": ManteigueiraDoPonto.comprada,
		"apito_da_rodada_do_bar": ApitoDaRodadaDoBar.comprada,
		"mural_de_desenho_da_esquina": MuralDeDesenhoDaEsquina.comprada,
		"queijeira_da_adega": QueijeiraDaAdega.comprada,
		"gaiola_do_sabia_do_quintal": GaiolaDoSabiaDoQuintal.comprada,
		"cadeira_de_balanco_do_ponto": CadeiraDeBalancoDoPonto.comprada,
		"sifao_de_cerveja_do_bar": SifaoDeCervejaDoBar.comprada,
		"calcada_de_mosaico_da_esquina": CalçadaDeMosaicoDaEsquina.comprada,
		"torneira_de_barril_da_adega": TorneiraDeBarrilDaAdega.comprada,
		"moinho_de_vento_solar_do_quintal": MoinhoDeVentoSolarDoQuintal.comprada,
		"bandeja_de_quitutes_do_ponto": BandejaDeQuitutesDoPonto.comprada,
		"escadinha_de_bar_do_bar": EscadinhaDeBarDoBar.comprada,
		"poste_de_aviso_da_esquina": PosteDeAvisoDaEsquina.comprada,
		"diarinha_de_contas_da_adega": DiarinhaDeContasDaAdega.comprada,
		"chuveirinho_da_horta_do_quintal": ChuveirinhoDaHortaDoQuintal.comprada,
		"corta_papel_do_ponto": CortaPapelDoPonto.comprada,
		"tampa_de_barril_do_bar": TampaDeBarrilDoBar.comprada,
		"porta_bicicleta_da_esquina": PortaBicicletaDaEsquina.comprada,
		"cortina_de_retalhos_da_adega": CortinaDeRetalhosDaAdega.comprada,
		"suporte_de_mangueira_do_quintal": SuporteDeMangueiraDoQuintal.comprada,
		"cachepo_de_croche_do_ponto": CachepoDeCrocheDoPonto.comprada,
		"quadro_de_classificacao_do_bar": QuadroDeClassificaçãoDoBar.comprada,
		"lixeira_comunitaria_da_esquina": LixeiraComunitariaDaEsquina.comprada,
		"tabua_de_queijos_da_adega": TábuaDeQueijosDaAdega.comprada,
		"canteiro_de_flores_do_quintal": CanteiroDeFloresDoQuintal.comprada,
		"borrifador_de_planta_do_ponto": BorrifadorDePlantaDoPonto.comprada,
		"gelo_de_lata_do_bar": GeloDeLataDoBar.comprada,
		"bicicletario_da_esquina": BicicletarioDaEsquina.comprada,
		"rapadura_do_balcao_da_adega": RapaduraDoBalcãoDaAdega.comprada,
		"varal_de_ervas_do_quintal": VaralDeErvasDoQuintal.comprada,
		"porta_guardanapo_de_pano_do_ponto": PortaGuardanapoDePanoDoPonto.comprada,
		"caixa_de_musica_do_bar": CaixaDeMusicaDoBar.comprada,
		"boca_de_lobo_da_esquina": BocaDeLoboDaEsquina.comprada,
		"caixinha_de_pimenta_da_adega": CaixinhaDePimentaDaAdega.comprada,
		"chaleira_de_fumaca_do_quintal": ChaleiraDeFumacaDoQuintal.comprada,
		"ferrinho_de_unha_do_ponto": FerrinhoDeUnhaDoPonto.comprada,
		"caneco_de_aluminio_do_bar": CanecoDeAluminioDoBar.comprada,
		"lombada_da_esquina": LombadaDaEsquina.comprada,
		"garrafa_de_pinga_da_adega": GarrafaDePingaDaAdega.comprada,
		"cordao_de_varal_do_quintal": CordãoDeVaralDoQuintal.comprada,
		"torneirinha_da_pia_do_ponto": TorneirinhaDaPiaDoPonto.comprada,
		"mural_de_recados_do_bar": MuralDeRecadosDoBar.comprada,
		"placa_da_rua_da_esquina": PlacaDaRuaDaEsquina.comprada,
		"cestinha_de_pao_da_adega": CestinhaDePãoDaAdega.comprada,
		"fogao_a_lenha_do_quintal": FogãoALenhaDoQuintal.comprada,
		"abre_garrafa_de_balcao_do_ponto": AbreGarrafaDeBalcãoDoPonto.comprada,
		"geladeira_de_porta_aberta_do_bar": GeladeiraDePortaAbertaDoBar.comprada,
		"meio_fio_pintado_da_esquina": MeioFioPintadoDaEsquina.comprada,
		"tapete_de_palha_da_adega": TapeteDePalhaDaAdega.comprada,
		"roda_de_pneu_do_quintal": RodaDePneuDoQuintal.comprada,
		"moldura_da_balcao_do_ponto": MolduraDoBalcaoDoPonto.comprada,
		"porta_treco_da_cozinha_do_bar": PortaTrecoDaCozinhaDoBar.comprada,
		"jardineira_da_mureta_da_esquina": JardineiraDaMuretaDaEsquina.comprada,
		"cuscuz_da_panela_da_adega": CuscuzDaPanelaDaAdega.comprada,
		"varal_de_pano_de_prato_do_quintal": VaralDePanoDePratoDoQuintal.comprada,
		"filtro_de_cafe_do_balcao_do_ponto": FiltroDeCaféDoBalcãoDoPonto.comprada,
		"tabuleta_de_neon_do_bar": TabuletaDeNeonDoBar.comprada,
		"lampiao_da_esquina": LampiãoDaEsquina.comprada,
		"pilha_de_lenha_da_adega": PilhaDeLenhaDaAdega.comprada,
		"casa_de_passarinho_do_quintal": CasaDePassarinhoDoQuintal.comprada,
		"caixa_registradora_do_ponto": CaixaRegistradoraDoPonto.comprada,
		"sino_da_porta_do_bar": SinoDaPortaDoBar.comprada,
		"placa_de_rua_da_esquina": PlacaDeRuaDaEsquina.comprada,
		"suqueira_da_adega": SuqueiraDaAdega.comprada,
		"tanque_de_roupa_do_quintal": TanqueDeRoupaDoQuintal.comprada,
		"porta_guardanapo_do_ponto": PortaGuardanapoDoPonto.comprada,
		"cooler_da_cerveja_do_bar": CoolerDaCervejaDoBar.comprada,
		"banco_de_praca_da_esquina": BancoDePraçaDaEsquina.comprada,
		"jambeiro_da_adega": JambeiroDaAdega.comprada,
		"poleiro_do_quintal": PoleiroDoQuintal.comprada,
		"vitrine_de_bolo_do_ponto": VitrineDeBoloDoPonto.comprada,
		"mesa_de_sinuca_do_bar": MesaDeSinucaDoBar.comprada,
		"flor_da_calcada_da_esquina": FlorDaCalçadaDaEsquina.comprada,
		"doce_de_leite_da_adega": DoceDeLeiteDaAdega.comprada,
		"canteiro_de_flor_do_quintal": CanteiroDeFlorDoQuintal.comprada,
		"livrinho_de_receita_do_ponto": LivrinhoDeReceitaDoPonto.comprada,
		"radio_do_balcao_do_bar": RádioDoBalcãoDoBar.comprada,
		"candeeiro_da_esquina": CandeeiroDaEsquina.comprada,
		"tambor_de_cachaca_da_adega": TamborDeCachaçaDaAdega.comprada,
		"horta_do_quintal": HortaDoQuintal.comprada,
		"prateleira_de_pote_do_ponto": PrateleiraDePoteDoPonto.comprada,
		"toalha_da_mesa_do_bar": ToalhaDaMesaDoBar.comprada,
		"quiosque_da_esquina": QuiosqueDaEsquina.comprada,
		"cuscuzeiro_da_adega": CuscuzeiroDaAdega.comprada,
		"chuchueira_do_quintal": ChuchueiraDoQuintal.comprada,
		"caixa_de_biscoito_do_ponto": CaixaDeBiscoitoDoPonto.comprada,
		"cinzeiro_da_mesa_do_bar": CinzeiroDaMesaDoBar.comprada,
		"poste_de_madeira_da_esquina": PosteDeMadeiraDaEsquina.comprada,
		"gamela_da_adega": GamelaDaAdega.comprada,
		"fogueira_do_quintal": FogueiraDoQuintal.comprada,
		"moedor_de_cafe_do_ponto": MoedorDeCaféDoPonto.comprada,
		"cofre_do_bar": CofreDoBar.comprada,
		"banca_da_feira_da_esquina": BancaDaFeiraDaEsquina.comprada,
		"forno_de_pao_da_adega": FornoDePãoDaAdega.comprada,
		"capoeira_do_quintal": CapoeiraDoQuintal.comprada,
		"filtro_de_agua_do_ponto": FiltroDeÁguaDoPonto.comprada,
		"porta_guarda_chuva_do_bar": PortaGuardaChuvaDoBar.comprada,
		"banquinho_da_calcada_da_esquina": BanquinhoDaCalçadaDaEsquina.comprada,
		"gamela_de_pedra_da_adega": GamelaDePedraDaAdega.comprada,
		"terreiro_do_quintal": TerreiroDoQuintal.comprada,
		"caixa_de_feijao_do_ponto": CaixaDeFeijãoDoPonto.comprada,
		"cabideiro_do_bar": CabideiroDoBar.comprada,
		"canteiro_de_cacto_da_esquina": CanteiroDeCactoDaEsquina.comprada,
		"tapete_de_retalho_da_adega": TapeteDeRetalhoDaAdega.comprada,
		"pomar_do_quintal": PomarDoQuintal.comprada,
		"campainha_do_ponto": CampainhaDoPonto.comprada,
		"cave_do_bar": CaveDoBar.comprada,
		"canteiro_de_erva_da_esquina": CanteiroDeErvaDaEsquina.comprada,
		"balaio_da_adega": BalaioDaAdega.comprada,
		"chiqueirinho_do_quintal": ChiqueirinhoDoQuintal.comprada,
		"balcao_de_madeira_do_ponto": BalcãoDeMadeiraDoPonto.comprada,
		"bandeja_do_bar": BandejaDoBar.comprada,
		"poste_da_rua_da_esquina": PosteDaRuaDaEsquina.comprada,
		"algibeira_da_adega": AlgibeiraDaAdega.comprada,
		"curral_do_quintal": CurralDoQuintal.comprada,
		"caderneta_do_fregues_do_ponto": CadernetaDoFreguêsDoPonto.comprada,
		"tachao_do_bar": TachoDoBar.comprada,
		"canteiro_de_hortela_da_esquina": CanteiroDeHortelãDaEsquina.comprada,
		"gamela_de_barro_da_adega": GamelaDeBarroDaAdega.comprada,
		"pe_de_laranja_do_quintal": PéDeLaranjaDoQuintal.comprada,
		"garrafeira_do_ponto": GarrafeiraDoPonto.comprada,
		"tabua_de_frios_do_bar": TábuaDeFriosDoBar.comprada,
		"mureta_da_calcada_da_esquina": MuretaDaCalçadaDaEsquina.comprada,
		"borboletario_da_adega": BorboletárioDaAdega.comprada,
		"churrasqueira_do_quintal": ChurrasqueiraDoQuintal.comprada,
		"ninho_de_passaro_do_ponto": NinhoDePássaroDoPonto.comprada,
		"esterilizador_do_bar": EsterilizadorDoBar.comprada,
		"floreria_da_janela_da_esquina": FloreiraDaJanelaDaEsquina.comprada,
		"tacho_de_doce_da_adega": TachoDeDoceDaAdega.comprada,
		"canteiro_de_girassol_do_quintal": CanteiroDeGirassolDoQuintal.comprada,
		"caixa_de_fosforo_do_ponto": CaixaDeFósforoDoPonto.comprada,
		"apito_do_bar": ApitoDoBar.comprada,
		"lixeira_da_calcada_da_esquina": LixeiraDaCalçadaDaEsquina.comprada,
		"janela_de_madeira_da_adega": JanelaDeMadeiraDaAdega.comprada,
		"canteiro_de_babosa_do_quintal": CanteiroDeBabosaDoQuintal.comprada,
		"porta_vassoura_do_ponto": PortaVassouraDoPonto.comprada,
		"registro_do_bar": RegistroDoBar.comprada,
		"cacimba_da_esquina": CacimbaDaEsquina.comprada,
		"pilao_da_adega": PilãoDaAdega.comprada,
		"galinheiro_novo_do_quintal": GalinheiroNovoDoQuintal.comprada,
		"pesa_de_balanca_do_ponto": PesaDeBalançaDoPonto.comprada,
		"coador_do_bar": CoadorDoBar.comprada,
		"marcador_de_vaga_da_esquina": MarcadorDeVagaDaEsquina.comprada,
		"fumeiro_da_adega": FumeiroDaAdega.comprada,
		"canteiro_de_orquidea_do_quintal": CanteiroDeOrquídeaDoQuintal.comprada,
		"barrica_de_carvalho_da_adega": BarricaDeCarvalhoDaAdega.comprada,
		"calendario_de_parede_do_ponto": CalendárioDeParedeDoPonto.comprada,
		"rolha_do_bar": RolhaDoBar.comprada,
		"caixa_de_gelo_da_esquina": CaixaDeGeloDaEsquina.comprada,
		"colmeia_do_quintal": ColmeiaDoQuintal.comprada,
		"lampiao_do_ponto": LampiãoDoPonto.comprada,
		"caneca_de_estanho_do_bar": CanecaDeEstanhoDoBar.comprada,
		"bilhete_da_loteria_da_esquina": BilheteDaLoteriaDaEsquina.comprada,
		"tareco_da_adega": TarecoDaAdega.comprada,
		"balaio_do_quintal": BalaioDoQuintal.comprada,
		"hidrante_da_esquina": HidranteDaEsquina.comprada,
		"bandeja_de_balcao_do_ponto": BandejaDeBalcãoDoPonto.comprada,
		"vitrola_do_bar": VitrolaDoBar.comprada,
		"taca_de_cristal_da_adega": TaçaDeCristalDaAdega.comprada,
		"marmeleiro_do_quintal": MarmeleiroDoQuintal.comprada,
		"prateleira_de_vidro_do_ponto": PrateleiraDeVidroDoPonto.comprada,
		"torneira_de_chopp_do_bar": TorneiraDeChoppDoBar.comprada,
		"bandeira_de_feira_da_esquina": BandeiraDeFeiraDaEsquina.comprada,
		"funil_de_cobre_da_adega": FunilDeCobreDaAdega.comprada,
		"horta_de_tempero_do_quintal": HortaDeTemperoDoQuintal.comprada,
		"abajur_de_balcao_do_ponto": AbajurDeBalcãoDoPonto.comprada,
		"quadro_de_fotos_do_bar": QuadroDeFotosDoBar.comprada,
		"ponto_de_taxi_da_esquina": PontoDeTáxiDaEsquina.comprada,
		"espelho_do_balcao_da_adega": EspelhoDoBalcãoDaAdega.comprada,
		"bebedouro_de_passaro_do_quintal": BebedouroDePássaroDoQuintal.comprada,
		"maquina_de_cartao_do_ponto": MáquinaDeCartãoDoPonto.comprada,
		"garrafa_termica_do_bar": GarrafaTérmicaDoBar.comprada,
		"banca_de_agua_de_coco_da_esquina": BancaDeÁguaDeCocoDaEsquina.comprada,
		"garrafao_de_vinho_da_adega": GarrafãoDeVinhoDaAdega.comprada,
		"pe_de_pimenta_do_quintal": PéDePimentaDoQuintal.comprada,
		"maquina_de_costura_do_ponto": MáquinaDeCosturaDoPonto.comprada,
		"lousa_do_bar": LousaDoBar.comprada,
		"caixa_de_doacao_da_esquina": CaixaDeDoaçãoDaEsquina.comprada,
		"caixa_de_charutos_da_adega": CaixaDeCharutosDaAdega.comprada,
		"viveiro_de_mudas_do_quintal": ViveiroDeMudasDoQuintal.comprada,
		"cabide_de_casacos_do_ponto": CabideDeCasacosDoPonto.comprada,
		"paliteiro_do_bar": PaliteiroDoBar.comprada,
		"mesa_de_futebol_de_botao_da_esquina": MesaDeFutebolDeBotãoDaEsquina.comprada,
		"dorna_da_adega": DornaDaAdega.comprada,
		"tanque_de_peixe_do_quintal": TanqueDePeixeDoQuintal.comprada,
		"caixa_de_papel_de_presente_do_ponto": CaixaDePapelDePresenteDoPonto.comprada,
		"cofre_do_troco_do_bar": CofreDoTrocoDoBar.comprada,
		"barraca_de_pastel_da_esquina": BarracaDePastelDaEsquina.comprada,
		"prateleira_de_conserva_da_adega": PrateleiraDeConservaDaAdega.comprada,
		"bancada_de_vasos_do_quintal": BancadaDeVasosDoQuintal.comprada,
		"livro_de_caixa_do_ponto": LivroDeCaixaDoPonto.comprada,
		"suporte_de_guardanapo_do_bar": SuporteDeGuardanapoDoBar.comprada,
		"girassol_da_esquina": GirassolDaEsquina.comprada,
		"escaninho_de_doce_da_adega": EscaninhoDeDoceDaAdega.comprada,
		"casinha_de_cachorro_do_quintal": CasinhaDeCachorroDoQuintal.comprada,
		"espelho_de_provador_do_ponto": EspelhoDeProvadorDoPonto.comprada,
		"balde_de_gelo_do_bar": BaldeDeGeloDoBar.comprada,
		"pipa_de_cometa_da_esquina": PipaDeCometaDaEsquina.comprada,
		"tamborete_de_balcao_da_adega": TamboreteDeBalcãoDaAdega.comprada,
		"pe_de_inhame_do_quintal": PéDeInhameDoQuintal.comprada,
		"maquina_de_datilografia_do_ponto": MáquinaDeDatilografiaDoPonto.comprada,
		"jarrinha_de_suco_do_bar": JarrinhaDeSucoDoBar.comprada,
		"mesa_de_xadrez_da_esquina": MesaDeXadrezDaEsquina.comprada,
		"porta_ovos_da_adega": PortaOvosDaAdega.comprada,
		"gangorra_do_quintal": GangorraDoQuintal.comprada,
		"estante_de_sapato_do_ponto": EstanteDeSapatoDoPonto.comprada,
		"tripe_de_violao_do_bar": TripéDeViolãoDoBar.comprada,
		"bicicleta_de_sorvete_da_esquina": BicicletaDeSorveteDaEsquina.comprada,
		"rolha_de_cera_da_adega": RolhaDeCeraDaAdega.comprada,
		"balanco_de_pneu_do_quintal": BalançoDePneuDoQuintal.comprada,
		"tabela_de_precos_do_ponto": TabelaDePreçosDoPonto.comprada,
		"pipoqueira_do_bar": PipoqueiraDoBar.comprada,
		"banquinho_de_conversa_da_esquina": BanquinhoDeConversaDaEsquina.comprada,
		"chaleira_de_aluminio_da_adega": ChaleiraDeAlumínioDaAdega.comprada,
		"pupunheira_do_quintal": PupunheiraDoQuintal.comprada,
		"gaveta_de_troco_do_ponto": GavetaDeTrocoDoPonto.comprada,
		"copo_americano_do_bar": CopoAmericanoDoBar.comprada,
		"carroca_de_feira_da_esquina": CarroçaDeFeiraDaEsquina.comprada,
		"estante_de_garrafa_da_adega": EstanteDeGarrafaDaAdega.comprada,
		"pe_de_graviola_do_quintal": PéDeGraviolaDoQuintal.comprada,
		"cesta_de_compras_do_ponto": CestaDeComprasDoPonto.comprada,
		"suporte_de_chaves_do_bar": SuporteDeChavesDoBar.comprada,
		"carrinho_de_pipoca_da_esquina": CarrinhoDePipocaDaEsquina.comprada,
		"pegador_de_garrafa_da_adega": PegadorDeGarrafaDaAdega.comprada,
		"piso_de_tijolo_do_quintal": PisoDeTijoloDoQuintal.comprada,
		"balanca_de_feira_do_ponto": BalançaDeFeiraDoPonto.comprada,
		"avental_do_bar": AventalDoBar.comprada,
		"fonte_de_agua_da_esquina": FonteDeAguaDaEsquina.comprada,
		"doseiro_da_adega": DoseiroDaAdega.comprada,
		"canteiro_de_tempero_do_quintal": CanteiroDeTemperoDoQuintal.comprada,
		"geladeira_de_bebida_do_ponto": GeladeiraDeBebidaDoPonto.comprada,
		"quadro_de_recados_do_bar": QuadroDeRecadosDoBar.comprada,
		"lata_de_lixo_da_esquina": LataDeLixoDaEsquina.comprada,
		"funil_da_adega": FunilDaAdega.comprada,
		"varanda_do_quintal": VarandaDoQuintal.comprada,
		"caderneta_do_ponto": CadernetaDoPonto.comprada,
		"toalha_de_mesa_do_bar": ToalhaDeMesaDoBar.comprada,
		"banca_de_fruta_da_esquina": BancaDeFrutaDaEsquina.comprada,
		"bandeja_da_adega": BandejaDaAdega.comprada,
		"corda_de_roupa_do_quintal": CordaDeRoupaDoQuintal.comprada,
		"caixa_de_isopor_do_ponto": CaixaDeIsoporDoPonto.comprada,
		"sineta_do_bar": SinetaDoBar.comprada,
		"mesa_de_dama_da_esquina": MesaDeDamaDaEsquina.comprada,
		"coador_da_adega": CoadorDaAdega.comprada,
		"balanco_do_quintal": BalançoDoQuintal.comprada,
		"vassoura_do_ponto": VassouraDoPonto.comprada,
		"porta_copo_do_bar": PortaCopoDoBar.comprada,
		"jornal_da_esquina": JornalDaEsquina.comprada,
		"garrafao_da_adega": GarrafãoDaAdega.comprada,
		"forno_de_barro_do_quintal": FornoDeBarroDoQuintal.comprada,
		"saca_de_arroz_do_ponto": SacaDeArrozDoPonto.comprada,
		"fosforo_do_bar": FósforoDoBar.comprada,
		"bandeirinha_da_esquina": BandeirinhaDaEsquina.comprada,
		"caneca_da_adega": CanecaDaAdega.comprada,
		"poco_do_quintal": PoçoDoQuintal.comprada,
		"esteira_do_ponto": EsteiraDoPonto.comprada,
		"bandeja_de_amendoim_do_bar": BandejaDeAmendoimDoBar.comprada,
		"poste_da_esquina": PosteDaEsquina.comprada,
		"engradado_da_adega": EngradadoDaAdega.comprada,
		"bica_do_quintal": BicaDoQuintal.comprada,
		"balcao_de_frios_do_ponto": BalcãoDeFriosDoPonto.comprada,
		"abajur_do_bar": AbajurDoBar.comprada,
		"coreto_da_esquina": CoretoDaEsquina.comprada,
		"garrafinha_da_adega": GarrafinhaDaAdega.comprada,
		"escorregador_do_quintal": EscorregadorDoQuintal.comprada,
		"etiqueta_do_ponto": EtiquetaDoPonto.comprada,
		"guardanapo_de_pano_do_bar": GuardanapoDePanoDoBar.comprada,
		"mureta_da_esquina": MuretaDaEsquina.comprada,
		"geladeira_da_adega": GeladeiraDaAdega.comprada,
		"capim_do_quintal": CapimDoQuintal.comprada,
		"fardo_do_ponto": FardoDoPonto.comprada,
		"palhinha_do_bar": PalhinhaDoBar.comprada,
		"semaforo_da_esquina": SemáforoDaEsquina.comprada,
		"limao_da_adega": LimãoDaAdega.comprada,
		"cerquinha_do_quintal": CerquinhaDoQuintal.comprada,
		"espelho_do_ponto": EspelhoDoPonto.comprada,
		"prateleira_do_bar": PrateleiraDoBar.comprada,
		"cruza_mastro_da_esquina": CruzaMastroDaEsquina.comprada,
		"boca_da_adega": BocaDaAdega.comprada,
		"pe_de_jaca_do_quintal": PéDeJacaDoQuintal.comprada,
		"vidro_de_doce_do_ponto": VidroDeDoceDoPonto.comprada,
		"abridor_de_garrafa_do_bar": AbridorDeGarrafaDoBar.comprada,
		"parada_de_onibus_da_esquina": ParadaDeÔnibusDaEsquina.comprada,
		"baralho_da_adega": BaralhoDaAdega.comprada,
		"lampiao_do_quintal": LampiãoDoQuintal.comprada,
		"sacola_do_ponto": SacolaDoPonto.comprada,
		"mesinha_do_bar": MesinhaDoBar.comprada,
		"guarita_da_esquina": GuaritaDaEsquina.comprada,
		"copo_medidor_da_adega": CopoMedidorDaAdega.comprada,
		"pena_do_quintal": PenaDoQuintal.comprada,
		"revista_do_ponto": RevistaDoPonto.comprada,
		"gelo_do_bar": GeloDoBar.comprada,
		"guarda_chuva_da_esquina": GuardaChuvaDaEsquina.comprada,
		"tampa_da_adega": TampaDaAdega.comprada,
		"canaleta_do_quintal": CanaletaDoQuintal.comprada,
		"toldo_do_ponto": ToldoDoPonto.comprada,
		"aperitivo_do_bar": AperitivoDoBar.comprada,
		"bueiro_da_esquina": BueiroDaEsquina.comprada,
		"bojo_da_adega": BojoDaAdega.comprada,
		"cachimbo_do_quintal": CachimboDoQuintal.comprada,
		"sacolinha_do_ponto": SacolinhaDoPonto.comprada,
		"escumadeira_do_bar": EscumadeiraDoBar.comprada,
		"canteiro_da_esquina": CanteiroDaEsquina.comprada,
		"moedor_da_adega": MoedorDaAdega.comprada,
		"palete_do_quintal": PaleteDoQuintal.comprada,
		"pano_do_ponto": PanoDoPonto.comprada,
		"tremoco_do_bar": TremocoDoBar.comprada,
		"sarjeta_da_esquina": SarjetaDaEsquina.comprada,
		"bica_da_adega": BicaDaAdega.comprada,
		"jabuticaba_do_quintal": JabuticabaDoQuintal.comprada,
		"rolo_do_ponto": RoloDoPonto.comprada,
		"petisco_do_bar": PetiscoDoBar.comprada,
		"parada_da_esquina": ParadaDaEsquina.comprada,
		"cuba_da_adega": CubaDaAdega.comprada,
		"cacho_do_quintal": CachoDoQuintal.comprada,
		"moeda_do_ponto": MoedaDoPonto.comprada,
		"dedo_duro_do_bar": DedoDuroDoBar.comprada,
		"fio_da_esquina": FioDaEsquina.comprada,
		"talon_da_adega": TalonDaAdega.comprada,
		"moita_do_quintal": MoitaDoQuintal.comprada,
		"vitrola_do_ponto": VitrolaDoPonto.comprada,
		"samba_do_bar": SambaDoBar.comprada,
		"correio_da_esquina": CorreioDaEsquina.comprada,
		"dose_da_adega": DoseDaAdega.comprada,
		"manga_do_quintal": MangaDoQuintal.comprada,
		"toldo_dobrado_do_ponto": ToldoDobradoDoPonto.comprada,
		"chope_do_bar": ChopeDoBar.comprada,
		"giro_da_esquina": GiroDaEsquina.comprada,
		"cortica_da_adega": CorticaDaAdega.comprada,
		"coqueiro_do_quintal": CoqueiroDoQuintal.comprada,
		"bilhete_do_ponto": BilheteDoPonto.comprada,
		"caneca_do_bar": CanecaDoBar.comprada,
		"jogo_da_esquina": JogoDaEsquina.comprada,
		"luneta_da_adega": LunetaDaAdega.comprada,
		"cercado_do_quintal": CercadoDoQuintal.comprada,
		"vitrine_do_ponto": VitrineDoPonto.comprada,
		"dado_do_bar": DadoDoBar.comprada,
		"ladeira_da_esquina": LadeiraDaEsquina.comprada,
		"prateleira_da_adega": PrateleiraDaAdega.comprada,
		"amoreira_do_quintal": AmoreiraDoQuintal.comprada,
		"peseiro_do_ponto": PeseiroDoPonto.comprada,
		"fosqueiro_do_bar": FosqueiroDoBar.comprada,
		"muro_da_esquina": MuroDaEsquina.comprada,
		"caixa_da_adega": CaixaDaAdega.comprada,
		"cafuca_do_quintal": CafucaDoQuintal.comprada,
		"toldo_branco_do_ponto": ToldoBrancoDoPonto.comprada,
		"dose_dia_do_bar": DoseDiaDoBar.comprada,
		"curva_da_esquina": CurvaDaEsquina.comprada,
		"alambique_novo_da_adega": AlambiqueNovoDaAdega.comprada,
		"jambeiro_do_quintal": JambeiroDoQuintal.comprada,
		"vitrola_de_moeda_do_ponto": VitrolaDeMoedaDoPonto.comprada,
		"copo_longo_do_bar": CopoLongoDoBar.comprada,
		"poste_da_rodagem_da_esquina": PosteDaRodagemDaEsquina.comprada,
		"rolha_de_arame_da_adega": RolhaDeArameDaAdega.comprada,
		"abacateiro_do_quintal": AbacateiroDoQuintal.comprada,
		"toldo_de_lona_do_ponto": ToldoDeLonaDoPonto.comprada,
		"chinelinho_do_bar": ChinelinhoDoBar.comprada,
		"poste_da_sarjeta_da_esquina": PosteDaSarjetaDaEsquina.comprada,
		"rodo_da_adega": RodoDaAdega.comprada,
		"banquinho_da_varanda_do_quintal": BanquinhoDaVarandaDoQuintal.comprada,
		"jornal_do_ponto": JornalDoPonto.comprada,
		"guarda_sol_do_bar": GuardaSolDoBar.comprada,
		"chafariz_da_esquina": ChafarizDaEsquina.comprada,
		"tampa_de_lata_da_adega": TampaDeLataDaAdega.comprada,
		"lenha_do_quintal": LenhaDoQuintal.comprada,
		"calendario_do_ponto": CalendarioDoPonto.comprada,
		"fosforinho_do_bar": FosforinhoDoBar.comprada,
		"taxi_da_esquina": TaxiDaEsquina.comprada,
		"torneira_nova_da_adega": TorneiraNovaDaAdega.comprada,
		"gaiola_do_quintal": GaiolaDoQuintal.comprada,
		"estante_do_ponto": EstanteDoPonto.comprada,
		"azulejo_do_bar": AzulejoDoBar.comprada,
		"pedra_da_esquina": PedraDaEsquina.comprada,
		"bico_da_adega": BicoDaAdega.comprada,
		"galinha_do_quintal": GalinhaDoQuintal.comprada,
		"relogio_do_ponto": RelogioDoPonto.comprada,
		"comanda_do_bar": ComandaDoBar.comprada,
		"totem_da_esquina": TotemDaEsquina.comprada,
		"pingadeira_da_adega": PingadeiraDaAdega.comprada,
		"cacimba_do_quintal": CacimbaDoQuintal.comprada,
		"ventilador_do_ponto": VentiladorDoPonto.comprada,
		"cervejeira_do_bar": CervejeiraDoBar.comprada,
		"balanco_da_esquina": BalancoDaEsquina.comprada,
		"petisco_da_adega": PetiscoDaAdega.comprada,
		"rede_do_quintal": RedeDoQuintal.comprada,
		"cortina_do_ponto": CortinaDoPonto.comprada,
		"coqueteleira_do_bar": CoqueteleiraDoBar.comprada,
		"basquete_da_esquina": BasqueteDaEsquina.comprada,
		"porao_da_adega": PoraoDaAdega.comprada,
		"composteira_do_quintal": ComposteiraDoQuintal.comprada,
		"capacho_do_ponto": CapachoDoPonto.comprada,
		"choppeira_do_bar": ChoppeiraDoBar.comprada,
		"pipoca_da_esquina": PipocaDaEsquina.comprada,
		"queijo_da_adega": QueijoDaAdega.comprada,
		"gato_do_quintal": GatoDoQuintal.comprada,
		"brinde_do_ponto": BrindeDoPonto.comprada,
		"acaraje_do_bar": AcarajeDoBar.comprada,
		"domino_da_esquina": DominoDaEsquina.comprada,
		"barrica_da_adega": BarricaDaAdega.comprada,
		"samambaia_do_quintal": SamambaiaDoQuintal.comprada,
		"fita_do_ponto": FitaDoPonto.comprada,
		"luminaria_do_bar": LuminariaDoBar.comprada,
		"bola_da_esquina": BolaDaEsquina.comprada,
		"azeitona_da_adega": AzeitonaDaAdega.comprada,
		"vaso_do_quintal": VasoDoQuintal.comprada,
		"embalagem_do_ponto": EmbalagemDoPonto.comprada,
		"pastel_do_bar": PastelDoBar.comprada,
		"papagaio_da_esquina": PapagaioDaEsquina.comprada,
		"rapadura_da_adega": RapaduraDaAdega.comprada,
		"banquinho_do_quintal": BanquinhoDoQuintal.comprada,
		"portinha_do_ponto": PortinhaDoPonto.comprada,
		"canudo_do_bar": CanudoDoBar.comprada,
		"corda_da_esquina": CordaDaEsquina.comprada,
		"sardinha_da_adega": SardinhaDaAdega.comprada,
		"pinguela_do_quintal": PinguelaDoQuintal.comprada,
		"mapa_do_ponto": MapaDoPonto.comprada,
		"batata_do_bar": BatataDoBar.comprada,
		"piao_da_esquina": PiaoDaEsquina.comprada,
		"linguica_da_adega": LinguicaDaAdega.comprada,
		"melancia_do_quintal": MelanciaDoQuintal.comprada,
		"cabide_do_ponto": CabideDoPonto.comprada,
		"guarana_do_bar": GuaranaDoBar.comprada,
		"balao_da_esquina": BalaoDaEsquina.comprada,
		"farofa_da_adega": FarofaDaAdega.comprada,
		"canteiro_do_quintal": CanteiroDoQuintal.comprada,
		"mostruario_do_ponto": MostruarioDoPonto.comprada,
		"isca_do_bar": IscaDoBar.comprada,
		"pipa_da_esquina": PipaDaEsquina.comprada,
		"presunto_da_adega": PresuntoDaAdega.comprada,
		"paineira_do_quintal": PaineiraDoQuintal.comprada,
		"balcao_do_ponto": BalcaoDoPonto.comprada,
		"porcao_do_bar": PorcaoDoBar.comprada,
		"coco_da_esquina": CocoDaEsquina.comprada,
		"goiabada_da_adega": GoiabadaDaAdega.comprada,
		"forno_do_quintal": FornoDoQuintal.comprada,
		"caixa_do_ponto": CaixaDoPonto.comprada,
		"suco_do_bar": SucoDoBar.comprada,
		"gude_da_esquina": GudeDaEsquina.comprada,
		"castanha_da_adega": CastanhaDaAdega.comprada,
		"maracuja_do_quintal": MaracujaDoQuintal.comprada,
		"manequim_do_ponto": ManequimDoPonto.comprada,
		"refri_do_bar": RefriDoBar.comprada,
		"bandeira_da_esquina": BandeiraDaEsquina.comprada,
		"canjica_da_adega": CanjicaDaAdega.comprada,
		"jabuti_do_quintal": JabutiDoQuintal.comprada,
		"adesivo_do_ponto": AdesivoDoPonto.comprada,
		"escondidinho_do_bar": EscondidinhoDoBar.comprada,
		"dique_da_esquina": DiqueDaEsquina.comprada,
		"mandioca_da_adega": MandiocaDaAdega.comprada,
		"bromelia_do_quintal": BromeliaDoQuintal.comprada,
		"arara_do_ponto": AraraDoPonto.comprada,
		"caldo_do_bar": CaldoDoBar.comprada,
		"cordao_da_esquina": CordaoDaEsquina.comprada,
		"cafezinho_da_adega": CafezinhoDaAdega.comprada,
		"parreira_do_quintal": ParreiraDoQuintal.comprada,
		"montra_do_ponto": MontraDoPonto.comprada,
		"milho_do_bar": MilhoDoBar.comprada,
		"malha_da_esquina": MalhaDaEsquina.comprada,
		"provolone_da_adega": ProvoloneDaAdega.comprada,
		"chale_do_quintal": ChaleDoQuintal.comprada,
		"avental_do_ponto": AventalDoPonto.comprada,
		"tira_gosto_do_bar": TiraGostoDoBar.comprada,
		"moeda_da_esquina": MoedaDaEsquina.comprada,
		"cocada_da_adega": CocadaDaAdega.comprada,
		"pitanga_do_quintal": PitangaDoQuintal.comprada,
		"sacole_do_ponto": SacoleDoPonto.comprada,
		"cuscuz_do_bar": CuscuzDoBar.comprada,
		"beco_da_esquina": BecoDaEsquina.comprada,
		"polenta_da_adega": PolentaDaAdega.comprada,
		"jasmim_do_quintal": JasmimDoQuintal.comprada,
		"cartaz_do_ponto": CartazDoPonto.comprada,
		"petiscada_do_bar": PetiscadaDoBar.comprada,
		"carroca_da_esquina": CarrocaDaEsquina.comprada,
		"caipirinha_da_adega": CaipirinhaDaAdega.comprada,
		"sabia_do_quintal": SabiaDoQuintal.comprada,
		"filete_do_ponto": FileteDoPonto.comprada,
		"suco_da_farinha_do_bar": SucoDaFarinhaDoBar.comprada,
		"bueiro_liso_da_esquina": BueiroLisoDaEsquina.comprada,
		"broa_da_adega": BroaDaAdega.comprada,
		"pitangueira_do_quintal": PitangueiraDoQuintal.comprada,
		"etiqueta_preco_do_ponto": EtiquetaPrecoDoPonto.comprada,
		"sorvete_do_bar": SorveteDoBar.comprada,
		"bueiro_novo_da_esquina": BueiroNovoDaEsquina.comprada,
		"queijo_provolone_da_adega": QueijoProvoloneDaAdega.comprada,
		"cajuzinho_do_quintal": CajuzinhoDoQuintal.comprada,
		"corrente_da_porta_do_ponto": CorrenteDaPortaDoPonto.comprada,
		"chinelao_do_bar": ChinelaoDoBar.comprada,
		"picole_da_esquina": PicoleDaEsquina.comprada,
		"garrafa_de_cristal_da_adega": GarrafaDeCristalDaAdega.comprada,
		"varanda_de_flor_do_quintal": VarandaDeFlorDoQuintal.comprada,
		"tampe_do_barro_do_ponto": TampeDoBarroDoPonto.comprada,
		"caderno_de_debito_do_bar": CadernoDeDebitoDoBar.comprada,
		"cisco_da_esquina": CiscoDaEsquina.comprada,
		"matula_da_adega": MatulaDaAdega.comprada,
		"vassoura_de_cipo_do_quintal": VassouraDeCipoDoQuintal.comprada,
		"vela_do_ponto": VelaDoPonto.comprada,
		"agua_de_coco_do_bar": AguaDeCocoDoBar.comprada,
		"racha_da_esquina": RachaDaEsquina.comprada,
		"codorna_da_adega": CodornaDaAdega.comprada,
		"hortela_do_quintal": HortelaDoQuintal.comprada,
		"balcao_de_madeira_pintado_do_ponto": BalcaoDeMadeiraPintadoDoPonto.comprada,
		"torresmo_do_bar": TorresmoDoBar.comprada,
		"placa_da_casa_da_esquina": PlacaDaCasaDaEsquina.comprada,
		"china_da_adega": ChinaDaAdega.comprada,
		"lagoa_do_quintal": LagoaDoQuintal.comprada,
		"espelho_redondo_do_ponto": EspelhoRedondoDoPonto.comprada,
		"cafe_coado_do_bar": CafeCoadoDoBar.comprada,
		"vela_da_mesada_da_esquina": VelaDaMesadaDaEsquina.comprada,
		"broa_de_milho_da_adega": BroaDeMilhoDaAdega.comprada,
		"casca_de_laranja_do_quintal": CascaDeLaranjaDoQuintal.comprada,
		"gaveta_do_movel_do_ponto": GavetaDoMovelDoPonto.comprada,
		"caldo_de_cana_do_bar": CaldoDeCanaDoBar.comprada,
		"poste_torto_da_esquina": PosteTortoDaEsquina.comprada,
		"doce_de_abobora_da_adega": DoceDeAboboraDaAdega.comprada,
		"bebedouro_de_galinha_do_quintal": BebedouroDeGalinhaDoQuintal.comprada,
		"relogio_de_parede_do_ponto": RelogioDeParedeDoPonto.comprada,
		"pastel_de_feira_do_bar": PastelDeFeiraDoBar.comprada,
		"tapete_da_porta_da_esquina": TapeteDaPortaDaEsquina.comprada,
		"queijo_minas_da_adega": QueijoMinasDaAdega.comprada,
		"varal_do_quintal_do_lado": VaralDoQuintalDoLado.comprada,
		"quintal_da_frente_do_ponto": QuintalDaFrenteDoPonto.comprada,
		"fogao_do_bar": FogaoDoBar.comprada,
		"piaba_da_esquina": PiabaDaEsquina.comprada,
		"vidro_de_licor_da_adega": VidroDeLicorDaAdega.comprada,
		"poco_novo_do_quintal": PocoNovoDoQuintal.comprada,
		"rede_de_descanso_do_fundo_do_ponto": RedeDeDescansoDoFundoDoPonto.comprada,
		"xerez_da_casa_do_bar": XerezDaCasaDoBar.comprada,
		"gato_pintado_da_esquina": GatoPintadoDaEsquina.comprada,
		"laranja_baia_da_adega": LaranjaBaiaDaAdega.comprada,
		"sol_da_manha_do_quintal": SolDaManhaDoQuintal.comprada,
		"prateleira_de_especiarias_do_ponto": PrateleiraDeEspeciariasDoPonto.comprada,
		"torrada_do_bar": TorradaDoBar.comprada,
		"canteiro_de_pimenta_da_esquina": CanteiroDePimentaDaEsquina.comprada,
		"figo_da_adega": FigoDaAdega.comprada,
		"siri_do_quintal": SiriDoQuintal.comprada,
		"bicicleta_do_entregador_do_ponto": BicicletaDoEntregadorDoPonto.comprada,
		"chuca_de_trelica_do_bar": ChucaDeTrelicaDoBar.comprada,
		"pombo_gordo_da_esquina": PomboGordoDaEsquina.comprada,
		"rolha_de_cortica_da_adega": RolhaDeCorticaDaAdega.comprada,
		"varal_de_toalha_do_quintal": VaralDeToalhaDoQuintal.comprada,
		"bala_de_menta_do_ponto": BalaDeMentaDoPonto.comprada,
		"pao_na_chapa_do_bar": PaoNaChapaDoBar.comprada,
		"sino_da_bicicleta_da_esquina": SinoDaBicicletaDaEsquina.comprada,
		"taca_de_degustacao_da_adega": TacaDeDegustacaoDaAdega.comprada,
		"mangueira_do_fundo_do_quintal": MangueiraDoFundoDoQuintal.comprada,
		"lampiao_da_porta_do_ponto": LampiaoDaPortaDoPonto.comprada,
		"saquinho_de_algodao_do_bar": SaquinhoDeAlgodaoDoBar.comprada,
		"pipa_presa_da_esquina": PipaPresaDaEsquina.comprada,
		"gaveta_de_charutos_da_adega": GavetaDeCharutosDaAdega.comprada,
		"banquinho_de_escada_do_quintal": BanquinhoDeEscadaDoQuintal.comprada,
		"vitamina_de_abacate_do_ponto": VitaminaDeAbacateDoPonto.comprada,
		"casquinha_de_siri_do_bar": CasquinhaDeSiriDoBar.comprada,
		"balsa_de_papel_da_esquina": BalsaDePapelDaEsquina.comprada,
		"alambique_de_mesa_da_adega": AlambiqueDeMesaDaAdega.comprada,
		"chuveirinho_do_banho_do_quintal": ChuveirinhoDoBanhoDoQuintal.comprada,
		"caixa_de_fricasse_do_ponto": CaixaDeFricasseDoPonto.comprada,
		"taca_de_suco_do_bar": TacaDeSucoDoBar.comprada,
		"bicicleta_do_sorveteiro_da_esquina": BicicletaDoSorveteiroDaEsquina.comprada,
		"funil_de_azeite_da_adega": FunilDeAzeiteDaAdega.comprada,
		"trela_do_cachorro_do_quintal": TrelaDoCachorroDoQuintal.comprada,
		"ficha_do_caixa_do_ponto": FichaDoCaixaDoPonto.comprada,
		"colher_de_pau_do_bar": ColherDePauDoBar.comprada,
		"corda_da_roda_da_esquina": CordaDaRodaDaEsquina.comprada,
		"caixa_de_rolhas_da_adega": CaixaDeRolhasDaAdega.comprada,
		"tomada_da_lava_roupa_do_quintal": TomadaDaLavaRoupaDoQuintal.comprada,
		"vendedor_de_gelo_do_ponto": VendedorDeGeloDoPonto.comprada,
		"espelho_da_porta_do_bar": EspelhoDaPortaDoBar.comprada,
		"amarelinha_do_meio_fio_da_esquina": AmarelinhaDoMeioFioDaEsquina.comprada,
		"bica_de_agua_da_adega": BicaDeAguaDaAdega.comprada,
		"caixa_de_areia_do_quintal": CaixaDeAreiaDoQuintal.comprada,
		"sacola_de_compras_do_ponto": SacolaDeComprasDoPonto.comprada,
		"abridor_do_bolso_do_bar": AbridorDoBolsoDoBar.comprada,
		"estilingue_da_molecada_da_esquina": EstilingueDaMolecadaDaEsquina.comprada,
		"taca_de_cafe_da_adega": TacaDeCafeDaAdega.comprada,
		"cama_de_varal_do_quintal": CamaDeVaralDoQuintal.comprada,
		"jornal_da_manha_do_ponto": JornalDaManhaDoPonto.comprada,
		"cinzeiro_de_lata_do_bar": CinzeiroDeLataDoBar.comprada,
		"flauta_da_banda_da_esquina": FlautaDaBandaDaEsquina.comprada,
		"prateleira_de_ervas_da_adega": PrateleiraDeErvasDaAdega.comprada,
		"galinha_dos_ovos_do_quintal": GalinhaDosOvosDoQuintal.comprada,
		"calculadora_do_caixa_do_ponto": CalculadoraDoCaixaDoPonto.comprada,
		"toalha_de_pano_do_bar": ToalhaDePanoDoBar.comprada,
		"pipa_de_festa_da_esquina": PipaDeFestaDaEsquina.comprada,
		"barril_de_tinta_da_adega": BarrilDeTintaDaAdega.comprada,
		"ralo_do_tanque_do_quintal": RaloDoTanqueDoQuintal.comprada,
		"bandeja_de_moedas_do_ponto": BandejaDeMoedasDoPonto.comprada,
		"porta_treco_do_bar": PortaTrecoDoBar.comprada,
		"piao_de_madeira_da_esquina": PiaoDeMadeiraDaEsquina.comprada,
		"caixa_de_laranja_da_adega": CaixaDeLaranjaDaAdega.comprada,
		"varal_de_pregadores_do_quintal": VaralDePregadoresDoQuintal.comprada,
		"clipe_de_bilhete_do_ponto": ClipeDeBilheteDoPonto.comprada,
		"lampada_do_balcao_do_bar": LampadaDoBalcaoDoBar.comprada,
		"bandeja_de_amendoim_da_esquina": BandejaDeAmendoimDaEsquina.comprada,
		"caderno_de_vendas_da_adega": CadernoDeVendasDaAdega.comprada,
		"cisterna_de_barro_do_quintal": CisternaDeBarroDoQuintal.comprada,
		"balcao_de_marmore_do_ponto": BalcaoDeMarmoreDoPonto.comprada,
		"prensa_de_alface_do_bar": PrensaDeAlfaceDoBar.comprada,
		"corda_de_pular_da_esquina": CordaDePularDaEsquina.comprada,
		"balanca_de_pratos_da_adega": BalancaDePratosDaAdega.comprada,
		"bacia_de_ceramica_do_quintal": BaciaDeCeramicaDoQuintal.comprada,
		"luminaria_do_caixa_do_ponto": LuminariaDoCaixaDoPonto.comprada,
		"biombo_do_bar": BiomboDoBar.comprada,
		"carrinho_de_coco_da_esquina": CarrinhoDeCocoDaEsquina.comprada,
		"barrica_do_fundo_da_adega": BarricaDoFundoDaAdega.comprada,
		"varanda_do_fundo_do_quintal": VarandaDoFundoDoQuintal.comprada,
		"torneira_da_bancada_do_ponto": TorneiraDaBancadaDoPonto.comprada,
		"jogo_de_copos_do_bar": JogoDeCoposDoBar.comprada,
		"cata_vento_da_esquina": CataVentoDaEsquina.comprada,
		"prateleira_de_tempero_da_adega": PrateleiraDeTemperoDaAdega.comprada,
		"escadinha_de_madeira_do_quintal": EscadinhaDeMadeiraDoQuintal.comprada,
		"cadeira_de_palha_do_ponto": CadeiraDePalhaDoPonto.comprada,
		"pilao_do_bar": PilaoDoBar.comprada,
		"tabuleta_da_esquina": TabuletaDaEsquina.comprada,
		"barril_de_azeite_da_adega": BarrilDeAzeiteDaAdega.comprada,
		"jarra_de_agua_do_quintal": JarraDeAguaDoQuintal.comprada,
		"lixeira_do_corredor_do_ponto": LixeiraDoCorredorDoPonto.comprada,
		"tampe_de_baralho_do_bar": TampeDeBaralhoDoBar.comprada,
		"boneca_de_pano_da_esquina": BonecaDePanoDaEsquina.comprada,
		"cabaca_da_adega": CabacaDaAdega.comprada,
		"foice_do_pe_do_quintal": FoiceDoPeDoQuintal.comprada,
		"porta_chaves_do_ponto": PortaChavesDoPonto.comprada,
		"geladeira_de_cerveja_do_bar": GeladeiraDeCervejaDoBar.comprada,
		"boleador_da_esquina": BoleadorDaEsquina.comprada,
		"fardo_de_palha_da_adega": FardoDePalhaDaAdega.comprada,
		"curral_das_galinhas_do_quintal": CurralDasGalinhasDoQuintal.comprada,
		"campainha_da_porta_do_ponto": CampainhaDaPortaDoPonto.comprada,
		"toalha_de_retalho_do_bar": ToalhaDeRetalhoDoBar.comprada,
		"cascalho_da_esquina": CascalhoDaEsquina.comprada,
		"engradado_de_cerveja_vazia_da_adega": EngradadoDeCervejaVaziaDaAdega.comprada,
		"xique_xique_do_vaso_do_quintal": XiqueXiqueDoVasoDoQuintal.comprada,
		"calendario_da_parede_do_ponto": CalendarioDaParedeDoPonto.comprada,
		"bandeja_de_domingo_do_bar": BandejaDeDomingoDoBar.comprada,
		"estilingue_da_esquina": EstilingueDaEsquina.comprada,
		"balde_de_gelo_da_adega": BaldeDeGeloDaAdega.comprada,
		"gamela_de_farinha_do_quintal": GamelaDeFarinhaDoQuintal.comprada,
		"cabide_do_fundo_do_ponto": CabideDoFundoDoPonto.comprada,
		"coador_de_pano_do_bar": CoadorDePanoDoBar.comprada,
		"curva_da_ladeira_da_esquina": CurvaDaLadeiraDaEsquina.comprada,
		"caixa_de_fosforo_da_adega": CaixaDeFosforoDaAdega.comprada,
		"cipo_do_varal_do_quintal": CipoDoVaralDoQuintal.comprada,
		"armario_de_fundo_do_ponto": ArmarioDeFundoDoPonto.comprada,
		"cinzeiro_de_chao_do_bar": CinzeiroDeChaoDoBar.comprada,
		"poeira_da_esquina": PoeiraDaEsquina.comprada,
		"rolha_de_vidro_da_adega": RolhaDeVidroDaAdega.comprada,
		"cerca_de_estaca_do_quintal": CercaDeEstacaDoQuintal.comprada,
		"prateleira_de_especias_do_ponto": PrateleiraDeEspeciasDoPonto.comprada,
		"cardapio_a_mao_do_bar": CardapioAMaoDoBar.comprada,
		"muro_pintado_da_esquina": MuroPintadoDaEsquina.comprada,
		"pipa_de_vinho_da_adega": PipaDeVinhoDaAdega.comprada,
		"gangorra_de_tabela_do_quintal": GangorraDeTabelaDoQuintal.comprada,
		"sineta_do_balcao_do_ponto": SinetaDoBalcaoDoPonto.comprada,
		"petisco_de_palito_do_bar": PetiscoDePalitoDoBar.comprada,
		"banco_de_pedra_da_esquina": BancoDePedraDaEsquina.comprada,
		"alambique_de_vo_da_adega": AlambiqueDeVoDaAdega.comprada,
		"chiqueiro_de_madeira_do_quintal": ChiqueiroDeMadeiraDoQuintal.comprada,
		"quadro_de_aniversario_do_ponto": QuadroDeAniversarioDoPonto.comprada,
		"bilhar_de_tampo_do_bar": BilharDeTampoDoBar.comprada,
		"bola_de_futebol_da_esquina": BolaDeFutebolDaEsquina.comprada,
		"garrafa_termica_da_adega": GarrafaTermicaDaAdega.comprada,
		"lixeira_giratoria_da_esquina": LixeiraGiratoriaDaEsquina.comprada,
		"cumbuca_da_bancada_do_ponto": CumbucaDaBancadaDoPonto.comprada,
		"lanche_de_trabalho_do_bar": LancheDeTrabalhoDoBar.comprada,
		"cocho_dos_galinheiros_do_quintal": CochoDosGalinheirosDoQuintal.comprada,
		"vinho_de_panela_da_adega": VinhoDePanelaDaAdega.comprada,
		"caixa_dagua_do_quintal": CaixaDaguaDoQuintal.comprada,
		"gancho_de_duas_do_ponto": GanchoDeDuasDoPonto.comprada,
		"tabua_de_frios2_do_bar": TabuaDeFrios2DoBar.comprada,
		"lampiao_de_poste_da_esquina": LampiaoDePosteDaEsquina.comprada,
		"balsa_de_pedra_da_adega": BalsaDePedraDaAdega.comprada,
		"ninho_da_andorinha_do_quintal": NinhoDaAndorinhaDoQuintal.comprada,
		"lampiao_da_varanda_do_ponto": LampiaoDaVarandaDoPonto.comprada,
		"coifa_da_fogao_do_bar": CoifaDaFogaoDoBar.comprada,
		"torcida_de_bandeira_da_esquina": TorcidaDeBandeiraDaEsquina.comprada,
		"pipa_de_cachaca_da_adega": PipaDeCachacaDaAdega.comprada,
		"poleiro_dos_pintassilgos_do_quintal": PoleiroDosPintassilgosDoQuintal.comprada,
		"totem_do_cabide_do_ponto": TotemDoCabideDoPonto.comprada,
		"caldeirao_do_dia_do_bar": CaldeiraoDoDiaDoBar.comprada,
		"poste_de_onda_da_esquina": PosteDeOndaDaEsquina.comprada,
		"pipa_do_destilado_da_adega": PipaDoDestiladoDaAdega.comprada,
		"mamadeira_dos_pintinhos_do_quintal": MamadeiraDosPintinhosDoQuintal.comprada,
		"chaleira_da_varanda_do_ponto": ChaleiraDaVarandaDoPonto.comprada,
		"janela_de_vitrine_do_bar": JanelaDeVitrineDoBar.comprada,
		"pedra_do_meio_da_esquina": PedraDoMeioDaEsquina.comprada,
		"casco_do_barril_da_adega": CascoDoBarrilDaAdega.comprada,
		"viveiro_de_sabia_do_quintal": ViveiroDeSabiaDoQuintal.comprada,
		"estatua_do_trovador_do_ponto": EstatuaDoTrovadorDoPonto.comprada,
		"caixa_de_isopor_do_bar": CaixaDeIsoporDoBar.comprada,
		"cava_do_bola_da_esquina": CavaDoBolaDaEsquina.comprada,
		"toneu_de_madeira_da_adega": ToneuDeMadeiraDaAdega.comprada,
		"abrigo_dos_filhotes_do_quintal": AbrigoDosFilhotesDoQuintal.comprada,
		"grampeador_do_caderno_do_ponto": GrampeadorDoCadernoDoPonto.comprada,
		"campainha_de_corda_do_bar": CampainhaDeCordaDoBar.comprada,
		"arvore_da_sombra_da_esquina": ArvoreDaSombraDaEsquina.comprada,
		"prateleira_de_safra_da_adega": PrateleiraDeSafraDaAdega.comprada,
		"cercado_das_galinhas_do_quintal": CercadoDasGalinhasDoQuintal.comprada,
		"pipa_amarrada_no_quintal": PipaAmarradaNoQuintal.comprada,
		"cartaz_de_festa_do_ponto": CartazDeFestaDoPonto.comprada,
		"dado_de_osso_do_bar": DadoDeOssoDoBar.comprada,
		"cachepo_de_flor_da_esquina": CachepoDeFlorDaEsquina.comprada,
		"vela_do_porao_da_adega": VelaDoPoraoDaAdega.comprada,
		"tanque_de_pedra_do_quintal": TanqueDePedraDoQuintal.comprada,
		"lata_de_leite_do_ponto": LataDeLeiteDoPonto.comprada,
		"prato_de_petisco_do_bar": PratoDePetiscoDoBar.comprada,
		"caixa_de_fosforo_da_esquina": CaixaDeFosforoDaEsquina.comprada,
		"rolo_de_corda_da_adega": RoloDeCordaDaAdega.comprada,
		"gangorra_de_tabua_do_quintal": GangorraDeTabuaDoQuintal.comprada,
		"colchete_de_dossie_do_ponto": ColcheteDeDossieDoPonto.comprada,
		"coador_de_cafe_do_bar": CoadorDeCafeDoBar.comprada,
		"ombreira_de_porta_da_esquina": OmbreiraDePortaDaEsquina.comprada,
		"funil_de_vinho_da_adega": FunilDeVinhoDaAdega.comprada,
		"canteiro_de_ervas_do_quintal": CanteiroDeErvasDoQuintal.comprada,
		"bilhete_de_encomenda_do_ponto": BilheteDeEncomendaDoPonto.comprada,
		"abridor_de_tampa_do_bar": AbridorDeTampaDoBar.comprada,
		"chapa_de_boca_de_lobo_da_esquina": ChapaDeBocaDeLoboDaEsquina.comprada,
		"bau_de_frete_da_adega": BauDeFreteDaAdega.comprada,
		"cisterna_da_chuva_do_quintal": CisternaDaChuvaDoQuintal.comprada,
		"envelope_de_recado_do_ponto": EnvelopeDeRecadoDoPonto.comprada,
		"peneira_de_farinha_do_bar": PeneiraDeFarinhaDoBar.comprada,
		"grade_de_janela_da_esquina": GradeDeJanelaDaEsquina.comprada,
		"caixa_de_passas_da_adega": CaixaDePassasDaAdega.comprada,
		"vaso_de_barro_do_quintal": VasoDeBarroDoQuintal.comprada,
		"etiqueta_de_preco_do_ponto": EtiquetaDePrecoDoPonto.comprada,
		"guardanapo_de_papel_do_bar": GuardanapoDePapelDoBar.comprada,
		"piso_de_mosaico_da_esquina": PisoDeMosaicoDaEsquina.comprada,
		"caixa_de_uva_da_adega": CaixaDeUvaDaAdega.comprada,
		"regador_de_chuva_do_quintal": RegadorDeChuvaDoQuintal.comprada,
		"fita_de_embrulho_do_ponto": FitaDeEmbrulhoDoPonto.comprada,
		"canudo_de_refri_do_bar": CanudoDeRefriDoBar.comprada,
		"corta_vento_da_esquina": CortaVentoDaEsquina.comprada,
		"tacho_de_goiabada_da_adega": TachoDeGoiabadaDaAdega.comprada,
		"banquinho_de_pipa_do_quintal": BanquinhoDePipaDoQuintal.comprada,
		"sacola_de_pano_do_ponto": SacolaDePanoDoPonto.comprada,
		"saleiro_de_mesa_do_bar": SaleiroDeMesaDoBar.comprada,
		"lampiao_de_naquim_da_esquina": LampiaoDeNaquimDaEsquina.comprada,
		"engradado_de_vidro_da_adega": EngradadoDeVidroDaAdega.comprada,
		"pedra_de_sal_do_quintal": PedraDeSalDoQuintal.comprada,
		"tesoura_de_fita_do_ponto": TesouraDeFitaDoPonto.comprada,
		"gamela_de_gelo_do_bar": GamelaDeGeloDoBar.comprada,
		"tabuleta_de_saldo_da_esquina": TabuletaDeSaldoDaEsquina.comprada,
		"cilindro_de_gas_da_adega": CilindroDeGasDaAdega.comprada,
		"balde_de_limao_do_quintal": BaldeDeLimaoDoQuintal.comprada,
		"pacotinho_de_bala_do_ponto": PacotinhoDeBalaDoPonto.comprada,
		"palheiro_de_coquetel_do_bar": PalheiroDeCoquetelDoBar.comprada,
		"marquise_da_esquina": MarquiseDaEsquina.comprada,
		"caixa_de_alho_da_adega": CaixaDeAlhoDaAdega.comprada,
		"roda_de_carroca_do_quintal": RodaDeCarrocaDoQuintal.comprada,
		"papel_de_seda_do_ponto": PapelDeSedaDoPonto.comprada,
		"escorredor_de_gelo_do_bar": EscorredorDeGeloDoBar.comprada,
		"meio_fio_da_esquina": MeioFioDaEsquina.comprada,
		"cocho_de_azeitona_da_adega": CochoDeAzeitonaDaAdega.comprada,
		"mangueira_de_regar_do_quintal": MangueiraDeRegarDoQuintal.comprada,
		"fita_metrica_do_ponto": FitaMetricaDoPonto.comprada,
		"sifao_de_soda_do_bar": SifaoDeSodaDoBar.comprada,
		"placa_de_pare_da_esquina": PlacaDePareDaEsquina.comprada,
		"caixa_de_cebola_da_adega": CaixaDeCebolaDaAdega.comprada,
		"comedouro_de_passarinho_do_quintal": ComedouroDePassarinhoDoQuintal.comprada,
		"rolinho_de_papel_do_ponto": RolinhoDePapelDoPonto.comprada,
		"passa_copo_do_bar": PassaCopoDoBar.comprada,
		"poste_de_avenida_da_esquina": PosteDeAvenidaDaEsquina.comprada,
		"tonel_de_vinho_da_adega": TonelDeVinhoDaAdega.comprada,
		"vaso_de_erva_do_quintal": VasoDeErvaDoQuintal.comprada,
		"toca_disco_do_ponto": TocaDiscoDoPonto.comprada,
		"garrafao_de_agua_do_bar": GarrafaoDeAguaDoBar.comprada,
		"placa_de_estacionar_da_esquina": PlacaDeEstacionarDaEsquina.comprada,
		"pipa_de_queijo_da_adega": PipaDeQueijoDaAdega.comprada,
		"canteiro_de_horta_do_quintal": CanteiroDeHortaDoQuintal.comprada,
		"palito_de_dente_do_ponto": PalitoDeDenteDoPonto.comprada,
		"pipe_de_cachaca_do_bar": PipeDeCachacaDoBar.comprada,
		"banca_de_flor_da_esquina": BancaDeFlorDaEsquina.comprada,
		"barril_de_cerveja_da_adega": BarrilDeCervejaDaAdega.comprada,
		"espeto_de_carne_do_quintal": EspetoDeCarneDoQuintal.comprada,
		"pente_de_cabelo_do_ponto": PenteDeCabeloDoPonto.comprada,
		"lata_de_oleo_do_bar": LataDeOleoDoBar.comprada,
		"canteiro_central_da_esquina": CanteiroCentralDaEsquina.comprada,
		"tina_de_queijo_da_adega": TinaDeQueijoDaAdega.comprada,
		"estufa_de_mudas_do_quintal": EstufaDeMudasDoQuintal.comprada,
		"lupa_do_ponto": LupaDoPonto.comprada,
		"cinzeiro_de_barro_do_bar": CinzeiroDeBarroDoBar.comprada,
		"ombreira_da_galeria_da_esquina": OmbreiraDaGaleriaDaEsquina.comprada,
		"corda_de_presunto_da_adega": CordaDePresuntoDaAdega.comprada,
		"banco_de_balanco_do_quintal": BancoDeBalancoDoQuintal.comprada,
		"apito_do_ponto": ApitoDoPonto.comprada,
		"bomba_de_chopp_do_bar": BombaDeChoppDoBar.comprada,
		"bueiro_de_ralo_da_esquina": BueiroDeRaloDaEsquina.comprada,
		"prateleira_de_molho_da_adega": PrateleiraDeMolhoDaAdega.comprada,
		"rodape_de_entrada_do_quintal": RodapeDeEntradaDoQuintal.comprada,
		"mochila_do_ponto": MochilaDoPonto.comprada,
		"suporte_de_toalha_do_bar": SuporteDeToalhaDoBar.comprada,
		"meio_poste_da_esquina": MeioPosteDaEsquina.comprada,
		"dorna_de_cachaca_da_adega": DornaDeCachacaDaAdega.comprada,
		"portao_do_quintal": PortaoDoQuintal.comprada,
		"sacola_de_compra_do_ponto": SacolaDeCompraDoPonto.comprada,
		"tampa_de_panela_do_bar": TampaDePanelaDoBar.comprada,
		"placa_de_zona_escolar_da_esquina": PlacaDeZonaEscolarDaEsquina.comprada,
		"prateleira_de_garrafa_da_adega": PrateleiraDeGarrafaDaAdega.comprada,
		"forro_de_telha_do_quintal": ForroDeTelhaDoQuintal.comprada,
		"cofre_de_madeira_do_ponto": CofreDeMadeiraDoPonto.comprada,
		"bandeja_de_lanches_do_bar": BandejaDeLanchesDoBar.comprada,
		"jardineira_da_esquina": JardineiraDaEsquina.comprada,
		"lampiao_da_adega": LampiaoDaAdega.comprada,
		"brinquedo_de_corda_do_quintal": BrinquedoDeCordaDoQuintal.comprada,
		"porta_dos_fundos_do_ponto": PortaDosFundosDoPonto.comprada,
		"lousa_de_cardapio_do_bar": LousaDeCardapioDoBar.comprada,
		"cordinha_da_esquina": CordinhaDaEsquina.comprada,
		"tampa_do_tonel_da_adega": TampaDoTonelDaAdega.comprada,
		"janela_da_sala_do_quintal": JanelaDaSalaDoQuintal.comprada,
		"sineta_do_ponto": SinetaDoPonto.comprada,
		"tabua_de_cortar_do_bar": TabuaDeCortarDoBar.comprada,
		"espelho_de_trafe_da_esquina": EspelhoDeTrafeDaEsquina.comprada,
		"balaio_de_feira_da_adega": BalaioDeFeiraDaAdega.comprada,
		"banqueta_do_quintal": BanquetaDoQuintal.comprada,
		"registro_de_clientes_do_ponto": RegistroDeClientesDoPonto.comprada,
		"prateleira_de_cachaca_do_bar": PrateleiraDeCachacaDoBar.comprada,
		"parada_de_taxi_da_esquina": ParadaDeTaxiDaEsquina.comprada,
		"cadeira_de_palha_da_adega": CadeiraDePalhaDaAdega.comprada,
		"pipa_do_quintal": PipaDoQuintal.comprada,
		"prancheta_do_ponto": PranchetaDoPonto.comprada,
		"porta_do_forno_do_bar": PortaDoFornoDoBar.comprada,
		"caixa_da_vendedora_da_esquina": CaixaDaVendedoraDaEsquina.comprada,
		"prateleira_de_copos_da_adega": PrateleiraDeCoposDaAdega.comprada,
		"gardem_do_quintal": GardemDoQuintal.comprada,
		"toalha_da_porta_do_ponto": ToalhaDaPortaDoPonto.comprada,
		"cinzeiro_do_bar": CinzeiroDoBar.comprada,
		"barraca_de_lanche_da_esquina": BarracaDeLancheDaEsquina.comprada,
		"mesa_de_feira_da_adega": MesaDeFeiraDaAdega.comprada,
		"cesto_de_roupa_do_quintal": CestoDeRoupaDoQuintal.comprada,
		"cadeado_da_gaveta_do_ponto": CadeadoDaGavetaDoPonto.comprada,
		"tapete_do_bar": TapeteDoBar.comprada,
		"lixeira_seletiva_da_esquina": LixeiraSeletivaDaEsquina.comprada,
		"caixa_de_madeira_da_adega": CaixaDeMadeiraDaAdega.comprada,
		"tela_da_janela_do_quintal": TelaDaJanelaDoQuintal.comprada,
		"caderno_de_conta_do_ponto": CadernoDeContaDoPonto.comprada,
		"pisao_do_bar": PisaoDoBar.comprada,
		"espiral_de_sabao_da_esquina": EspiralDeSabaoDaEsquina.comprada,
		"sacola_de_feira_da_adega": SacolaDeFeiraDaAdega.comprada,
		"chuva_de_verao_do_quintal": ChuvaDeVeraoDoQuintal.comprada,
		"copo_de_requeijao_do_ponto": CopoDeRequeijaoDoPonto.comprada,
		"legume_da_cesta_do_bar": LegumeDaCestaDoBar.comprada,
		"ombrelone_da_esquina": OmbreloneDaEsquina.comprada,
		"cortica_da_garrafa_da_adega": CorticaDaGarrafaDaAdega.comprada,
		"bambole_do_quintal": BamboleDoQuintal.comprada,
		"geladeira_de_cerveja_do_ponto": GeladeiraDeCervejaDoPonto.comprada,
		"mureta_do_bar": MuretaDoBar.comprada,
		"balde_das_trocas_da_esquina": BaldeDasTrocasDaEsquina.comprada,
		"colchao_da_adega": ColchaoDaAdega.comprada,
		"redinha_de_pescar_do_quintal": RedinhaDePescarDoQuintal.comprada,
		"canudo_de_refri_do_ponto": CanudoDeRefriDoPonto.comprada,
		"pia_do_bar": PiaDoBar.comprada,
		"pedra_da_calcada_da_esquina": PedraDaCalcadaDaEsquina.comprada,
		"caixote_da_adega": CaixoteDaAdega.comprada,
		"travesseiro_da_rede_do_quintal": TravesseiroDaRedeDoQuintal.comprada,
		"oferta_do_dia_do_ponto": OfertaDoDiaDoPonto.comprada,
		"caneca_da_casa_do_bar": CanecaDaCasaDoBar.comprada,
		"poste_da_calcada_da_esquina": PosteDaCalcadaDaEsquina.comprada,
		"mesa_de_barris_da_adega": MesaDeBarrisDaAdega.comprada,
		"globo_do_quintal": GloboDoQuintal.comprada,
		"radio_de_pilha_do_ponto": RadioDePilhaDoPonto.comprada,
		"cortador_de_gelo_do_bar": CortadorDeGeloDoBar.comprada,
		"banco_de_rua_da_esquina": BancoDeRuaDaEsquina.comprada,
		"caneco_da_adega": CanecoDaAdega.comprada,
		"esteira_do_quintal": EsteiraDoQuintal.comprada,
		"peso_de_porta_do_ponto": PesoDePortaDoPonto.comprada,
		"jogo_de_bolao_do_bar": JogoDeBolaoDoBar.comprada,
		"flor_da_esquina": FlorDaEsquina.comprada,
		"espelho_de_porao_da_adega": EspelhoDePoraoDaAdega.comprada,
		"vaso_de_flor_do_quintal": VasoDeFlorDoQuintal.comprada,
		"sino_da_porta_do_ponto": SinoDaPortaDoPonto.comprada,
		"garrafao_do_bar": GarrafaoDoBar.comprada,
		"itinerario_de_onibus_da_esquina": ItinerarioDeOnibusDaEsquina.comprada,
		"gaveta_da_adega": GavetaDaAdega.comprada,
		"casinha_do_cachorro_do_quintal": CasinhaDoCachorroDoQuintal.comprada,
		"mastro_da_bandeira_do_ponto": MastroDaBandeiraDoPonto.comprada,
		"cocho_de_gelo_do_bar": CochoDeGeloDoBar.comprada,
		"faixa_de_oferta_da_esquina": FaixaDeOfertaDaEsquina.comprada,
		"barril_de_cabeca_da_adega": BarrilDeCabecaDaAdega.comprada,
		"banco_de_jardim_do_quintal": BancoDeJardimDoQuintal.comprada,
		"cadeira_da_espera_do_ponto": CadeiraDaEsperaDoPonto.comprada,
		"aguadeira_do_bar": AguadeiraDoBar.comprada,
		"cabine_telefonica_da_esquina": CabineTelefonicaDaEsquina.comprada,
		"pote_de_manteiga_da_adega": PoteDeManteigaDaAdega.comprada,
		"rede_de_dormir_do_quintal": RedeDeDormirDoQuintal.comprada,
		"aviso_de_feriado_do_ponto": AvisoDeFeriadoDoPonto.comprada,
		"papeleira_do_bar": PapeleiraDoBar.comprada,
		"banquinho_da_esquina": BanquinhoDaEsquina.comprada,
		"candieiro_da_adega": CandieiroDaAdega.comprada,
		"fruteira_do_quintal": FruteiraDoQuintal.comprada,
		"vitrine_de_doce_do_ponto": VitrineDeDoceDoPonto.comprada,
		"cristaleira_do_bar": CristaleiraDoBar.comprada,
		"relogio_da_esquina": RelogioDaEsquina.comprada,
		"canudo_de_acucar_da_adega": CanudoDeAcucarDaAdega.comprada,
		"roda_de_carro_do_quintal": RodaDeCarroDoQuintal.comprada,
		"espelho_da_porta_do_ponto": EspelhoDaPortaDoPonto.comprada,
		"quadro_do_bar": QuadroDoBar.comprada,
		"bilhete_da_esquina": BilheteDaEsquina.comprada,
		"xale_da_adega": XaleDaAdega.comprada,
		"pendura_de_panela_do_quintal": PenduraDePanelaDoQuintal.comprada,
		"suporte_de_guarda_chuva_do_ponto": SuporteDeGuardaChuvaDoPonto.comprada,
		"moedor_de_gelo_do_bar": MoedorDeGeloDoBar.comprada,
		"quadro_de_avisos_da_esquina": QuadroDeAvisosDaEsquina.comprada,
		"tapete_de_borracha_da_adega": TapeteDeBorrachaDaAdega.comprada,
		"telha_quebrada_do_quintal": TelhaQuebradaDoQuintal.comprada,
		"caixa_de_latas_do_ponto": CaixaDeLatasDoPonto.comprada,
		"morsa_de_bancada_do_bar": MorsaDeBancadaDoBar.comprada,
		"cone_de_transito_da_esquina": ConeDeTransitoDaEsquina.comprada,
		"peneira_da_adega": PeneiraDaAdega.comprada,
		"prateleira_de_temperos_do_quintal": PrateleiraDeTemperosDoQuintal.comprada,
		"plaquinha_de_horario_do_ponto": PlaquinhaDeHorarioDoPonto.comprada,
		"dosador_do_bar": DosadorDoBar.comprada,
		"banco_de_feira_da_esquina": BancoDeFeiraDaEsquina.comprada,
		"isqueiro_da_adega": IsqueiroDaAdega.comprada,
		"caminho_de_tijolo_do_quintal": CaminhoDeTijoloDoQuintal.comprada,
		"caixa_de_doces_do_ponto": CaixaDeDocesDoPonto.comprada,
		"camisa_do_time_do_bar": CamisaDoTimeDoBar.comprada,
		"placa_de_obras_da_esquina": PlacaDeObrasDaEsquina.comprada,
		"bico_de_gas_da_adega": BicoDeGasDaAdega.comprada,
		"porteira_do_quintal": PorteiraDoQuintal.comprada,
		"empenadeira_do_ponto": EmpenadeiraDoPonto.comprada,
		"milho_cozido_do_bar": MilhoCozidoDoBar.comprada,
		"carambola_da_esquina": CarambolaDaEsquina.comprada,
		"lampiao_de_querosene_da_adega": LampiaoDeQueroseneDaAdega.comprada,
		"portao_de_ferro_do_quintal": PortaoDeFerroDoQuintal.comprada,
		"espelho_de_barbearia_do_ponto": EspelhoDeBarbeariaDoPonto.comprada,
		"cepo_de_carne_do_bar": CepoDeCarneDoBar.comprada,
		"letreiro_de_neon_da_esquina": LetreiroDeNeonDaEsquina.comprada,
		"rabinho_de_porco_da_adega": RabinhoDePorcoDaAdega.comprada,
		"escada_de_mao_do_quintal": EscadaDeMaoDoQuintal.comprada,
		"prensa_de_fruta_do_ponto": PrensaDeFrutaDoPonto.comprada,
		"garrafa_de_fumo_do_bar": GarrafaDeFumoDoBar.comprada,
		"lixeira_de_chao_da_esquina": LixeiraDeChaoDaEsquina.comprada,
		"prensa_de_farinha_da_adega": PrensaDeFarinhaDaAdega.comprada,
		"pouso_de_passaro_do_quintal": PousoDePassaroDoQuintal.comprada,
		"banqueta_alta_do_ponto": BanquetaAltaDoPonto.comprada,
		"tacho_de_doce_do_bar": TachoDeDoceDoBar.comprada,
		"parreiral_da_esquina": ParreiralDaEsquina.comprada,
		"carvao_da_adega": CarvaoDaAdega.comprada,
		"cerca_de_aramado_do_quintal": CercaDeAramadoDoQuintal.comprada,
		"lanterna_de_mesa_do_ponto": LanternaDeMesaDoPonto.comprada,
		"porta_caneta_do_bar": PortaCanetaDoBar.comprada,
		"tampa_de_bueiro_da_esquina": TampaDeBueiroDaEsquina.comprada,
		"saco_de_carvao_da_adega": SacoDeCarvaoDaAdega.comprada,
		"varal_de_roupas_do_quintal": VaralDeRoupasDoQuintal.comprada,
		"enfeite_de_natal_do_ponto": EnfeiteDeNatalDoPonto.comprada,
		"brigadeiro_de_panela_do_bar": BrigadeiroDePanelaDoBar.comprada,
		"baiacu_da_esquina": BaiacuDaEsquina.comprada,
		"casinha_de_passarinho_da_adega": CasinhaDePassarinhoDaAdega.comprada,
		"corda_de_varal_do_quintal": CordaDeVaralDoQuintal.comprada,
		"extensao_eletrica_do_ponto": ExtensaoEletricaDoPonto.comprada,
		"suporte_de_copo_do_bar": SuporteDeCopoDoBar.comprada,
		"aro_de_roda_da_esquina": AroDeRodaDaEsquina.comprada,
		"vaso_de_manjericao_da_adega": VasoDeManjericaoDaAdega.comprada,
		"forro_do_quintal": ForroDoQuintal.comprada,
		"pufe_do_ponto": PufeDoPonto.comprada,
		"pipoca_do_bar": PipocaDoBar.comprada,
		"telhado_de_zinco_da_esquina": TelhadoDeZincoDaEsquina.comprada,
		"cortina_da_adega": CortinaDaAdega.comprada,
		"tanque_de_cimento_do_quintal": TanqueDeCimentoDoQuintal.comprada,
		"abajur_de_mesa_do_ponto": AbajurDeMesaDoPonto.comprada,
		"bandeja_de_prata_do_bar": BandejaDePrataDoBar.comprada,
		"calcada_da_esquina": CalcadaDaEsquina.comprada,
		"colcha_da_adega": ColchaDaAdega.comprada,
		"rede_de_pescar_do_quintal": RedeDePescarDoQuintal.comprada,
		"chaveiro_do_ponto": ChaveiroDoPonto.comprada,
		"coador_de_barro_do_bar": CoadorDeBarroDoBar.comprada,
		"farol_da_esquina": FarolDaEsquina.comprada,
		"gaveta_de_especiarias_da_adega": GavetaDeEspeciariasDaAdega.comprada,
		"cercado_dos_bichos_do_quintal": CercadoDosBichosDoQuintal.comprada,
		"guarda_chuva_do_ponto": GuardaChuvaDoPonto.comprada,
		"petisqueira_do_bar": PetisqueiraDoBar.comprada,
		"pomba_da_esquina": PombaDaEsquina.comprada,
		"cd_velho_da_adega": CdVelhoDaAdega.comprada,
		"carroca_de_lenha_do_quintal": CarrocaDeLenhaDoQuintal.comprada,
		"isqueiro_de_mesa_do_ponto": IsqueiroDeMesaDoPonto.comprada,
		"toalha_de_papel_do_bar": ToalhaDePapelDoBar.comprada,
		"buzina_da_esquina": BuzinaDaEsquina.comprada,
		"prateleira_de_ferramenta_da_adega": PrateleiraDeFerramentaDaAdega.comprada,
		"jogo_de_boca_do_quintal": JogoDeBocaDoQuintal.comprada,
		"grelo_do_ponto": GreloDoPonto.comprada,
		"ventilador_de_teto_do_bar": VentiladorDeTetoDoBar.comprada,
		"predio_da_esquina": PredioDaEsquina.comprada,
		"regador_de_lata_da_adega": RegadorDeLataDaAdega.comprada,
		"cacimbao_do_quintal": CacimbaoDoQuintal.comprada,
		"moeda_da_sorte_do_ponto": MoedaDaSorteDoPonto.comprada,
		"copo_amedida_do_bar": CopoAmedidaDoBar.comprada,
		"radar_da_esquina": RadarDaEsquina.comprada,
		"espera_da_adega": EsperaDaAdega.comprada,
		"porteirinha_do_quintal": PorteirinhaDoQuintal.comprada,
		"quadro_de_familia_do_ponto": QuadroDeFamiliaDoPonto.comprada,
		"tabua_de_passar_do_bar": TabuaDePassarDoBar.comprada,
		"bandeira_de_festa_da_esquina": BandeiraDeFestaDaEsquina.comprada,
		"baude_da_adega": BaudeDaAdega.comprada,
		"pinico_do_quintal": PinicoDoQuintal.comprada,
		"caixa_de_costura_do_ponto": CaixaDeCosturaDoPonto.comprada,
		"saleiro_do_bar": SaleiroDoBar.comprada,
		"corrimao_da_esquina": CorrimaoDaEsquina.comprada,
		"latinha_da_adega": LatinhaDaAdega.comprada,
		"tanquinho_do_quintal": TanquinhoDoQuintal.comprada,
		"espelho_de_mao_do_ponto": EspelhoDeMaoDoPonto.comprada,
		"garfo_de_servir_do_bar": GarfoDeServirDoBar.comprada,
		"jacaranda_da_esquina": JacarandaDaEsquina.comprada,
		"moringa_da_adega": MoringaDaAdega.comprada,
		"candeeiro_do_quintal": CandeeiroDoQuintal.comprada,
		"carteira_de_couro_do_ponto": CarteiraDeCouroDoPonto.comprada,
		"bilha_do_bar": BilhaDoBar.comprada,
		"sinal_de_neutra_da_esquina": SinalDeNeutraDaEsquina.comprada,
		"colmeia_da_adega": ColmeiaDaAdega.comprada,
		"varanda_de_tijolo_do_quintal": VarandaDeTijoloDoQuintal.comprada,
		"grampeador_do_ponto": GrampeadorDoPonto.comprada,
		"tamborete_do_bar": TamboreteDoBar.comprada,
		"espelho_de_esquina": EspelhoDeEsquina.comprada,
		"samovar_da_adega": SamovarDaAdega.comprada,
		"rodo_do_quintal": RodoDoQuintal.comprada,
		"televisao_de_tubo_do_ponto": TelevisaoDeTuboDoPonto.comprada,
		"garrafa_de_termica_do_bar": GarrafaDeTermicaDoBar.comprada,
		"boca_do_metro_da_esquina": BocaDoMetroDaEsquina.comprada,
		"caixa_de_sabao_da_adega": CaixaDeSabaoDaAdega.comprada,
		"chale_de_barro_do_quintal": ChaleDeBarroDoQuintal.comprada,
		"fita_cassete_do_ponto": FitaCasseteDoPonto.comprada,
		"canudo_de_papel_do_bar": CanudoDePapelDoBar.comprada,
		"cavalete_da_esquina": CavaleteDaEsquina.comprada,
		"dedal_da_adega": DedalDaAdega.comprada,
		"peneira_do_quintal": PeneiraDoQuintal.comprada,
		"copo_termico_do_ponto": CopoTermicoDoPonto.comprada,
		"puxador_de_geladeira_do_bar": PuxadorDeGeladeiraDoBar.comprada,
		"cava_da_esquina": CavaDaEsquina.comprada,
		"bala_de_cobre_da_adega": BalaDeCobreDaAdega.comprada,
		"chacara_kubitschek_do_quintal": ChacaraKubitschekDoQuintal.comprada,
		"berimbau_do_ponto": BerimbauDoPonto.comprada,
		"cinzeiro_de_mesa_do_bar": CinzeiroDeMesaDoBar.comprada,
		"relogio_de_ponto_da_esquina": RelogioDePontoDaEsquina.comprada,
		"cachepo_da_adega": CachepoDaAdega.comprada,
		"viveiro_de_passarinho_do_quintal": ViveiroDePassarinhoDoQuintal.comprada,
		"tostadeira_do_ponto": TostadeiraDoPonto.comprada,
		"garrafeira_do_bar": GarrafeiraDoBar.comprada,
		"ponte_de_pescador_da_esquina": PonteDePescadorDaEsquina.comprada,
		"cesta_de_vime_da_adega": CestaDeVimeDaAdega.comprada,
		"cercado_dos_pintinhos_do_quintal": CercadoDosPintinhosDoQuintal.comprada,
		"cumbuca_do_ponto": CumbucaDoPonto.comprada,
		"coxinho_do_bar": CoxinhoDoBar.comprada,
		"gradil_da_esquina": GradilDaEsquina.comprada,
		"rastelo_da_adega": RasteloDaAdega.comprada,
		"bomba_dagua_manual_do_quintal": BombaDaguaManualDoQuintal.comprada,
		"porta_abridor_do_ponto": PortaAbridorDoPonto.comprada,
		"prateleira_de_dose_do_bar": PrateleiraDeDoseDoBar.comprada,
		"caramanchao_da_esquina": CaramanchaoDaEsquina.comprada,
		"tampa_de_barrica_da_adega": TampaDeBarricaDaAdega.comprada,
		"reservatorio_de_agua_do_quintal": ReservatorioDeAguaDoQuintal.comprada,
		"caixa_de_ferrado_do_ponto": CaixaDeFerradoDoPonto.comprada,
		"geladeira_cervejeira_do_bar": GeladeiraCervejeiraDoBar.comprada,
		"luminaria_de_neon_da_esquina": LuminariaDeNeonDaEsquina.comprada,
		"porta_garrafa_da_adega": PortaGarrafaDaAdega.comprada,
		"estufa_de_bonsai_do_quintal": EstufaDeBonsaiDoQuintal.comprada,
		"caixa_de_cigarro_do_ponto": CaixaDeCigarroDoPonto.comprada,
		"gaveta_de_dose_do_bar": GavetaDeDoseDoBar.comprada,
		"placa_de_obra_da_esquina": PlacaDeObraDaEsquina.comprada,
		"engradado_de_retorno_da_adega": EngradadoDeRetornoDaAdega.comprada,
		"porta_de_rede_do_quintal": PortaDeRedeDoQuintal.comprada,
		"mesa_de_sinuca_do_ponto": MesaDeSinucaDoPonto.comprada,
		"prancha_de_churrasco_do_bar": PranchaDeChurrascoDoBar.comprada,
		"sirene_da_esquina": SireneDaEsquina.comprada,
		"casco_de_barril_da_adega": CascoDeBarrilDaAdega.comprada,
		"galpao_de_lenha_do_quintal": GalpaoDeLenhaDoQuintal.comprada,
		"caixa_do_fumo_do_ponto": CaixaDoFumoDoPonto.comprada,
		"maquina_de_tranca_do_bar": MaquinaDeTrancaDoBar.comprada,
		"canteiro_de_flores_da_esquina": CanteiroDeFloresDaEsquina.comprada,
		"balcao_de_vinho_da_adega": BalcaoDeVinhoDaAdega.comprada,
		"chuveirinho_do_quintal": ChuveirinhoDoQuintal.comprada,
		"quadro_de_santos_do_ponto": QuadroDeSantosDoPonto.comprada,
		"mesinha_de_dose_do_bar": MesinhaDeDoseDoBar.comprada,
		"cavalete_de_aviso_da_esquina": CavaleteDeAvisoDaEsquina.comprada,
		"bico_de_lata_da_adega": BicoDeLataDaAdega.comprada,
		"pombal_do_quintal": PombalDoQuintal.comprada,
		"lampiao_de_querosene_do_ponto": LampiaoDeQueroseneDoPonto.comprada,
		"garrafa_de_cachaca_do_bar": GarrafaDeCachacaDoBar.comprada,
		"banco_de_pega_da_esquina": BancoDePegaDaEsquina.comprada,
		"funil_de_oleo_da_adega": FunilDeOleoDaAdega.comprada,
		"galinha_dangola_do_quintal": GalinhaDangolaDoQuintal.comprada,
		"gamela_de_madeira_do_ponto": GamelaDeMadeiraDoPonto.comprada,
		"cofre_de_ferrolho_do_bar": CofreDeFerrolhoDoBar.comprada,
		"placa_publicitaria_da_esquina": PlacaPublicitariaDaEsquina.comprada,
		"caixa_de_isopor_da_adega": CaixaDeIsoporDaAdega.comprada,
		"capoeira_das_galinhas_do_quintal": CapoeiraDasGalinhasDoQuintal.comprada,
		"tabuleiro_de_damas_do_ponto": TabuleiroDeDamasDoPonto.comprada,
		"bandeja_de_copo_do_bar": BandejaDeCopoDoBar.comprada,
		"trave_de_futebol_da_esquina": TraveDeFutebolDaEsquina.comprada,
		"conta_gotas_da_adega": ContaGotasDaAdega.comprada,
		"rodeiro_de_carro_de_boi_do_quintal": RodeiroDeCarroDeBoiDoQuintal.comprada,
		"moringa_de_barro_do_ponto": MoringaDeBarroDoPonto.comprada,
		"pia_de_louca_do_bar": PiaDeLoucaDoBar.comprada,
		"placa_de_zebras_da_esquina": PlacaDeZebrasDaEsquina.comprada,
		"cesto_de_roupa_da_adega": CestoDeRoupaDaAdega.comprada,
		"cisco_de_lenha_do_quintal": CiscoDeLenhaDoQuintal.comprada,
		"bola_de_gude_do_ponto": BolaDeGudeDoPonto.comprada,
		"espelho_de_barbeiro_do_bar": EspelhoDeBarbeiroDoBar.comprada,
		"pedra_da_quina_da_esquina": PedraDaQuinaDaEsquina.comprada,
		"bomba_de_sifao_da_adega": BombaDeSifaoDaAdega.comprada,
		"tapete_de_retalhos_do_quintal": TapeteDeRetalhosDoQuintal.comprada,
		"bandeja_de_moeda_do_ponto": BandejaDeMoedaDoPonto.comprada,
		"isqueiro_de_mesa_do_bar": IsqueiroDeMesaDoBar.comprada,
		"parquinho_de_areia_da_esquina": ParquinhoDeAreiaDaEsquina.comprada,
		"caneco_de_aluminio_da_adega": CanecoDeAluminioDaAdega.comprada,
		"gangorra_de_madeira_do_quintal": GangorraDeMadeiraDoQuintal.comprada,
		"cesta_de_fruta_do_ponto": CestaDeFrutaDoPonto.comprada,
		"maleta_de_medico_do_bar": MaletaDeMedicoDoBar.comprada,
		"banca_de_peixe_da_esquina": BancaDePeixeDaEsquina.comprada,
		"doseira_de_cafe_da_adega": DoseiraDeCafeDaAdega.comprada,
		"cuia_de_amendoim_do_quintal": CuiaDeAmendoimDoQuintal.comprada,
		"termometro_de_parede_do_ponto": TermometroDeParedeDoPonto.comprada,
		"copo_de_conhaque_do_bar": CopoDeConhaqueDoBar.comprada,
		"vaga_de_estacionamento_da_esquina": VagaDeEstacionamentoDaEsquina.comprada,
		"balanca_de_fiar_da_adega": BalancaDeFiarDaAdega.comprada,
		"bem_te_vi_do_quintal": BemTeViDoQuintal.comprada,
		"almanaque_do_ponto": AlmanaqueDoPonto.comprada,
		"cadeira_de_vime_do_bar": CadeiraDeVimeDoBar.comprada,
		"moldura_de_janela_da_esquina": MolduraDeJanelaDaEsquina.comprada,
		"coador_de_cha_da_adega": CoadorDeChaDaAdega.comprada,
		"calha_de_zinco_do_quintal": CalhaDeZincoDoQuintal.comprada,
		"bilhete_de_lotaria_do_ponto": BilheteDeLotariaDoPonto.comprada,
		"quadro_de_cobranca_do_bar": QuadroDeCobrancaDoBar.comprada,
		"balde_de_cal_da_esquina": BaldeDeCalDaEsquina.comprada,
		"fruteira_de_vidro_da_adega": FruteiraDeVidroDaAdega.comprada,
		"poltrona_de_varanda_do_quintal": PoltronaDeVarandaDoQuintal.comprada,
		"vara_de_pescar_do_ponto": VaraDePescarDoPonto.comprada,
		"porta_dos_fundos_do_bar": PortaDosFundosDoBar.comprada,
		"buzina_de_carro_da_esquina": BuzinaDeCarroDaEsquina.comprada,
		"prateleira_de_doces_da_adega": PrateleiraDeDocesDaAdega.comprada,
		"varal_de_arame_do_quintal": VaralDeArameDoQuintal.comprada,
		"chinelo_de_dedo_do_ponto": ChineloDeDedoDoPonto.comprada,
		"toalha_de_copos_do_bar": ToalhaDeCoposDoBar.comprada,
		"parachoque_da_esquina": ParachoqueDaEsquina.comprada,
		"tambor_de_oleo_da_adega": TamborDeOleoDaAdega.comprada,
		"chale_de_fundo_do_quintal": ChaleDeFundoDoQuintal.comprada,
		"pote_de_manteiga_do_ponto": PoteDeManteigaDoPonto.comprada,
		"portachaves_do_bar": PortachavesDoBar.comprada,
		"banquinho_de_frente_da_esquina": BanquinhoDeFrenteDaEsquina.comprada,
		"caixa_de_cigarro_da_adega": CaixaDeCigarroDaAdega.comprada,
		"mesa_de_domingo_do_quintal": MesaDeDomingoDoQuintal.comprada,
		"colcha_de_retalho_do_ponto": ColchaDeRetalhoDoPonto.comprada,
		"balcao_de_marmore_do_bar": BalcaoDeMarmoreDoBar.comprada,
		"latinha_da_esquina": LatinhaDaEsquina.comprada,
		"balanca_de_prato_da_adega": BalancaDePratoDaAdega.comprada,
		"garrafao_de_agua_do_quintal": GarrafaoDeAguaDoQuintal.comprada,
		"caixinha_de_musica_do_ponto": CaixinhaDeMusicaDoPonto.comprada,
		"quadro_de_times_do_bar": QuadroDeTimesDoBar.comprada,
		"caixa_de_cabo_da_esquina": CaixaDeCaboDaEsquina.comprada,
		"caixa_de_duzia_da_adega": CaixaDeDuziaDaAdega.comprada,
		"peneira_de_cafe_do_quintal": PeneiraDeCafeDoQuintal.comprada,
		"ventilador_de_mesa_do_ponto": VentiladorDeMesaDoPonto.comprada,
		"guarda_chuva_do_bar": GuardaChuvaDoBar.comprada,
		"casinha_de_pombo_da_esquina": CasinhaDePomboDaEsquina.comprada,
		"balde_de_chao_da_adega": BaldeDeChaoDaAdega.comprada,
		"horta_de_canteiro_do_quintal": HortaDeCanteiroDoQuintal.comprada,
		"vitrine_de_biscoito_do_ponto": VitrineDeBiscoitoDoPonto.comprada,
		"tinco_de_agua_do_bar": TincoDeAguaDoBar.comprada,
		"manilha_da_esquina": ManilhaDaEsquina.comprada,
		"bico_de_galo_da_adega": BicoDeGaloDaAdega.comprada,
		"criadeira_de_galinha_do_quintal": CriadeiraDeGalinhaDoQuintal.comprada,
		"caixa_de_sabao_do_ponto": CaixaDeSabaoDoPonto.comprada,
		"chaveiro_de_parede_do_bar": ChaveiroDeParedeDoBar.comprada,
		"portao_de_cancela_da_esquina": PortaoDeCancelaDaEsquina.comprada,
		"lata_de_cortar_da_adega": LataDeCortarDaAdega.comprada,
		"fio_de_piacava_do_quintal": FioDePiacavaDoQuintal.comprada,
		"estante_de_discos_do_ponto": EstanteDeDiscosDoPonto.comprada,
		"espelho_do_fundo_do_bar": EspelhoDoFundoDoBar.comprada,
		"placa_de_mao_da_esquina": PlacaDeMaoDaEsquina.comprada,
		"funil_de_lata_da_adega": FunilDeLataDaAdega.comprada,
		"tesoura_de_podar_do_quintal": TesouraDePodarDoQuintal.comprada,
		"cabide_de_porta_do_ponto": CabideDePortaDoPonto.comprada,
		"jogo_de_velha_do_bar": JogoDeVelhaDoBar.comprada,
		"bica_de_agua_da_esquina": BicaDeAguaDaEsquina.comprada,
		"mosquiteiro_da_adega": MosquiteiroDaAdega.comprada,
		"molhador_de_vaso_do_quintal": MolhadorDeVasoDoQuintal.comprada,
		"cigarreira_de_lata_do_ponto": CigarreiraDeLataDoPonto.comprada,
		"abre_latas_do_bar": AbreLatasDoBar.comprada,
		"tampao_de_bueiro_da_esquina": TampaoDeBueiroDaEsquina.comprada,
		"barril_de_chope_da_adega": BarrilDeChopeDaAdega.comprada,
		"carretel_de_fio_do_quintal": CarretelDeFioDoQuintal.comprada,
		"porta_retrato_do_ponto": PortaRetratoDoPonto.comprada,
		"copo_dourado_do_bar": CopoDouradoDoBar.comprada,
		"fita_de_cebrinha_da_esquina": FitaDeCebrinhaDaEsquina.comprada,
		"candeeiro_da_adega": CandeeiroDaAdega.comprada,
		"caixa_de_muda_do_quintal": CaixaDeMudaDoQuintal.comprada,
		"caixa_de_chiclete_do_ponto": CaixaDeChicleteDoPonto.comprada,
		"caderno_de_conta_do_bar": CadernoDeContaDoBar.comprada,
		"cavaleta_da_esquina": CavaletaDaEsquina.comprada,
		"boca_do_forno_da_adega": BocaDoFornoDaAdega.comprada,
		"floreira_de_pneu_do_quintal": FloreiraDePneuDoQuintal.comprada,
		"calendario_de_mercado_do_ponto": CalendarioDeMercadoDoPonto.comprada,
		"abre_garrafa_do_bar": AbreGarrafaDoBar.comprada,
		"paralelepipedo_da_esquina": ParalelepipedoDaEsquina.comprada,
		"tampa_de_barril_da_adega": TampaDeBarrilDaAdega.comprada,
		"cascalho_do_quintal": CascalhoDoQuintal.comprada,
		"bolsa_de_croche_do_ponto": BolsaDeCrocheDoPonto.comprada,
		"cadeira_de_plastico_do_bar": CadeiraDePlasticoDoBar.comprada,
		"arvore_da_quina_da_esquina": ArvoreDaQuinaDaEsquina.comprada,
		"tabuleiro_da_adega": TabuleiroDaAdega.comprada,
		"isqueiro_do_quintal": IsqueiroDoQuintal.comprada,
		"moedeiro_do_ponto": MoedeiroDoPonto.comprada,
		"bandeja_de_espuma_do_bar": BandejaDeEspumaDoBar.comprada,
		"cachorro_da_esquina": CachorroDaEsquina.comprada,
		"comadre_da_adega": ComadreDaAdega.comprada,
		"cachepo_do_quintal": CachepoDoQuintal.comprada,
		"paliteiro_do_ponto": PaliteiroDoPonto.comprada,
		"tabua_de_corte_do_bar": TabuaDeCorteDoBar.comprada,
		"caixa_de_lata_da_esquina": CaixaDeLataDaEsquina.comprada,
		"quenga_da_adega": QuengaDaAdega.comprada,
		"tamborete_de_couro_do_quintal": TamboreteDeCouroDoQuintal.comprada,
		"peneira_de_macarrao_do_ponto": PeneiraDeMacarraoDoPonto.comprada,
		"lixeira_de_cara_do_bar": LixeiraDeCaraDoBar.comprada,
		"lajota_da_esquina": LajotaDaEsquina.comprada,
		"cuias_da_adega": CuiasDaAdega.comprada,
		"cacimba_nova_do_quintal": CacimbaNovaDoQuintal.comprada,
		"vaso_de_breu_do_ponto": VasoDeBreuDoPonto.comprada,
		"campainha_de_toca_do_bar": CampainhaDeTocaDoBar.comprada,
		"abrigo_de_busao_da_esquina": AbrigoDeBusaoDaEsquina.comprada,
		"peneira_de_farinha_da_adega": PeneiraDeFarinhaDaAdega.comprada,
		"cinza_da_fogueira_do_quintal": CinzaDaFogueiraDoQuintal.comprada,
		"cachepo_de_janela_do_ponto": CachepoDeJanelaDoPonto.comprada,
		"pote_de_fumo_do_bar": PoteDeFumoDoBar.comprada,
		"boca_de_lobo_nova_da_esquina": BocaDeLoboNovaDaEsquina.comprada,
		"jarrao_de_barro_da_adega": JarraoDeBarroDaAdega.comprada,
		"comedouro_de_passaro_do_quintal": ComedouroDePassaroDoQuintal.comprada,
		"tambor_de_agua_do_ponto": TamborDeAguaDoPonto.comprada,
		"porta_trecos_do_bar": PortaTrecosDoBar.comprada,
		"mureta_da_curva_da_esquina": MuretaDaCurvaDaEsquina.comprada,
		"colher_de_pau_da_adega": ColherDePauDaAdega.comprada,
		"varal_de_toalhinha_do_quintal": VaralDeToalhinhaDoQuintal.comprada,
		"gaveta_de_fundo_do_ponto": GavetaDeFundoDoPonto.comprada,
		"cinzeiro_do_pe_do_bar": CinzeiroDoPeDoBar.comprada,
		"placa_de_um_via_da_esquina": PlacaDeUmViaDaEsquina.comprada,
		"cuias_de_caldo_da_adega": CuiasDeCaldoDaAdega.comprada,
		"campainha_do_portao_do_quintal": CampainhaDoPortaoDoQuintal.comprada,
		"prateleira_de_remadio_do_ponto": PrateleiraDeRemadioDoPonto.comprada,
		"tomada_da_cozinha_do_bar": TomadaDaCozinhaDoBar.comprada,
		"tampa_do_bueiro_nova_da_esquina": TampaDoBueiroNovaDaEsquina.comprada,
		"gamela_de_tirar_casca_da_adega": GamelaDeTirarCascaDaAdega.comprada,
		"pegador_de_roupa_do_quintal": PegadorDeRoupaDoQuintal.comprada,
		"lupa_de_conta_do_ponto": LupaDeContaDoPonto.comprada,
		"tampa_da_panela_do_bar": TampaDaPanelaDoBar.comprada,
		"candelabro_da_esquina": CandelabroDaEsquina.comprada,
		"prateleira_de_pimenta_da_adega": PrateleiraDePimentaDaAdega.comprada,
		"mesa_de_piquenique_do_quintal": MesaDePiqueniqueDoQuintal.comprada,
		"porta_guardachuva_do_ponto": PortaGuardachuvaDoPonto.comprada,
		"espremedor_de_alho_do_bar": EspremedorDeAlhoDoBar.comprada,
		"parquimetro_da_esquina": ParquimetroDaEsquina.comprada,
		"manometro_da_adega": ManometroDaAdega.comprada,
		"pedra_de_amolar_do_quintal": PedraDeAmolarDoQuintal.comprada,
		"vaso_de_planta_do_ponto": VasoDePlantaDoPonto.comprada,
		"porta_detergente_do_bar": PortaDetergenteDoBar.comprada,
		"muro_de_grafite_da_esquina": MuroDeGrafiteDaEsquina.comprada,
		"barril_de_pinga_da_adega": BarrilDePingaDaAdega.comprada,
		"varal_novo_do_quintal": VaralNovoDoQuintal.comprada,
		"abajur_do_ponto": AbajurDoPonto.comprada,
		"quadro_de_aviso_do_bar": QuadroDeAvisoDoBar.comprada,
		"gerador_da_esquina": GeradorDaEsquina.comprada,
		"tabela_de_preco_da_adega": TabelaDePrecoDaAdega.comprada,
		"mourao_do_quintal": MouraoDoQuintal.comprada,
		"moldura_de_foto_do_ponto": MolduraDeFotoDoPonto.comprada,
		"prateleira_de_copo_do_bar": PrateleiraDeCopoDoBar.comprada,
		"arvore_da_esquina": ArvoreDaEsquina.comprada,
		"cano_de_gas_da_adega": CanoDeGasDaAdega.comprada,
		"toldo_do_quintal": ToldoDoQuintal.comprada,
		"cadeira_de_espera_do_ponto": CadeiraDeEsperaDoPonto.comprada,
		"geladeira_expositora_do_bar": GeladeiraExpositoraDoBar.comprada,
		"canteiro_de_flor_da_esquina": CanteiroDeFlorDaEsquina.comprada,
		"barrica_nova_da_adega": BarricaNovaDaAdega.comprada,
		"caixa_de_ferramenta_do_quintal": CaixaDeFerramentaDoQuintal.comprada,
		"quadro_de_horario_do_ponto": QuadroDeHorarioDoPonto.comprada,
		"paninho_de_pia_do_bar": PaninhoDePiaDoBar.comprada,
		"tampao_da_esquina": TampaoDaEsquina.comprada,
		"chaleira_da_adega": ChaleiraDaAdega.comprada,
		"serrote_do_quintal": SerroteDoQuintal.comprada,
		"maquina_de_cafe_do_ponto": MaquinaDeCafeDoPonto.comprada,
		"torneira_do_bar": TorneiraDoBar.comprada,
		"tambor_da_banda_da_esquina": TamborDaBandaDaEsquina.comprada,
		"prateleira_do_fundo_da_adega": PrateleiraDoFundoDaAdega.comprada,
		"banco_de_tora_do_quintal": BancoDeToraDoQuintal.comprada,
		"velador_do_ponto": VeladorDoPonto.comprada,
		"caneca_de_aluminio_do_bar": CanecaDeAluminioDoBar.comprada,
		"bueiro_velho_da_esquina": BueiroVelhoDaEsquina.comprada,
		"cofre_da_adega": CofreDaAdega.comprada,
		"machado_do_quintal": MachadoDoQuintal.comprada,
		"bilhete_premiado_do_ponto": BilhetePremiadoDoPonto.comprada,
		"escorredor_do_bar": EscorredorDoBar.comprada,
		"cabine_da_esquina": CabineDaEsquina.comprada,
		"sifao_da_adega": SifaoDaAdega.comprada,
		"formigueiro_do_quintal": FormigueiroDoQuintal.comprada,
		"mesa_de_cabeceira_do_ponto": MesaDeCabeceiraDoPonto.comprada,
		"cesto_de_pao_do_bar": CestoDePaoDoBar.comprada,
		"predio_baixo_da_esquina": PredioBaixoDaEsquina.comprada,
		"balcao_velho_da_adega": BalcaoVelhoDaAdega.comprada,
		"cumbuca_do_quintal": CumbucaDoQuintal.comprada,
		"tamborete_do_ponto": TamboreteDoPonto.comprada,
		"palito_de_dente_do_bar": PalitoDeDenteDoBar.comprada,
		"garrafa_de_leite_da_esquina": GarrafaDeLeiteDaEsquina.comprada,
		"trempede_da_adega": TrempedeDaAdega.comprada,
		"estilingue_do_quintal": EstilingueDoQuintal.comprada,
		"moeda_da_sort_do_ponto": MoedaDaSortDoPonto.comprada,
		"toalha_de_praia_do_bar": ToalhaDePraiaDoBar.comprada,
		"janela_da_esquina": JanelaDaEsquina.comprada,
		"eixo_de_barril_da_adega": EixoDeBarrilDaAdega.comprada,
		"vara_de_peixe_do_quintal": VaraDePeixeDoQuintal.comprada,
		"boneca_do_ponto": BonecaDoPonto.comprada,
		"bolacha_do_bar": BolachaDoBar.comprada,
		"banca_da_esquina": BancaDaEsquina.comprada,
		"prumo_da_adega": PrumoDaAdega.comprada,
		"peneira_de_pau_do_quintal": PeneiraDePauDoQuintal.comprada,
		"torrada_do_ponto": TorradaDoPonto.comprada,
		"paninho_de_mesa_do_bar": PaninhoDeMesaDoBar.comprada,
		"visor_da_esquina": VisorDaEsquina.comprada,
		"roda_de_queijo_da_adega": RodaDeQueijoDaAdega.comprada,
		"cantil_do_quintal": CantilDoQuintal.comprada,
		"radinho_do_ponto": RadinhoDoPonto.comprada,
		"copo_de_requeijao_do_bar": CopoDeRequeijaoDoBar.comprada,
		"portao_da_esquina": PortaoDaEsquina.comprada,
		"ralo_da_adega": RaloDaAdega.comprada,
		"gamela_do_quintal": GamelaDoQuintal.comprada,
		"bandeja_do_ponto": BandejaDoPonto.comprada,
		"ventilador_do_bar": VentiladorDoBar.comprada,
		"papelao_da_esquina": PapelaoDaEsquina.comprada,
		"tonele_da_adega": ToneleDaAdega.comprada,
		"carrinho_de_mao_do_quintal": CarrinhoDeMaoDoQuintal.comprada,
		"pandeiro_do_ponto": PandeiroDoPonto.comprada,
		"lampada_do_bar": LampadaDoBar.comprada,
		"tampo_da_esquina": TampoDaEsquina.comprada,
		"pneu_da_adega": PneuDaAdega.comprada,
		"rastelo_do_quintal": RasteloDoQuintal.comprada,
		"caixa_de_livros_do_ponto": CaixaDeLivrosDoPonto.comprada,
		"chopeira_do_bar": ChopeiraDoBar.comprada,
		"banca_de_coco_da_esquina": BancaDeCocoDaEsquina.comprada,
		"jarrinha_do_adego": JarrinhaDoAdego.comprada,
		"cova_da_galinha_do_quintal": CovaDaGalinhaDoQuintal.comprada,
		"escadinha_do_ponto": EscadinhaDoPonto.comprada,
		"bandeja_de_gelo_do_bar": BandejaDeGeloDoBar.comprada,
		"banca_de_amendoim_da_esquina": BancaDeAmendoimDaEsquina.comprada,
		"prensa_da_adega": PrensaDaAdega.comprada,
		"gamelao_do_quintal": GamelaoDoQuintal.comprada,
		"balde_do_ponto": BaldeDoPonto.comprada,
		"cestinha_do_bar": CestinhaDoBar.comprada,
		"banca_de_bala_da_esquina": BancaDeBalaDaEsquina.comprada,
		"alambique_do_adego": AlambiqueDoAdego.comprada,
		"cesto_de_laranja_do_quintal": CestoDeLaranjaDoQuintal.comprada,
		"banquinho_do_ponto": BanquinhoDoPonto.comprada,
		"garrafa_de_vinho_do_bar": GarrafaDeVinhoDoBar.comprada,
		"banca_de_verdura_da_esquina": BancaDeVerduraDaEsquina.comprada,
		"moitao_da_adega": MoitaoDaAdega.comprada,
		"balde_da_lava_do_quintal": BaldeDaLavaDoQuintal.comprada,
		"jornaleiro_do_ponto": JornaleiroDoPonto.comprada,
		"martelinho_do_bar": MartelinhoDoBar.comprada,
		"banca_de_peixe_fresco_da_esquina": BancaDePeixeFrescoDaEsquina.comprada,
		"barbante_da_adega": BarbanteDaAdega.comprada,
		"canteirinho_do_quintal": CanteirinhoDoQuintal.comprada,
		"cinzeiro_de_parede_do_ponto": CinzeiroDeParedeDoPonto.comprada,
		"porta_guardachuva_do_bar": PortaGuardachuvaDoBar.comprada,
		"hidrometro_da_esquina": HidrometroDaEsquina.comprada,
		"torneira_da_varanda_do_adego": TorneiraDaVarandaDoAdego.comprada,
		"cocho_das_galinhas_do_quintal": CochoDasGalinhasDoQuintal.comprada,
		"tapete_da_entrada_do_ponto": TapeteDaEntradaDoPonto.comprada,
		"cardapio_da_lousa_do_bar": CardapioDaLousaDoBar.comprada,
		"comedouro_dos_pombos_da_esquina": ComedouroDosPombosDaEsquina.comprada,
		"pipa_de_trabalho_da_adega": PipaDeTrabalhoDaAdega.comprada,
		"cama_da_galinha_do_quintal": CamaDaGalinhaDoQuintal.comprada,
		"prego_da_esteira_do_ponto": PregoDaEsteiraDoPonto.comprada,
		"porta_toalha_do_bar": PortaToalhaDoBar.comprada,
		"balde_de_laranja_da_esquina": BaldeDeLaranjaDaEsquina.comprada,
		"bacia_de_lavar_do_adego": BaciaDeLavarDoAdego.comprada,
		"gamelao_de_milho_do_quintal": GamelaoDeMilhoDoQuintal.comprada,
		"chapeuzinho_do_ponto": ChapeuzinhoDoPonto.comprada,
		"paninho_da_bancada_do_bar": PaninhoDaBancadaDoBar.comprada,
		"ninho_do_pombo_da_esquina": NinhoDoPomboDaEsquina.comprada,
		"cordao_da_varanda_do_adego": CordaoDaVarandaDoAdego.comprada,
		"enxada_de_lado_do_quintal": EnxadaDeLadoDoQuintal.comprada,
		"banco_de_janela_do_ponto": BancoDeJanelaDoPonto.comprada,
		"pinguim_da_cerveja_do_bar": PinguimDaCervejaDoBar.comprada,
		"balanca_de_mao_da_esquina": BalancaDeMaoDaEsquina.comprada,
		"tampa_de_esmalte_do_adego": TampaDeEsmalteDoAdego.comprada,
		"brinquedo_de_lata_do_quintal": BrinquedoDeLataDoQuintal.comprada,
		"cordao_de_papel_do_ponto": CordaoDePapelDoPonto.comprada,
		"rolha_da_garrafa_do_bar": RolhaDaGarrafaDoBar.comprada,
		"caixinha_de_fosforo_da_esquina": CaixinhaDeFosforoDaEsquina.comprada,
		"paninho_da_mesa_do_adego": PaninhoDaMesaDoAdego.comprada,
		"enxadinha_de_mao_do_quintal": EnxadinhaDeMaoDoQuintal.comprada,
		"portinhola_do_ponto": PortinholaDoPonto.comprada,
		"casquinha_de_amendoim_do_bar": CasquinhaDeAmendoimDoBar.comprada,
		"bacia_das_laranjas_da_esquina": BaciaDasLaranjasDaEsquina.comprada,
		"tampa_do_barril_do_adego": TampaDoBarrilDoAdego.comprada,
		"colmeiazinha_do_quintal": ColmeiazinhaDoQuintal.comprada,
		"caixinha_de_correio_do_ponto": CaixinhaDeCorreioDoPonto.comprada,
		"petisqueira_de_madeira_do_bar": PetisqueiraDeMadeiraDoBar.comprada,
		"balde_dos_peixes_da_esquina": BaldeDosPeixesDaEsquina.comprada,
		"tapetinho_da_porta_do_adego": TapetinhoDaPortaDoAdego.comprada,
		"regador_de_lata_do_quintal": RegadorDeLataDoQuintal.comprada,
		"lampiao_da_bancada_do_ponto": LampiaoDaBancadaDoPonto.comprada,
		"porta_biruta_do_bar": PortaBirutaDoBar.comprada,
		"trem_da_botija_da_esquina": TremDaBotijaDaEsquina.comprada,
		"tapete_da_varanda_do_adego": TapeteDaVarandaDoAdego.comprada,
		"estaca_do_jambeiro_do_quintal": EstacaDoJambeiroDoQuintal.comprada,
		"bandejinha_de_troco_do_ponto": BandejinhaDeTrocoDoPonto.comprada,
		"garrafa_de_cafe_do_bar": GarrafaDeCafeDoBar.comprada,
		"balcao_dos_peixes_da_esquina": BalcaoDosPeixesDaEsquina.comprada,
		"funil_de_lata_do_adego": FunilDeLataDoAdego.comprada,
		"canteirinho_de_flor_do_quintal": CanteirinhoDeFlorDoQuintal.comprada,
		"campainha_de_corda_do_ponto": CampainhaDeCordaDoPonto.comprada,
		"quadro_de_copa_do_bar": QuadroDeCopaDoBar.comprada,
		"poste_do_onibus_da_esquina": PosteDoOnibusDaEsquina.comprada,
		"garrafao_do_adego": GarrafaoDoAdego.comprada,
		"banco_do_varal_do_quintal": BancoDoVaralDoQuintal.comprada,
		"tulipa_do_onibus_do_ponto": TulipaDoOnibusDoPonto.comprada,
		"cesta_de_pao_do_bar": CestaDePaoDoBar.comprada,
		"banca_da_carroca_da_esquina": BancaDaCarrocaDaEsquina.comprada,
		"barrica_do_adego": BarricaDoAdego.comprada,
		"banquinho_do_jambeiro_do_quintal": BanquinhoDoJambeiroDoQuintal.comprada,
		"plaquinha_do_onibus_do_ponto": PlaquinhaDoOnibusDoPonto.comprada,
		"tampa_da_cerveja_do_bar": TampaDaCervejaDoBar.comprada,
		"lona_da_carroca_da_esquina": LonaDaCarrocaDaEsquina.comprada,
		"pipa_de_agua_do_adego": PipaDeAguaDoAdego.comprada,
		"galhinho_do_jambeiro_do_quintal": GalhinhoDoJambeiroDoQuintal.comprada,
		"rabicho_do_onibus_do_ponto": RabichoDoOnibusDoPonto.comprada,
		"copo_do_dose_do_bar": CopoDoDoseDoBar.comprada,
		"aro_da_carroca_da_esquina": AroDaCarrocaDaEsquina.comprada,
		"moringa_do_adego": MoringaDoAdego.comprada,
		"banco_do_jambeiro_do_quintal": BancoDoJambeiroDoQuintal.comprada,
		"bilhete_do_onibus_do_ponto": BilheteDoOnibusDoPonto.comprada,
		"canivete_do_bolso_do_bar": CaniveteDoBolsoDoBar.comprada,
		"chapeu_de_palha_da_esquina": ChapeuDePalhaDaEsquina.comprada,
		"xicara_de_porcelana_do_adego": XicaraDePorcelanaDoAdego.comprada,
		"semente_da_abobora_do_quintal": SementeDaAboboraDoQuintal.comprada,
		"horario_da_lousa_do_ponto": HorarioDaLousaDoPonto.comprada,
		"xale_do_bolso_do_bar": XaleDoBolsoDoBar.comprada,
		"cesta_do_feirante_da_esquina": CestaDoFeiranteDaEsquina.comprada,
		"caixa_de_uva_do_adego": CaixaDeUvaDoAdego.comprada,
		"caroco_do_abacate_do_quintal": CarocoDoAbacateDoQuintal.comprada,
		"banco_de_rua_do_ponto": BancoDeRuaDoPonto.comprada,
		"palito_de_fosforo_do_bar": PalitoDeFosforoDoBar.comprada,
		"pesinho_da_fila_da_esquina": PesinhoDaFilaDaEsquina.comprada,
		"travesseiro_da_redinha_do_adego": TravesseiroDaRedinhaDoAdego.comprada,
		"muda_da_manga_do_quintal": MudaDaMangaDoQuintal.comprada,
		"troco_da_guicheta_do_ponto": TrocoDaGuichetaDoPonto.comprada,
		"lousinha_do_bar": LousinhaDoBar.comprada,
		"cordinha_da_fila_da_esquina": CordinhaDaFilaDaEsquina.comprada,
		"pinguela_do_adego": PinguelaDoAdego.comprada,
		"cova_da_cebola_do_quintal": CovaDaCebolaDoQuintal.comprada,
		"gaveta_do_troco_do_ponto": GavetaDoTrocoDoPonto.comprada,
		"espeto_de_churrasco_do_bar": EspetoDeChurrascoDoBar.comprada,
		"feira_da_manha_da_esquina": FeiraDaManhaDaEsquina.comprada,
		"lampiao_do_adego": LampiaoDoAdego.comprada,
		"horta_da_salsa_do_quintal": HortaDaSalsaDoQuintal.comprada,
		"lousa_do_aviso_do_ponto": LousaDoAvisoDoPonto.comprada,
		"prato_do_dia_do_bar": PratoDoDiaDoBar.comprada,
		"feira_do_domingo_da_esquina": FeiraDoDomingoDaEsquina.comprada,
		"moringa_de_cafe_do_adego": MoringaDeCafeDoAdego.comprada,
		"cova_da_cenoura_do_quintal": CovaDaCenouraDoQuintal.comprada,
		"sino_da_guicheta_do_ponto": SinoDaGuichetaDoPonto.comprada,
		"frigideira_do_bar": FrigideiraDoBar.comprada,
		"barraca_da_feira_da_esquina": BarracaDaFeiraDaEsquina.comprada,
		"barril_de_agua_do_adego": BarrilDeAguaDoAdego.comprada,
		"cova_da_rucula_do_quintal": CovaDaRuculaDoQuintal.comprada,
		"caixa_do_livro_do_ponto": CaixaDoLivroDoPonto.comprada,
		"jarrinha_de_agua_do_bar": JarrinhaDeAguaDoBar.comprada,
		"pesinho_da_feira_da_esquina": PesinhoDaFeiraDaEsquina.comprada,
		"tampa_da_moringa_do_adego": TampaDaMoringaDoAdego.comprada,
		"cova_da_beterraba_do_quintal": CovaDaBeterrabaDoQuintal.comprada,
		"caderno_da_passagem_do_ponto": CadernoDaPassagemDoPonto.comprada,
		"lousa_do_preco_do_bar": LousaDoPrecoDoBar.comprada,
		"pesinho_da_fila_do_onibus_da_esquina": PesinhoDaFilaDoOnibusDaEsquina.comprada,
		"talha_do_adego": TalhaDoAdego.comprada,
		"cova_do_coentro_do_quintal": CovaDoCoentroDoQuintal.comprada,
		"gaveta_da_guicheta_do_ponto": GavetaDaGuichetaDoPonto.comprada,
		"pano_de_prato_do_bar": PanoDePratoDoBar.comprada,
		"gamela_das_laranjas_da_esquina": GamelaDasLaranjasDaEsquina.comprada,
		"balde_do_gelo_do_bar": BaldeDoGeloDoBar.comprada,
		"cova_do_pimentao_do_quintal": CovaDoPimentaoDoQuintal.comprada,
		"plaquinha_da_linha_do_ponto": PlaquinhaDaLinhaDoPonto.comprada,
		"caneco_do_bar": CanecoDoBar.comprada,
		"tampa_da_gamela_da_esquina": TampaDaGamelaDaEsquina.comprada,
		"rodo_do_piso_do_adego": RodoDoPisoDoAdego.comprada,
		"cova_do_alface_do_quintal": CovaDoAlfaceDoQuintal.comprada,
		"banquinho_da_guicheta_do_ponto": BanquinhoDaGuichetaDoPonto.comprada,
		"paninho_do_balcao_do_bar": PaninhoDoBalcaoDoBar.comprada,
		"sacola_da_feira_da_esquina": SacolaDaFeiraDaEsquina.comprada,
		"varalzinho_do_adego": VaralzinhoDoAdego.comprada,
		"estaca_do_tomate_do_quintal": EstacaDoTomateDoQuintal.comprada,
		"toalha_da_mesa_do_ponto": ToalhaDaMesaDoPonto.comprada,
		"avental_do_balcao_do_bar": AventalDoBalcaoDoBar.comprada,
		"balanca_da_banana_da_esquina": BalancaDaBananaDaEsquina.comprada,
		"garrafa_termica_nova_do_adego": GarrafaTermicaNovaDoAdego.comprada,
		"cova_da_couve_do_quintal": CovaDaCouveDoQuintal.comprada,
		"cestinha_da_guicheta_do_ponto": CestinhaDaGuichetaDoPonto.comprada,
		"caneco_de_estanho_do_bar": CanecoDeEstanhoDoBar.comprada,
		"prato_de_borda_da_esquina": PratoDeBordaDaEsquina.comprada,
		"tampa_da_termica_do_adego": TampaDaTermicaDoAdego.comprada,
		"cova_da_cebolinha_do_quintal": CovaDaCebolinhaDoQuintal.comprada,
		"caderno_da_viagem_do_ponto": CadernoDaViagemDoPonto.comprada,
		"concha_do_caldo_do_bar": ConchaDoCaldoDoBar.comprada,
		"balanca_do_queijo_da_esquina": BalancaDoQueijoDaEsquina.comprada,
		"tampa_da_talha_do_adego": TampaDaTalhaDoAdego.comprada,
		"cova_da_mastruca_do_quintal": CovaDaMastrucaDoQuintal.comprada,
		"gaveta_da_porta_do_ponto": GavetaDaPortaDoPonto.comprada,
		"xicara_de_cafe_do_bar": XicaraDeCafeDoBar.comprada,
		"cestinha_da_feira_da_esquina": CestinhaDaFeiraDaEsquina.comprada,
		"tampa_do_barril_de_agua_do_adego": TampaDoBarrilDeAguaDoAdego.comprada,
		"cova_da_salsinha_do_quintal": CovaDaSalsinhaDoQuintal.comprada,
		"bilhete_da_linha_do_ponto": BilheteDaLinhaDoPonto.comprada,
		"panela_do_feijao_do_bar": PanelaDoFeijaoDoBar.comprada,
		"tapete_da_banca_da_esquina": TapeteDaBancaDaEsquina.comprada,
		"cuia_do_barril_do_adego": CuiaDoBarrilDoAdego.comprada,
		"cova_da_almeirao_do_quintal": CovaDaAlmeiraoDoQuintal.comprada,
		"lousinha_do_aviso_do_bar": LousinhaDoAvisoDoBar.comprada,
		"balanca_do_milho_da_esquina": BalancaDoMilhoDaEsquina.comprada,
		"tampa_da_cuia_do_adego": TampaDaCuiaDoAdego.comprada,
		"cova_da_cebola_branca_do_quintal": CovaDaCebolaBrancaDoQuintal.comprada,
		"cova_da_couve_flor_do_quintal": CovaDaCouveFlorDoQuintal.comprada,
		"moeda_da_passagem_do_ponto": MoedaDaPassagemDoPonto.comprada,
		"palhinha_da_gelada_do_bar": PalhinhaDaGeladaDoBar.comprada,
		"bancada_da_feira_da_esquina": BancadaDaFeiraDaEsquina.comprada,
		"pedra_do_filtro_do_adego": PedraDoFiltroDoAdego.comprada,
		"cova_da_abobora_do_quintal": CovaDaAboboraDoQuintal.comprada,
		"mochila_da_espera_do_ponto": MochilaDaEsperaDoPonto.comprada,
		"porta_palito_do_bar": PortaPalitoDoBar.comprada,
		"cestinha_da_banca_da_esquina": CestinhaDaBancaDaEsquina.comprada,
		"tapete_da_porta_do_adego": TapeteDaPortaDoAdego.comprada,
		"cova_da_rabanete_do_quintal": CovaDaRabaneteDoQuintal.comprada,
		"estante_da_revista_do_ponto": EstanteDaRevistaDoPonto.comprada,
		"bandejinha_de_amendoim_do_bar": BandejinhaDeAmendoimDoBar.comprada,
		"canoa_das_frutas_da_esquina": CanoaDasFrutasDaEsquina.comprada,
		"paninho_do_filtro_do_adego": PaninhoDoFiltroDoAdego.comprada,
		"cova_da_ervilha_do_quintal": CovaDaErvilhaDoQuintal.comprada,
		"moeda_da_despedida_do_ponto": MoedaDaDespedidaDoPonto.comprada,
		"casquinha_de_caju_do_bar": CasquinhaDeCajuDoBar.comprada,
		"relogio_da_fila_da_esquina": RelogioDaFilaDaEsquina.comprada,
		"xicara_do_filtro_do_adego": XicaraDoFiltroDoAdego.comprada,
		"cova_da_mostarda_do_quintal": CovaDaMostardaDoQuintal.comprada,
		"banco_da_espera_do_ponto": BancoDaEsperaDoPonto.comprada,
		"copo_dos_dedos_do_bar": CopoDosDedosDoBar.comprada,
		"gamela_das_frutas_da_esquina": GamelaDasFrutasDaEsquina.comprada,
		"tampa_do_coador_do_adego": TampaDoCoadorDoAdego.comprada,
		"cova_do_chuchu_do_quintal": CovaDoChuchuDoQuintal.comprada,
		"folheto_da_linha_do_ponto": FolhetoDaLinhaDoPonto.comprada,
		"porta_dose_do_bar": PortaDoseDoBar.comprada,
		"prego_da_banca_da_esquina": PregoDaBancaDaEsquina.comprada,
		"jarra_do_leite_do_adego": JarraDoLeiteDoAdego.comprada,
		"cova_da_pimenta_do_quintal": CovaDaPimentaDoQuintal.comprada,
		"tapete_da_linha_do_ponto": TapeteDaLinhaDoPonto.comprada,
		"casquinha_do_bolo_do_bar": CasquinhaDoBoloDoBar.comprada,
		"balcao_da_fruta_da_esquina": BalcaoDaFrutaDaEsquina.comprada,
		"pano_da_talha_do_adego": PanoDaTalhaDoAdego.comprada,
		"cova_da_cana_do_quintal": CovaDaCanaDoQuintal.comprada,
		"horario_da_porta_do_ponto": HorarioDaPortaDoPonto.comprada,
		"prateleira_do_dose_do_bar": PrateleiraDoDoseDoBar.comprada,
		"paneiro_da_esquina": PaneiroDaEsquina.comprada,
		"funil_do_leite_do_adego": FunilDoLeiteDoAdego.comprada,
		"cova_da_fava_do_quintal": CovaDaFavaDoQuintal.comprada,
		"mapa_da_linha_do_ponto": MapaDaLinhaDoPonto.comprada,
		"cumbuca_do_caldo_do_bar": CumbucaDoCaldoDoBar.comprada,
		"tabua_do_queijo_da_esquina": TabuaDoQueijoDaEsquina.comprada,
		"tapecaria_do_banco_do_adego": TapecariaDoBancoDoAdego.comprada,
		"cova_da_batata_doce_do_quintal": CovaDaBatataDoceDoQuintal.comprada,
		"troco_da_van_do_ponto": TrocoDaVanDoPonto.comprada,
		"jarra_da_gelada_do_bar": JarraDaGeladaDoBar.comprada,
		"cordinha_da_banca_da_esquina": CordinhaDaBancaDaEsquina.comprada,
		"balde_da_agua_do_adego": BaldeDaAguaDoAdego.comprada,
		"cova_do_taioba_do_quintal": CovaDoTaiobaDoQuintal.comprada,
		"cadeira_da_marca_do_ponto": CadeiraDaMarcaDoPonto.comprada,
		"pratinho_do_tira_gosto_do_bar": PratinhoDoTiraGostoDoBar.comprada,
		"feira_da_tarde_da_esquina": FeiraDaTardeDaEsquina.comprada,
		"tampa_do_balde_do_adego": TampaDoBaldeDoAdego.comprada,
		"cova_da_salsa_do_quintal": CovaDaSalsaDoQuintal.comprada,
		"lona_da_janela_do_ponto": LonaDaJanelaDoPonto.comprada,
		"lata_do_gelo_do_bar": LataDoGeloDoBar.comprada,
		"caixinha_da_moeda_da_esquina": CaixinhaDaMoedaDaEsquina.comprada,
		"paninho_do_balde_do_adego": PaninhoDoBaldeDoAdego.comprada,
		"cova_da_chicoria_do_quintal": CovaDaChicoriaDoQuintal.comprada,
		"tamborete_da_marca_do_ponto": TamboreteDaMarcaDoPonto.comprada,
		"tigela_da_sopa_do_bar": TigelaDaSopaDoBar.comprada,
		"barraca_da_sobra_da_esquina": BarracaDaSobraDaEsquina.comprada,
		"colcha_do_banco_do_adego": ColchaDoBancoDoAdego.comprada,
		"cova_da_hortela_do_quintal": CovaDaHortelaDoQuintal.comprada,
		"esteira_do_assento_do_ponto": EsteiraDoAssentoDoPonto.comprada,
		"tampa_do_caldo_do_bar": TampaDoCaldoDoBar.comprada,
		"jornal_da_banca_da_esquina": JornalDaBancaDaEsquina.comprada,
		"cortina_da_porta_do_adego": CortinaDaPortaDoAdego.comprada,
		"cova_do_bertalha_do_quintal": CovaDoBertalhaDoQuintal.comprada,
		"apito_da_linha_do_ponto": ApitoDaLinhaDoPonto.comprada,
		"colher_do_caldo_do_bar": ColherDoCaldoDoBar.comprada,
		"toldo_da_feira_da_esquina": ToldoDaFeiraDaEsquina.comprada,
		"toalha_do_banco_do_adego": ToalhaDoBancoDoAdego.comprada,
		"cova_da_couve_manteiga_do_quintal": CovaDaCouveManteigaDoQuintal.comprada,
		"lencol_do_assento_do_ponto": LencolDoAssentoDoPonto.comprada,
		"guardanapo_do_caldo_do_bar": GuardanapoDoCaldoDoBar.comprada,
		"caixa_do_jornal_da_esquina": CaixaDoJornalDaEsquina.comprada,
		"pedra_da_porta_do_adego": PedraDaPortaDoAdego.comprada,
		"cova_da_mandioca_do_quintal": CovaDaMandiocaDoQuintal.comprada,
		"sacolinha_do_marmitex_do_ponto": SacolinhaDoMarmitexDoPonto.comprada,
		"pires_do_pao_de_queijo_do_bar": PiresDoPaoDeQueijoDoBar.comprada,
		"tabua_da_fruta_da_esquina": TabuaDaFrutaDaEsquina.comprada,
		"esteira_do_banco_do_adego": EsteiraDoBancoDoAdego.comprada,
		"cova_da_batata_baroa_do_quintal": CovaDaBatataBaroaDoQuintal.comprada,
		"lista_do_recado_do_ponto": ListaDoRecadoDoPonto.comprada,
		"cesto_do_pao_do_bar": CestoDoPaoDoBar.comprada,
		"cordinha_do_toldo_da_esquina": CordinhaDoToldoDaEsquina.comprada,
		"cortina_da_janela_do_adego": CortinaDaJanelaDoAdego.comprada,
		"cova_do_milho_verde_do_quintal": CovaDoMilhoVerdeDoQuintal.comprada,
		"bilhete_da_sorte_do_ponto": BilheteDaSorteDoPonto.comprada,
		"talher_do_pao_de_queijo_do_bar": TalherDoPaoDeQueijoDoBar.comprada,
		"balanca_da_fruta_da_esquina": BalancaDaFrutaDaEsquina.comprada,
		"tapete_do_banco_do_adego": TapeteDoBancoDoAdego.comprada,
		"cova_da_abobora_cabaca_do_quintal": CovaDaAboboraCabacaDoQuintal.comprada,
		"lanche_da_metade_do_ponto": LancheDaMetadeDoPonto.comprada,
		"porta_talher_do_bar": PortaTalherDoBar.comprada,
		"lona_da_barraca_da_esquina": LonaDaBarracaDaEsquina.comprada,
		"toalha_da_varanda_do_adego": ToalhaDaVarandaDoAdego.comprada,
		"cova_do_feijao_verde_do_quintal": CovaDoFeijaoVerdeDoQuintal.comprada,
		"garrafa_da_agua_do_ponto": GarrafaDaAguaDoPonto.comprada,
		"peneira_do_pao_de_queijo_do_bar": PeneiraDoPaoDeQueijoDoBar.comprada,
		"sacola_da_fruta_da_esquina": SacolaDaFrutaDaEsquina.comprada,
		"cortina_da_varanda_do_adego": CortinaDaVarandaDoAdego.comprada,
		"cova_da_cebola_roxa_do_quintal": CovaDaCebolaRoxaDoQuintal.comprada,
		"garrafinha_do_colega_do_ponto": GarrafinhaDoColegaDoPonto.comprada,
		"garrafa_do_leite_do_bar": GarrafaDoLeiteDoBar.comprada,
		"corda_da_barraca_da_esquina": CordaDaBarracaDaEsquina.comprada,
		"funil_da_agua_do_adego": FunilDaAguaDoAdego.comprada,
		"cova_da_batata_nova_do_quintal": CovaDaBatataNovaDoQuintal.comprada,
		"bone_do_cobrador_do_ponto": BoneDoCobradorDoPonto.comprada,
		"cumbuca_do_arroz_do_bar": CumbucaDoArrozDoBar.comprada,
		"cesto_da_laranja_da_esquina": CestoDaLaranjaDaEsquina.comprada,
		"porta_da_talha_do_adego": PortaDaTalhaDoAdego.comprada,
		"cova_da_cenoura_roxa_do_quintal": CovaDaCenouraRoxaDoQuintal.comprada,
		"chave_da_van_do_ponto": ChaveDaVanDoPonto.comprada,
		"assadeira_do_bolo_do_bar": AssadeiraDoBoloDoBar.comprada,
		"lousa_da_manga_da_esquina": LousaDaMangaDaEsquina.comprada,
		"colcha_da_cadeira_do_adego": ColchaDaCadeiraDoAdego.comprada,
		"cova_da_rucula_rasteira_do_quintal": CovaDaRuculaRasteiraDoQuintal.comprada,
		"mochila_do_lanche_do_ponto": MochilaDoLancheDoPonto.comprada,
		"tabua_do_arroz_do_bar": TabuaDoArrozDoBar.comprada,
		"gamela_da_laranja_da_esquina": GamelaDaLaranjaDaEsquina.comprada,
		"toalha_da_talha_do_adego": ToalhaDaTalhaDoAdego.comprada,
		"cova_da_ervilha_nova_do_quintal": CovaDaErvilhaNovaDoQuintal.comprada,
		"cinto_da_troca_do_ponto": CintoDaTrocaDoPonto.comprada,
		"pratinho_do_bolo_do_bar": PratinhoDoBoloDoBar.comprada,
		"corda_da_manga_da_esquina": CordaDaMangaDaEsquina.comprada,
		"tapete_da_cadeira_do_adego": TapeteDaCadeiraDoAdego.comprada,
		"cova_da_serralha_nova_do_quintal": CovaDaSerralhaNovaDoQuintal.comprada,
		"garrafa_do_suco_do_ponto": GarrafaDoSucoDoPonto.comprada,
		"colher_do_arroz_do_bar": ColherDoArrozDoBar.comprada,
		"jarra_da_laranja_da_esquina": JarraDaLaranjaDaEsquina.comprada,
		"tapete_da_talha_do_adego": TapeteDaTalhaDoAdego.comprada,
		"cova_da_chicoria_nova_do_quintal": CovaDaChicoriaNovaDoQuintal.comprada,
		"lanche_da_mae_do_ponto": LancheDaMaeDoPonto.comprada,
		"tampa_da_tabua_do_bar": TampaDaTabuaDoBar.comprada,
		"papel_da_manga_da_esquina": PapelDaMangaDaEsquina.comprada,
		"cortina_da_cadeira_do_adego": CortinaDaCadeiraDoAdego.comprada,
		"cova_da_alface_nova_do_quintal": CovaDaAlfaceNovaDoQuintal.comprada,
		"sacola_da_compra_do_ponto": SacolaDaCompraDoPonto.comprada,
		"tigela_do_arroz_do_bar": TigelaDoArrozDoBar.comprada,
		"caixote_da_laranja_da_esquina": CaixoteDaLaranjaDaEsquina.comprada,
		"bandeja_do_dose_do_adego": BandejaDoDoseDoAdego.comprada,
		"cova_da_acelga_do_quintal": CovaDaAcelgaDoQuintal.comprada,
		"cartaz_da_linha_do_ponto": CartazDaLinhaDoPonto.comprada,
		"tampa_da_gelada_do_bar": TampaDaGeladaDoBar.comprada,
		"pencada_da_banana_da_esquina": PencadaDaBananaDaEsquina.comprada,
		"copo_do_dose_do_adego": CopoDoDoseDoAdego.comprada,
		"cova_da_beterraba_nova_do_quintal": CovaDaBeterrabaNovaDoQuintal.comprada,
		"carteira_do_passageiro_do_ponto": CarteiraDoPassageiroDoPonto.comprada,
		"tigela_do_feijao_do_bar": TigelaDoFeijaoDoBar.comprada,
		"caixote_da_maca_da_esquina": CaixoteDaMacaDaEsquina.comprada,
		"toalha_do_dose_do_adego": ToalhaDoDoseDoAdego.comprada,
		"cova_da_rabanete_nova_do_quintal": CovaDaRabaneteNovaDoQuintal.comprada,
		"troco_da_passagem_do_ponto": TrocoDaPassagemDoPonto.comprada,
		"colher_do_feijao_do_bar": ColherDoFeijaoDoBar.comprada,
		"peso_da_balanca_da_esquina": PesoDaBalancaDaEsquina.comprada,
		"rolha_da_talha_do_adego": RolhaDaTalhaDoAdego.comprada,
		"cova_da_cebola_nova_do_quintal": CovaDaCebolaNovaDoQuintal.comprada,
		"chapeu_da_fila_do_ponto": ChapeuDaFilaDoPonto.comprada,
		"tampa_do_feijao_do_bar": TampaDoFeijaoDoBar.comprada,
		"caixote_da_uva_da_esquina": CaixoteDaUvaDaEsquina.comprada,
		"paninho_da_talha_do_adego": PaninhoDaTalhaDoAdego.comprada,
		"cova_da_cenoura_nova_do_quintal": CovaDaCenouraNovaDoQuintal.comprada,
		"botao_da_passagem_do_ponto": BotaoDaPassagemDoPonto.comprada,
		"guardanapo_do_arroz_do_bar": GuardanapoDoArrozDoBar.comprada,
		"prateleira_da_fruta_da_esquina": PrateleiraDaFrutaDaEsquina.comprada,
		"cordinha_do_dose_do_adego": CordinhaDoDoseDoAdego.comprada,
		"cova_da_couve_nova_do_quintal": CovaDaCouveNovaDoQuintal.comprada,
		"luva_do_cobrador_do_ponto": LuvaDoCobradorDoPonto.comprada,
		"espetinho_do_caldo_do_bar": EspetinhoDoCaldoDoBar.comprada,
		"caixote_da_manga_da_esquina": CaixoteDaMangaDaEsquina.comprada,
		"funil_da_talha_do_adego": FunilDaTalhaDoAdego.comprada,
		"cova_da_salsinha_nova_do_quintal": CovaDaSalsinhaNovaDoQuintal.comprada,
		"apito_do_motorista_do_ponto": ApitoDoMotoristaDoPonto.comprada,
		"portinha_do_dose_do_bar": PortinhaDoDoseDoBar.comprada,
		"cesta_da_uva_da_esquina": CestaDaUvaDaEsquina.comprada,
		"xicara_da_talha_do_adego": XicaraDaTalhaDoAdego.comprada,
		"cova_do_pepino_do_quintal": CovaDoPepinoDoQuintal.comprada,
		"cinto_do_passageiro_do_ponto": CintoDoPassageiroDoPonto.comprada,
		"cumbuca_do_feijao_do_bar": CumbucaDoFeijaoDoBar.comprada,
		"caixote_do_abacate_da_esquina": CaixoteDoAbacateDaEsquina.comprada,
		"paninho_do_dose_do_adego": PaninhoDoDoseDoAdego.comprada,
		"cova_da_mandioca_nova_do_quintal": CovaDaMandiocaNovaDoQuintal.comprada,
		"horario_da_guicheta_do_ponto": HorarioDaGuichetaDoPonto.comprada,
		"tabua_do_caldo_do_bar": TabuaDoCaldoDoBar.comprada,
		"prato_da_banana_da_esquina": PratoDaBananaDaEsquina.comprada,
		"colcha_do_dose_do_adego": ColchaDoDoseDoAdego.comprada,
		"cova_da_abobora_nova_do_quintal": CovaDaAboboraNovaDoQuintal.comprada,
		"chaveiro_da_linha_do_ponto": ChaveiroDaLinhaDoPonto.comprada,
		"tigela_do_pao_do_bar": TigelaDoPaoDoBar.comprada,
		"caixote_do_mamao_da_esquina": CaixoteDoMamaoDaEsquina.comprada,
		"rolha_do_dose_do_adego": RolhaDoDoseDoAdego.comprada,
		"cova_da_pimenta_nova_do_quintal": CovaDaPimentaNovaDoQuintal.comprada,
		"lousa_da_guicheta_do_ponto": LousaDaGuichetaDoPonto.comprada,
		"copo_do_caldo_do_bar": CopoDoCaldoDoBar.comprada,
		"bancada_da_fruta_da_esquina": BancadaDaFrutaDaEsquina.comprada,
		"toalha_da_cadeira_do_adego": ToalhaDaCadeiraDoAdego.comprada,
		"cova_da_fava_nova_do_quintal": CovaDaFavaNovaDoQuintal.comprada,
		"pochete_do_cobrador_do_ponto": PocheteDoCobradorDoPonto.comprada,
		"tigela_do_caldo_do_bar": TigelaDoCaldoDoBar.comprada,
		"caixote_da_carambola_da_esquina": CaixoteDaCarambolaDaEsquina.comprada,
		"cortina_do_dose_do_adego": CortinaDoDoseDoAdego.comprada,
		"cova_da_rucula_nova_do_quintal": CovaDaRuculaNovaDoQuintal.comprada,
		"assento_da_linha_do_ponto": AssentoDaLinhaDoPonto.comprada,
		"guardanapo_do_dose_do_bar": GuardanapoDoDoseDoBar.comprada,
		"peso_do_toldo_da_esquina": PesoDoToldoDaEsquina.comprada,
		"pratinho_do_dose_do_adego": PratinhoDoDoseDoAdego.comprada,
		"cova_da_serralha_do_quintal": CovaDaSerralhaDoQuintal.comprada,
		"banqueta_da_espera_do_ponto": BanquetaDaEsperaDoPonto.comprada,
		"tampa_do_arroz_do_bar": TampaDoArrozDoBar.comprada,
		"caixote_da_bergamota_da_esquina": CaixoteDaBergamotaDaEsquina.comprada,
		"funil_do_dose_do_adego": FunilDoDoseDoAdego.comprada,
		"cova_da_mastruca_nova_do_quintal": CovaDaMastrucaNovaDoQuintal.comprada,
		"moeda_do_cobrador_do_ponto": MoedaDoCobradorDoPonto.comprada,
		"bandejinha_do_tira_gosto_do_bar": BandejinhaDoTiraGostoDoBar.comprada,
		"cesta_do_abacate_da_esquina": CestaDoAbacateDaEsquina.comprada,
		"toalha_do_barril_do_adego": ToalhaDoBarrilDoAdego.comprada,
		"cova_do_coentro_novo_do_quintal": CovaDoCoentroNovoDoQuintal.comprada,
		"tapetinho_do_banco_do_ponto": TapetinhoDoBancoDoPonto.comprada,
		"tigela_do_tira_gosto_do_bar": TigelaDoTiraGostoDoBar.comprada,
		"caixote_da_jabuticaba_da_esquina": CaixoteDaJabuticabaDaEsquina.comprada,
		"paninho_do_barril_do_adego": PaninhoDoBarrilDoAdego.comprada,
		"cova_da_mostarda_nova_do_quintal": CovaDaMostardaNovaDoQuintal.comprada,
		"chave_do_onibus_do_ponto": ChaveDoOnibusDoPonto.comprada,
		"prato_do_caldo_do_bar": PratoDoCaldoDoBar.comprada,
		"bandejinha_da_banana_da_esquina": BandejinhaDaBananaDaEsquina.comprada,
		"cumbuca_do_dose_do_adego": CumbucaDoDoseDoAdego.comprada,
		"cova_da_hortela_nova_do_quintal": CovaDaHortelaNovaDoQuintal.comprada,
		"clipe_do_dinheiro_do_ponto": ClipeDoDinheiroDoPonto.comprada,
		"tampa_do_tira_gosto_do_bar": TampaDoTiraGostoDoBar.comprada,
		"caixote_do_pessego_da_esquina": CaixoteDoPessegoDaEsquina.comprada,
		"tampa_do_dose_do_adego": TampaDoDoseDoAdego.comprada,
		"cova_da_batata_doce_nova_do_quintal": CovaDaBatataDoceNovaDoQuintal.comprada,
		"pedacinho_do_banco_do_ponto": PedacinhoDoBancoDoPonto.comprada,
		"colher_do_tira_gosto_do_bar": ColherDoTiraGostoDoBar.comprada,
		"cesta_da_bergamota_da_esquina": CestaDaBergamotaDaEsquina.comprada,
		"rolha_do_barril_do_adego": RolhaDoBarrilDoAdego.comprada,
		"cova_do_nabo_do_quintal": CovaDoNaboDoQuintal.comprada,
		"garrafinha_da_sede_do_ponto": GarrafinhaDaSedeDoPonto.comprada,
		"cumbuca_do_tira_gosto_do_bar": CumbucaDoTiraGostoDoBar.comprada,
		"caixote_da_jaca_da_esquina": CaixoteDaJacaDaEsquina.comprada,
		"paninho_do_garrafao_do_adego": PaninhoDoGarrafaoDoAdego.comprada,
		"cova_da_almeirao_nova_do_quintal": CovaDaAlmeiraoNovaDoQuintal.comprada,
		"carrinho_de_lanche_do_ponto": CarrinhoDeLancheDoPonto.comprada,
		"portinha_do_caldo_do_bar": PortinhaDoCaldoDoBar.comprada,
		"prato_da_carambola_da_esquina": PratoDaCarambolaDaEsquina.comprada,
		"funil_do_barril_do_adego": FunilDoBarrilDoAdego.comprada,
		"cova_da_acelga_nova_do_quintal": CovaDaAcelgaNovaDoQuintal.comprada,
		"apito_da_guicheta_do_ponto": ApitoDaGuichetaDoPonto.comprada,
		"tigela_do_dia_do_bar": TigelaDoDiaDoBar.comprada,
		"caixote_da_pera_da_esquina": CaixoteDaPeraDaEsquina.comprada,
		"cortina_da_talha_do_adego": CortinaDaTalhaDoAdego.comprada,
		"cova_do_rabanete_roxo_do_quintal": CovaDoRabaneteRoxoDoQuintal.comprada,
		"banquinho_da_janela_do_ponto": BanquinhoDaJanelaDoPonto.comprada,
		"espeto_do_caldo_do_bar": EspetoDoCaldoDoBar.comprada,
		"cesta_da_fruta_da_esquina": CestaDaFrutaDaEsquina.comprada,
		"tampa_do_garrafao_do_adego": TampaDoGarrafaoDoAdego.comprada,
		"cova_do_pimentao_novo_do_quintal": CovaDoPimentaoNovoDoQuintal.comprada,
		"caixinha_do_bilhete_do_ponto": CaixinhaDoBilheteDoPonto.comprada,
		"cumbuca_do_dia_do_bar": CumbucaDoDiaDoBar.comprada,
		"caixote_do_abacaxi_da_esquina": CaixoteDoAbacaxiDaEsquina.comprada,
		"paninho_do_barril_novo_do_adego": PaninhoDoBarrilNovoDoAdego.comprada,
		"cova_da_mandioca_roxa_do_quintal": CovaDaMandiocaRoxaDoQuintal.comprada,
		"moeda_da_guicheta_do_ponto": MoedaDaGuichetaDoPonto.comprada,
		"tampa_do_dia_do_bar": TampaDoDiaDoBar.comprada,
		"bandejinha_da_manga_da_esquina": BandejinhaDaMangaDaEsquina.comprada,
		"rolha_do_garrafao_do_adego": RolhaDoGarrafaoDoAdego.comprada,
		"cova_da_alface_roxa_do_quintal": CovaDaAlfaceRoxaDoQuintal.comprada,
		"gaveta_do_bilhete_do_ponto": GavetaDoBilheteDoPonto.comprada,
		"colher_do_dia_do_bar": ColherDoDiaDoBar.comprada,
		"caixote_do_figo_da_esquina": CaixoteDoFigoDaEsquina.comprada,
		"cortina_do_barril_do_adego": CortinaDoBarrilDoAdego.comprada,
		"cova_da_ervilha_roxa_do_quintal": CovaDaErvilhaRoxaDoQuintal.comprada,
		"banqueta_da_guicheta_do_ponto": BanquetaDaGuichetaDoPonto.comprada,
		"portinha_do_tira_gosto_do_bar": PortinhaDoTiraGostoDoBar.comprada,
		"cesta_da_manga_da_esquina": CestaDaMangaDaEsquina.comprada,
		"funil_do_garrafao_do_adego": FunilDoGarrafaoDoAdego.comprada,
		"cova_da_serralha_roxa_do_quintal": CovaDaSerralhaRoxaDoQuintal.comprada,
		"lixeira_da_guicheta_do_ponto": LixeiraDaGuichetaDoPonto.comprada,
		"peneira_do_caldo_do_bar": PeneiraDoCaldoDoBar.comprada,
		"cesto_do_figo_da_esquina": CestoDoFigoDaEsquina.comprada,
		"bica_do_barril_do_adego": BicaDoBarrilDoAdego.comprada,
		"cova_da_taioba_do_quintal": CovaDaTaiobaDoQuintal.comprada,
		"trava_da_gaveta_do_ponto": TravaDaGavetaDoPonto.comprada,
		"suporte_do_dose_do_bar": SuporteDoDoseDoBar.comprada,
		"peso_da_toalha_da_esquina": PesoDaToalhaDaEsquina.comprada,
		"alca_da_cuia_do_adego": AlcaDaCuiaDoAdego.comprada,
		"cova_da_beldroega_do_quintal": CovaDaBeldroegaDoQuintal.comprada,
		"porta_da_guicheta_do_ponto": PortaDaGuichetaDoPonto.comprada,
		"pote_do_caldo_do_bar": PoteDoCaldoDoBar.comprada,
		"mesa_do_figo_da_esquina": MesaDoFigoDaEsquina.comprada,
		"etiqueta_do_barril_do_adego": EtiquetaDoBarrilDoAdego.comprada,
		"cova_do_maxixe_do_quintal": CovaDoMaxixeDoQuintal.comprada,
		"copo_da_guicheta_do_ponto": CopoDaGuichetaDoPonto.comprada,
		"pires_do_caldo_do_bar": PiresDoCaldoDoBar.comprada,
		"papel_do_figo_da_esquina": PapelDoFigoDaEsquina.comprada,
		"rolinho_da_cuia_do_adego": RolinhoDaCuiaDoAdego.comprada,
		"cova_da_pupunha_do_quintal": CovaDaPupunhaDoQuintal.comprada,
		"antena_da_guicheta_do_ponto": AntenaDaGuichetaDoPonto.comprada,
		"colherinho_do_caldo_do_bar": ColherinhoDoCaldoDoBar.comprada,
		"pratinho_do_figo_da_esquina": PratinhoDoFigoDaEsquina.comprada,
		"boquilha_do_barril_do_adego": BoquilhaDoBarrilDoAdego.comprada,
		"cova_do_tamarindo_do_quintal": CovaDoTamarindoDoQuintal.comprada,
		"escaninho_da_guicheta_do_ponto": EscaninhoDaGuichetaDoPonto.comprada,
		"tigelinha_do_caldo_do_bar": TigelinhaDoCaldoDoBar.comprada,
		"feirinha_do_figo_da_esquina": FeirinhaDoFigoDaEsquina.comprada,
		"aro_do_barril_do_adego": AroDoBarrilDoAdego.comprada,
		"cova_da_jaca_nova_do_quintal": CovaDaJacaNovaDoQuintal.comprada,
		"cobertura_da_guicheta_do_ponto": CoberturaDaGuichetaDoPonto.comprada,
		"canelinha_do_caldo_do_bar": CanelinhaDoCaldoDoBar.comprada,
		"bandeja_do_figo_da_esquina": BandejaDoFigoDaEsquina.comprada,
		"papelao_do_barril_do_adego": PapelaoDoBarrilDoAdego.comprada,
		"cova_da_graviola_do_quintal": CovaDaGraviolaDoQuintal.comprada,
		"abridor_da_guicheta_do_ponto": AbridorDaGuichetaDoPonto.comprada,
		"panelinha_do_caldo_do_bar": PanelinhaDoCaldoDoBar.comprada,
		"gancho_do_figo_da_esquina": GanchoDoFigoDaEsquina.comprada,
		"torneirinha_do_barril_do_adego": TorneirinhaDoBarrilDoAdego.comprada,
		"cova_do_caqui_do_quintal": CovaDoCaquiDoQuintal.comprada,
		"vara_da_guicheta_do_ponto": VaraDaGuichetaDoPonto.comprada,
		"molho_do_caldo_do_bar": MolhoDoCaldoDoBar.comprada,
		"cumbuquinha_do_figo_da_esquina": CumbuquinhaDoFigoDaEsquina.comprada,
		"tampinha_do_barril_do_adego": TampinhaDoBarrilDoAdego.comprada,
		"cova_da_ameixa_do_quintal": CovaDaAmeixaDoQuintal.comprada,
		"moldura_da_guicheta_do_ponto": MolduraDaGuichetaDoPonto.comprada,
		"pratinho_do_caldo_do_bar": PratinhoDoCaldoDoBar.comprada,
		"varalzinho_do_figo_da_esquina": VaralzinhoDoFigoDaEsquina.comprada,
		"mesa_do_barril_do_adego": MesaDoBarrilDoAdego.comprada,
		"cova_da_pitanga_do_quintal": CovaDaPitangaDoQuintal.comprada,
		"jarra_da_guicheta_do_ponto": JarraDaGuichetaDoPonto.comprada,
		"cebolinha_do_caldo_do_bar": CebolinhaDoCaldoDoBar.comprada,
		"cestinha_do_figo_da_esquina": CestinhaDoFigoDaEsquina.comprada,
		"banqueta_do_barril_do_adego": BanquetaDoBarrilDoAdego.comprada,
		"cova_da_goiaba_do_quintal": CovaDaGoiabaDoQuintal.comprada,
		"ventilador_da_guicheta_do_ponto": VentiladorDaGuichetaDoPonto.comprada,
		"pimentinha_do_caldo_do_bar": PimentinhaDoCaldoDoBar.comprada,
		"gamela_do_figo_da_esquina": GamelaDoFigoDaEsquina.comprada,
		"poncheira_do_barril_do_adego": PoncheiraDoBarrilDoAdego.comprada,
		"cova_da_framboesa_do_quintal": CovaDaFramboesaDoQuintal.comprada,
		"refletor_da_guicheta_do_ponto": RefletorDaGuichetaDoPonto.comprada,
		"alho_do_caldo_do_bar": AlhoDoCaldoDoBar.comprada,
		"tabuinha_do_figo_da_esquina": TabuinhaDoFigoDaEsquina.comprada,
		"cuba_do_barril_do_adego": CubaDoBarrilDoAdego.comprada,
		"cova_da_amora_do_quintal": CovaDaAmoraDoQuintal.comprada,
		"quadradinho_da_guicheta_do_ponto": QuadradinhoDaGuichetaDoPonto.comprada,
		"louro_do_caldo_do_bar": LouroDoCaldoDoBar.comprada,
		"toalhinha_do_figo_da_esquina": ToalhinhaDoFigoDaEsquina.comprada,
		"trempes_do_barril_do_adego": TrempesDoBarrilDoAdego.comprada,
		"cova_da_cereja_do_quintal": CovaDaCerejaDoQuintal.comprada,
		"suporte_da_guicheta_do_ponto": SuporteDaGuichetaDoPonto.comprada,
		"sache_do_caldo_do_bar": SacheDoCaldoDoBar.comprada,
		"medida_do_figo_da_esquina": MedidaDoFigoDaEsquina.comprada,
		"anel_do_barril_do_adego": AnelDoBarrilDoAdego.comprada,
		"cova_do_limao_do_quintal": CovaDoLimaoDoQuintal.comprada,
		"paleta_da_guicheta_do_ponto": PaletaDaGuichetaDoPonto.comprada,
		"coador_do_caldo_do_bar": CoadorDoCaldoDoBar.comprada,
		"gaveta_do_figo_da_esquina": GavetaDoFigoDaEsquina.comprada,
		"grelha_do_barril_do_adego": GrelhaDoBarrilDoAdego.comprada,
		"cova_da_pinha_do_quintal": CovaDaPinhaDoQuintal.comprada,
		"travessa_da_guicheta_do_ponto": TravessaDaGuichetaDoPonto.comprada,
		"sal_do_caldo_do_bar": SalDoCaldoDoBar.comprada,
		"escorredor_do_figo_da_esquina": EscorredorDoFigoDaEsquina.comprada,
		"paleta_do_barril_do_adego": PaletaDoBarrilDoAdego.comprada,
		"cova_da_mexerica_do_quintal": CovaDaMexericaDoQuintal.comprada,
		"brinco_da_guicheta_do_ponto": BrincoDaGuichetaDoPonto.comprada,
		"manteiga_do_caldo_do_bar": ManteigaDoCaldoDoBar.comprada,
		"saco_do_figo_da_esquina": SacoDoFigoDaEsquina.comprada,
		"chapa_do_barril_do_adego": ChapaDoBarrilDoAdego.comprada,
		"cova_do_tomate_roxo_do_quintal": CovaDoTomateRoxoDoQuintal.comprada,
		"retrato_da_guicheta_do_ponto": RetratoDaGuichetaDoPonto.comprada,
		"vinagre_do_caldo_do_bar": VinagreDoCaldoDoBar.comprada,
		"pauzinho_do_figo_da_esquina": PauzinhoDoFigoDaEsquina.comprada,
		"mangueira_do_barril_do_adego": MangueiraDoBarrilDoAdego.comprada,
		"cova_do_cacau_do_quintal": CovaDoCacauDoQuintal.comprada,
		"chinelo_da_guicheta_do_ponto": ChineloDaGuichetaDoPonto.comprada,
		"colorau_do_caldo_do_bar": ColorauDoCaldoDoBar.comprada,
		"forquilha_do_figo_da_esquina": ForquilhaDoFigoDaEsquina.comprada,
		"casco_do_barril_do_adego": CascoDoBarrilDoAdego.comprada,
		"cova_da_banana_nano_do_quintal": CovaDaBananaNanoDoQuintal.comprada,
		"fosforo_da_guicheta_do_ponto": FosforoDaGuichetaDoPonto.comprada,
		"pinga_do_caldo_do_bar": PingaDoCaldoDoBar.comprada,
		"colcha_do_figo_da_esquina": ColchaDoFigoDaEsquina.comprada,
		"rolinho_do_barril_do_adego": RolinhoDoBarrilDoAdego.comprada,
		"cova_da_melancia_do_quintal": CovaDaMelanciaDoQuintal.comprada,
		"rede_da_guicheta_do_ponto": RedeDaGuichetaDoPonto.comprada,
		"pimenta_do_reino_do_caldo_do_bar": PimentaDoReinoDoCaldoDoBar.comprada,
		"lona_do_figo_da_esquina": LonaDoFigoDaEsquina.comprada,
		"tampa_da_poncheira_do_adego": TampaDaPoncheiraDoAdego.comprada,
		"cova_da_pimenta_verde_do_quintal": CovaDaPimentaVerdeDoQuintal.comprada,
		"parafuso_da_guicheta_do_ponto": ParafusoDaGuichetaDoPonto.comprada,
		"queijo_do_caldo_do_bar": QueijoDoCaldoDoBar.comprada,
		"esteira_do_figo_da_esquina": EsteiraDoFigoDaEsquina.comprada,
		"bica_da_poncheira_do_adego": BicaDaPoncheiraDoAdego.comprada,
		"cova_da_melao_do_quintal": CovaDaMelaoDoQuintal.comprada,
		"alavanca_da_guicheta_do_ponto": AlavancaDaGuichetaDoPonto.comprada,
		"torresmo_do_caldo_do_bar": TorresmoDoCaldoDoBar.comprada,
		"balcao_do_figo_da_esquina": BalcaoDoFigoDaEsquina.comprada,
		"bica_do_garrafao_do_adego": BicaDoGarrafaoDoAdego.comprada,
		"cova_da_jabuticaba_do_quintal": CovaDaJabuticabaDoQuintal.comprada,
		"dobradica_da_guicheta_do_ponto": DobradicaDaGuichetaDoPonto.comprada,
		"cebola_do_caldo_do_bar": CebolaDoCaldoDoBar.comprada,
		"caixa_do_figo_da_esquina": CaixaDoFigoDaEsquina.comprada,
		"torneira_do_garrafao_do_adego": TorneiraDoGarrafaoDoAdego.comprada,
		"cova_do_pessego_do_quintal": CovaDoPessegoDoQuintal.comprada,
		"mola_da_guicheta_do_ponto": MolaDaGuichetaDoPonto.comprada,
		"cevada_do_caldo_do_bar": CevadaDoCaldoDoBar.comprada,
		"prateleira_do_figo_da_esquina": PrateleiraDoFigoDaEsquina.comprada,
		"alca_do_garrafao_do_adego": AlcaDoGarrafaoDoAdego.comprada,
		"cova_da_acerola_do_quintal": CovaDaAcerolaDoQuintal.comprada,
		"trinco_da_guicheta_do_ponto": TrincoDaGuichetaDoPonto.comprada,
		"aipim_do_caldo_do_bar": AipimDoCaldoDoBar.comprada,
		"cofo_do_figo_da_esquina": CofoDoFigoDaEsquina.comprada,
		"rolho_do_garrafao_do_adego": RolhoDoGarrafaoDoAdego.comprada,
		"cova_da_carambola_do_quintal": CovaDaCarambolaDoQuintal.comprada,
		"trilho_da_guicheta_do_ponto": TrilhoDaGuichetaDoPonto.comprada,
		"bacon_do_caldo_do_bar": BaconDoCaldoDoBar.comprada,
		"aro_do_figo_da_esquina": AroDoFigoDaEsquina.comprada,
		"pezinho_do_garrafao_do_adego": PezinhoDoGarrafaoDoAdego.comprada,
		"cova_da_pitaya_do_quintal": CovaDaPitayaDoQuintal.comprada,
		"fecho_da_guicheta_do_ponto": FechoDaGuichetaDoPonto.comprada,
		"salsa_do_caldo_do_bar": SalsaDoCaldoDoBar.comprada,
		"fundo_do_figo_da_esquina": FundoDoFigoDaEsquina.comprada,
		"bocal_do_garrafao_do_adego": BocalDoGarrafaoDoAdego.comprada,
		"cova_do_damasco_do_quintal": CovaDoDamascoDoQuintal.comprada,
		"aba_da_guicheta_do_ponto": AbaDaGuichetaDoPonto.comprada,
		"alecrim_do_caldo_do_bar": AlecrimDoCaldoDoBar.comprada,
		"grade_do_figo_da_esquina": GradeDoFigoDaEsquina.comprada,
		"cinta_do_garrafao_do_adego": CintaDoGarrafaoDoAdego.comprada,
		"cova_da_nespera_do_quintal": CovaDaNesperaDoQuintal.comprada,
		"viseira_da_guicheta_do_ponto": ViseiraDaGuichetaDoPonto.comprada,
		"hortela_do_caldo_do_bar": HortelaDoCaldoDoBar.comprada,
		"taleiga_do_figo_da_esquina": TaleigaDoFigoDaEsquina.comprada,
		"ombro_do_garrafao_do_adego": OmbroDoGarrafaoDoAdego.comprada,
		"cova_do_licuri_do_quintal": CovaDoLicuriDoQuintal.comprada,
		"aro_da_guicheta_do_ponto": AroDaGuichetaDoPonto.comprada,
		"canela_do_caldo_do_bar": CanelaDoCaldoDoBar.comprada,
		"lastro_do_figo_da_esquina": LastroDoFigoDaEsquina.comprada,
		"pescoco_do_garrafao_do_adego": PescocoDoGarrafaoDoAdego.comprada,
		"cova_da_guabiroba_do_quintal": CovaDaGuabirobaDoQuintal.comprada,
		"porca_da_guicheta_do_ponto": PorcaDaGuichetaDoPonto.comprada,
		"azeite_do_caldo_do_bar": AzeiteDoCaldoDoBar.comprada,
		"balaio_do_figo_da_esquina": BalaioDoFigoDaEsquina.comprada,
		"asa_do_garrafao_do_adego": AsaDoGarrafaoDoAdego.comprada,
		"cova_da_araca_do_quintal": CovaDaAracaDoQuintal.comprada,
		"rebite_da_guicheta_do_ponto": RebiteDaGuichetaDoPonto.comprada,
		"nabo_do_caldo_do_bar": NaboDoCaldoDoBar.comprada,
		"travessa_do_figo_da_esquina": TravessaDoFigoDaEsquina.comprada,
		"bojo_do_garrafao_do_adego": BojoDoGarrafaoDoAdego.comprada,
		"cova_da_bacaba_do_quintal": CovaDaBacabaDoQuintal.comprada,
		"arruela_da_guicheta_do_ponto": ArruelaDaGuichetaDoPonto.comprada,
		"pao_do_caldo_do_bar": PaoDoCaldoDoBar.comprada,
		"jirau_do_figo_da_esquina": JirauDoFigoDaEsquina.comprada,
		"fundo_do_garrafao_do_adego": FundoDoGarrafaoDoAdego.comprada,
		"cova_do_abacaxi_do_quintal": CovaDoAbacaxiDoQuintal.comprada,
		"freio_da_guicheta_do_ponto": FreioDaGuichetaDoPonto.comprada,
		"cheiro_verde_do_caldo_do_bar": CheiroVerdeDoCaldoDoBar.comprada,
		"tenda_do_figo_da_esquina": TendaDoFigoDaEsquina.comprada,
		"rotulo_do_garrafao_do_adego": RotuloDoGarrafaoDoAdego.comprada,
		"cova_do_pequi_do_quintal": CovaDoPequiDoQuintal.comprada,
		"pino_da_guicheta_do_ponto": PinoDaGuichetaDoPonto.comprada,
		"limao_do_caldo_do_bar": LimaoDoCaldoDoBar.comprada,
		"suporte_do_figo_da_esquina": SuporteDoFigoDaEsquina.comprada,
		"enfeite_do_garrafao_do_adego": EnfeiteDoGarrafaoDoAdego.comprada,
		"cova_da_jamelao_do_quintal": CovaDaJamelaoDoQuintal.comprada,
		"etiqueta_da_guicheta_do_ponto": EtiquetaDaGuichetaDoPonto.comprada,
		"batata_do_caldo_do_bar": BatataDoCaldoDoBar.comprada,
		"forro_do_figo_da_esquina": ForroDoFigoDaEsquina.comprada,
		"base_do_garrafao_do_adego": BaseDoGarrafaoDoAdego.comprada,
		"cova_da_grumixama_do_quintal": CovaDaGrumixamaDoQuintal.comprada,
		"manopla_da_guicheta_do_ponto": ManoplaDaGuichetaDoPonto.comprada,
		"cenoura_do_caldo_do_bar": CenouraDoCaldoDoBar.comprada,
		"tarimba_do_figo_da_esquina": TarimbaDoFigoDaEsquina.comprada,
		"vime_do_garrafao_do_adego": VimeDoGarrafaoDoAdego.comprada,
		"cova_da_sapucaia_do_quintal": CovaDaSapucaiaDoQuintal.comprada,
		"peitoril_da_guicheta_do_ponto": PeitorilDaGuichetaDoPonto.comprada,
		"chuchu_do_caldo_do_bar": ChuchuDoCaldoDoBar.comprada,
		"calha_do_figo_da_esquina": CalhaDoFigoDaEsquina.comprada,
		"cesto_do_garrafao_do_adego": CestoDoGarrafaoDoAdego.comprada,
		"cova_da_cagaita_do_quintal": CovaDaCagaitaDoQuintal.comprada,
		"bisagra_da_guicheta_do_ponto": BisagraDaGuichetaDoPonto.comprada,
		"mandioca_do_caldo_do_bar": MandiocaDoCaldoDoBar.comprada,
		"cangalha_do_figo_da_esquina": CangalhaDoFigoDaEsquina.comprada,
		"gancho_do_garrafao_do_adego": GanchoDoGarrafaoDoAdego.comprada,
		"cova_do_murici_do_quintal": CovaDoMuriciDoQuintal.comprada,
		"tampa_da_guicheta_do_ponto": TampaDaGuichetaDoPonto.comprada,
		"ervilha_do_caldo_do_bar": ErvilhaDoCaldoDoBar.comprada,
		"fachada_do_figo_da_esquina": FachadaDoFigoDaEsquina.comprada,
		"pipa_do_garrafao_do_adego": PipaDoGarrafaoDoAdego.comprada,
		"cova_do_umbu_do_quintal": CovaDoUmbuDoQuintal.comprada,
		"botao_da_guicheta_do_ponto": BotaoDaGuichetaDoPonto.comprada,
		"pimenta_do_caldo_do_bar": PimentaDoCaldoDoBar.comprada,
		"folha_do_figo_da_esquina": FolhaDoFigoDaEsquina.comprada,
		"bucha_do_garrafao_do_adego": BuchaDoGarrafaoDoAdego.comprada,
		"cova_do_butia_do_quintal": CovaDoButiaDoQuintal.comprada,
		"correia_da_guicheta_do_ponto": CorreiaDaGuichetaDoPonto.comprada,
		"salsicha_do_caldo_do_bar": SalsichaDoCaldoDoBar.comprada,
		"rama_do_figo_da_esquina": RamaDoFigoDaEsquina.comprada,
		"vedante_do_garrafao_do_adego": VedanteDoGarrafaoDoAdego.comprada,
		"cova_do_caju_do_quintal": CovaDoCajuDoQuintal.comprada,
		"cadeado_da_guicheta_do_ponto": CadeadoDaGuichetaDoPonto.comprada,
		"linguica_do_caldo_do_bar": LinguicaDoCaldoDoBar.comprada,
		"galho_do_figo_da_esquina": GalhoDoFigoDaEsquina.comprada,
		"gargalo_do_garrafao_do_adego": GargaloDoGarrafaoDoAdego.comprada,
		"cova_do_mamao_do_quintal": CovaDoMamaoDoQuintal.comprada,
		"corrente_da_guicheta_do_ponto": CorrenteDaGuichetaDoPonto.comprada,
		"milho_do_caldo_do_bar": MilhoDoCaldoDoBar.comprada,
		"fruto_do_figo_da_esquina": FrutoDoFigoDaEsquina.comprada,
		"selo_do_garrafao_do_adego": SeloDoGarrafaoDoAdego.comprada,
		"cova_do_seriguela_do_quintal": CovaDoSeriguelaDoQuintal.comprada,
		"casaco_no_gancho_do_ponto": CasacoNoGanchoDoPonto.comprada,
		"casco_de_coco_do_bar": CascoDeCocoDoBar.comprada,
		"fita_de_sinalizacao_da_esquina": FitaDeSinalizacaoDaEsquina.comprada,
		"melaco_da_adega": MelacoDaAdega.comprada,
		"chapeu_de_palha_do_quintal": ChapeuDePalhaDoQuintal.comprada,
		"estante_de_barris_da_adega": EstanteDeBarrisDaAdega.comprada,
		"floreira_da_calcada_da_esquina": FloreiraDaCalcadaDaEsquina.comprada,
		"garrafa_de_gasoso_do_bar": GarrafaDeGasosoDoBar.comprada,
		"quadro_de_avisos_do_ponto": QuadroDeAvisosDoPonto.comprada,
		"cerca_de_bambu_do_quintal": CercaDeBambuDoQuintal.comprada,
		"bota_de_couro_da_adega": BotaDeCouroDaAdega.comprada,
		"banco_de_jardim_da_esquina": BancoDeJardimDaEsquina.comprada,
		"luminaria_do_balcao": LuminariaDoBalcao.comprada,
		"porta_trelica_do_ponto": PortaTrelicaDoPonto.comprada,
		"redinha_do_quintal": RedinhaDoQuintal.comprada,
		"balcao_do_quintal": BalcaoDoQuintal.comprada,
		"torneira_da_sede": TorneiraDaSede.comprada,
		"bebedouro_da_sede": BebedouroDaSede.comprada,
		"cantil_da_sede": CantilDaSede.comprada,
		"jarra_da_sede": JarraDaSede.comprada,
		"geladeira_da_sede": GeladeiraDaSede.comprada,
		"copo_da_sede": CopoDaSede.comprada,
		"toalha_da_sede": ToalhaDaSede.comprada,
		"cardapio_da_sede": CardapioDaSede.comprada,
		"balcao_da_sede": BalcaoDaSede.comprada,
		"lapiseira_do_boletim": LapiseiraDoBoletim.comprada,
		"grafite_do_boletim": GrafiteDoBoletim.comprada,
		"borracha_do_boletim": BorrachaDoBoletim.comprada,
		"corretivo_do_boletim": CorretivoDoBoletim.comprada,
		"giz_do_boletim": GizDoBoletim.comprada,
		"lancheira_do_boletim": LancheiraDoBoletim.comprada,
		"estojo_do_boletim": EstojoDoBoletim.comprada,
		"capa_do_boletim": CapaDoBoletim.comprada,
		"mochila_do_boletim": MochilaDoBoletim.comprada,
		"degustador_da_adega": DegustadorDaAdega.comprada,
		"barril_da_adega": BarrilDaAdega.comprada,
		"tonel_da_adega": TonelDaAdega.comprada,
		"cave_da_adega": CaveDaAdega.comprada,
		"guarda_vinho": GuardaVinho.comprada,
		"copo_da_adega": CopoDaAdega.comprada,
		"rodada_da_adega": RodadaDaAdega.comprada,
		"concha_da_adega": ConchaDaAdega.comprada,
		"pano_da_adega": PanoDaAdega.comprada,
		"letreiro_da_placa": LetreiroDaPlaca.comprada,
		"pintura_da_placa": PinturaDaPlaca.comprada,
		"verniz_da_placa": VernizDaPlaca.comprada,
		"pincel_da_placa": PincelDaPlaca.comprada,
		"letra_da_placa": LetraDaPlaca.comprada,
		"corda_da_placa": CordaDaPlaca.comprada,
		"gancho_da_placa": GanchoDaPlaca.comprada,
		"madeira_da_placa": MadeiraDaPlaca.comprada,
		"prego_da_placa": PregoDaPlaca.comprada,
		"ronda": RondaDaVila.comprado,
		"taca": TacaDoCristal.na_prateleira,
		"suco": SucoDaVo.na_bolsa,
		"radio_carro": RadioDoCarro.instalado,
		"pingente": PingenteDeOuro.no_pescoco,
		"incenso": IncensoDoSete.aceso,
		"carimbo": CarimboDoBairro.carimbado,
		"esponja": EsponjaDeAco.comprada,
		"lenco": LencoDoPescoco.comprado,
		"binoculo": BinoculoDoVigia.comprado,
		"refri": RefriGeladoDaVo.comprado,
		"badalo": BadaloGrande.comprado,
		"colar": ColarDeBotoes.comprado,
		"megafone": MegafoneDaPraca.comprado,
		"vaso": VasoDaPorta.comprado,
		"moletom": MoletomFechado.comprado,
		"toada": ToadaDoBloco.comprada,
		"palpite": PalpiteDoCara.comprado,
		"costura": CosturaDoTaxista.comprada,
		"lente": LenteCristalina.comprada,
		"cd": CdQueimado.comprado,
		"banquinho": BanquinhoDobravel.comprado,
		"escapamento": EscapamentoRasgado.comprado,
		"vassoura": VassouraDaGalera.comprada,
		"regador": RegadorDeLatinha.comprado,
		"tambor": TamborDoBloco.comprado,
		"coracao": CoracaoDoCorredor.comprado,
		"caneta": CanetaPreta.comprada,
		"chave_bau": ChaveDoBau.comprada,
		"gelo_premium": GeloPremiumDaFesta.comprado,
		"tinta": TintaDoLetreiro.comprada,
		"ficha_casa": FichaDaCasa.comprada,
		"capa_termo": CapaDoTermometro.comprada,
		"engradado": EngradadoDaBanca.comprada,
		"chaveiro_sind": ChaveiroDoSindicatoDoFrete.comprada,
		"tampa": TampaDaPanela.comprada,
		"copo_duplo": CopoDoDoseDupla.comprada,
		"retrato": RetratoDoComendador.comprada,
		"lancheira": LancheiraDaVo.comprada,
		"fonao": FonaoDoCamarote.comprada,
		"manjericao": VasoDeManjericao.comprada,
		"lanterna": LanternaDaBicicleta.comprada,
		"toalha": ToalhaDoIsopor.comprada,
		"porta_retrato": PortaRetratoDaLaje.comprada,
		"encardedor": EncardedorDoFio.comprada,
		"canudo": CanudoDoSalgado.comprada,
		"almofada": AlmofadaDoBanco.comprada,
		"copo_termico": CopoTermicoDoBaile.comprada,
		"comanda_balcao": ComandaDoBalcao.comprada,
		"faixa_corredor": FaixaDoCorredor.comprada,
		"bilhete_caixa": BilheteDoCaixa.comprada,
		"pontinho_sorte": PontinhoDaSorte.comprada,
		"grapado_boletim": GrapadoDoBoletim.comprada,
		"ficha_palpite": FichaDoPalpite.comprada,
		"gorro_frio": GorroDoFrio.comprada,
		"toalha_mao": ToalhaDaMao.comprada,
		"viseira_menino": ViseiraDoMenino.comprada,
		"luva_cobrador": LuvaDoCobrador.comprada,
		"canteiro_frente": CanteiroDaFrente.comprada,
		"ampola_isopor": AmpolaDoIsopor.comprada,
		"moeda_fiado": MoedaDoFiado.comprada,
		"alca_sacola": AlcaDaSacola.comprada,
		"selo_fregues": SeloDoFregues.comprada,
		"caixa_paleteira": CaixaDaPaleteira.comprada,
		"placa_ponto": PlacaDoPonto.comprada,
		"bolo_dona": BoloDonaSol.comprada,
		"geladeira_trailer": GeladeiraDoTrailer.comprada,
		"bandeja_mudas": BandejaDeMudas.comprada,
		"lampada_ponto": LampadaDoPonto.comprada,
		"chinelo_baile": ChineloDoBaile.comprada,
		"cooler_adega": CoolerDaAdega.comprada,
		"gaveta_fiado": GavetaDoFiado.comprada,
		"bancada_carga": BancadaDeCarga.comprada,
		"cacapa_mesinha": CacapaDaMesinha.comprada,
		"paninho_esquina": PaninhoDaEsquina.comprada,
		"luvinha_bico": LuvinhaDoBico.comprada,
		"refil_ventilador": RefilDoVentilador.comprada,
		"prateleira_armazem": PrateleiraDoArmazem.comprada,
		"agua_zelador": AguaDoZelador.comprada,
		"sabao_faxina": SabaoDaFaxina.comprada,
		"radio_trailer": RadioDoTrailer.comprada,
		"radio_spotify": RadioDoTrailer.link_spotify,
		"radio_youtube": RadioDoTrailer.link_youtube,
		"turbina_lavagem": TurbinaDaLavagem.comprada,
		"juros_cofre": CofreQueRende.comprada,
		"ficha_limpa": FichaLimpa.comprada,
		"ficha_limpa_pagamentos": FichaLimpa.pagamentos,
		"bone_madrugada": BoneDaMadrugada.comprada,
		"leitor_madrugada": LeitorDaMadrugada.comprada,
		"vassoura_madrugada": VassouraDaMadrugada.comprada,
		"ficha_onibus": FichaDoOnibus.comprada,
		"lanterna_zelador": LanternaDoZelador.comprada,
		"campainha_sino": CampainhaDoSino.comprada,
		"camisa_baile": CamisaDoBaile.comprada,
		"carrinho_atacado": CarrinhoDoAtacado.comprada,
		"premio_temporada": PremioDaTemporada.comprada,
		"capa_entrega": CapaDaEntrega.comprada,
		"gelo_madrugada": GeloDaMadrugada.comprada,
		"apito_esquina": ApitoDaEsquina.comprada,
		"brisa_escava": BrisaDaEscava.comprada,
		"ficha_segunda": FichaDaSegunda.comprada,
		"chaleira_vip": ChaleiraDaDonaSol.comprada,
		"carimbo_chefao": CarimboDoChefao.comprada,
		"peso_calibracao": PesoDeCalibracao.comprada,
		"canudo_sol": CanudoDoSol.comprada,
		"pulseira_set": PulseiraDoSet.comprada,
		"sirene_ronda": SireneDaRonda.comprada,
		"fardamento_troco": FardamentoDoTroco.comprada,
		"cupom_corrida": CupomDaCorrida.comprada,
		"cadeado_fiado": CadeadoDoFiado.comprada,
		"cesta_feira": CestaDaFeira.comprada,
		"calha_telhado": CalhaDoTelhado.comprada,
		"aperto_mao": ApertoDeMao.comprada,
		"taca_encore": TacaDoEncore.comprada,
		"bandeira_taxi": BandeiraDoTaxi.comprada,
		"copa_vip": CopaDaDona.comprada,
		"panela_gelada": PanelaDaGelada.comprada,
		"relogio_fiado": RelogioDoFiado.comprada,
		"caixa_ponto": CaixinhaDoPonto.comprada,
		"atacarejo": AtacarejoDoDede.comprada,
		"placa_esquina": PlacaDaEsquina.comprada,
		"fundo_cofre": FundoDoCofre.comprada,
		"carrinho_laranja": CarrinhoDoLaranja.comprada,
		"balde_lavagem": BaldeDaLavagem.comprada,
		"escudo_blitz": EscudoDaBlitz.comprada,
		"cracha_vendedor": CrachaDoVendedor.comprada,
		"boleto_acordo": BoletoDoAcordo.comprada,
		"tarifa_portaria": TarifaDaPortaria.comprada,
		"isqueiro_baile": IsqueiroDoBaile.comprada,
		"cartela_motorista": CartelaDoMotorista.comprada,
		"moedinha_carteira": MoedinhaDaCarteira.comprada,
		"tampa_caixa_som": TampaDaCaixaSom.comprada,
		"luva_cofre": LuvaDoCofre.comprada,
		"gelo_rosca": GeloDaRosca.comprada,
		"gaveta_chefe": GavetaDoChefe.comprada,
		"gibao_fazendeiro": GibaoDoFazendeiro.comprada,
		"capote_caminhao": CapoteDoCaminhao.comprada,
		"chapeu_colono": ChapeuDoColono.comprada,
		"fardo_faxineiro": FardoDoFaxineiro.comprada,
		"guarda_chuva": GuardaChuvaDaQuebrada.comprada,
		"viseira_taxista": ViseiraDoTaxista.comprada,
		"cuia_saque": CuiaDoSaque.comprada,
		"gaita_rush": GaitaDoRush.comprada,
		"borracha_fiado": BorrachaDoFiado.comprada,
		"caneta_chefao": CanetaDoChefao.comprada,
		"cooler_portatil": CoolerPortatil.comprada,
		"flores_dona": FloresDaDonaSol.comprada,
		"pulseira_aniversario": PulseiraDoAniversario.comprada,
		"estrada_roca": EstradaDaRoca.comprada,
		"calota_sedan": CalotaDoSedan.comprada,
		"embreagem_nitro": EmbreagemDoNitro.comprada,
		"balaio_colheita": BalaioDaColheita.comprada,
		"passagem_bonde": PassagemDoBonde.comprada,
		"rodinho_corredor": RodinhoDoCorredor.comprada,
		"guarita_boqueira": GuaritaDaBoqueira.comprada,
		"chip_cartao": ChipDoCartao.comprada,
		"peneira_lavagem": PeneiraDaLavagem.comprada,
		"mapa_taxista": MapaDoTaxista.comprada,
		"gaveta_banca": GavetaDaBanca.comprada,
		"caneca_pixote": CanecaDoPixote.comprada,
		"ventilador_adega": VentiladorDaAdega.comprada,
		"toldo_esquina": ToldoDaEsquina.comprada,
		"caixa_fiado": CaixaDoFiado.comprada,
		"gibi_fiado": GibiDoFiado.comprada,
		"corrente_baile": CorrenteDoBaile.comprada,
		"bandeija_dona": BandeijaDaDona.comprada,
		"sacola_feira": SacolaDaFeira.comprada,
		"antena_taxi": AntenaDoTaxi.comprada,
		"capota_som": CapotaDoSom.comprada,
		"cortina_bar": CortinaDoBar.comprada,
		"porta_adega": PortaDaAdega.comprada,
		"carrinho_de_mao": CarrinhoDeMao.comprada,
		"cacimba_ponto": CacimbaDoPonto.comprada,
		"caixa_de_giz": CaixaDeGiz.comprada,
		"caderninho_veludo": CaderninhoDeVeludo.comprada,
		"ventarola_quintal": VentarolaDoQuintal.comprada,
		"sinuca_do_bar": SinucaDoBar.comprada,
		"maquina_de_suco": MaquinaDeSuco.comprada,
		"balanca_do_baile": BalancaDoBaile.comprada,
		"pedidos_da_radio": PedidosDaRadio.comprada,
		"prateleira_de_conservas": PrateleiraDeConservas.comprada,
		"caderno_do_caixa": CadernoDoCaixa.comprada,
		"carteira_de_couro": CarteiraDeCouro.comprada,
		"luminaria_do_ponto": LuminariaDoPonto.comprada,
		"caixa_de_fosforo": CaixaDeFosforo.comprada,
		"tampinha_do_fiado": TampinhaDoFiado.comprada,
		"cafe_da_garrafa": CafeDaGarrafa.comprada,
		"bandeirola_vizinho": BandeirolaVizinho.comprada,
		"bolsinha_do_cartao": BolsinhaDoCartao.comprada,
		"dado_da_mesa": DadoDaMesa.comprada,
		"isqueiro_prata": IsqueiroDePrata.comprada,
		"perfume_bolso": PerfumeDoBolso.comprada,
		"encosto_gel": EncostoDeGel.comprada,
		"vaso_ornamental": VasoOrnamental.comprada,
		"cafeteira_sala": CafeteiraDaSala.comprada,
		"esteira_caixa": EsteiraDoCaixa.comprada,
		"rodinha_isopor": RodinhaDoIsopor.comprada,
		"pombo_poste": PomboDoPoste.comprada,
		"abrigo_ponto": AbrigoDoPonto.comprada,
		"cerca_bambu": CercaDeBambu.comprada,
		"flamula_baile": FlamulaDoBaile.comprada,
		"cumbuca_fiado": CumbucaDoFiado.comprada,
		"pendura_taxi": PenduraDoRetrovisor.comprada,
		"bolinho_dona": BolinhoDaDona.comprada,
		"cesto_laranja": CestoDoLaranja.comprada,
		"cera_faxina": CeraDaFaxina.comprada,
		"petisco_casa": PetiscoDaCasa.comprada,
		"esponja_tanque": EsponjaDoTanque.comprada,
		"fita_zebrada": FitaZebrada.comprada,
		"adesivo_onibus": AdesivoDoOnibus.comprada,
		"redinha_fruta": RedinhaDaFruta.comprada,
		"rodo_faxina": RodoDaFaxina.comprada,
		"coxinha_evento": CoxinhaDoEvento.comprada,
		"foguete_temporada": FogueteDaTemporada.comprada,
		"caixote_colheita": CaixoteDaColheita.comprada,
		"registradora_caixa": RegistradoraDoCaixa.comprada,
		"portacopos_adega": PortaCoposDaAdega.comprada,
		"banco_calcada": BancoDaCalcada.comprada,
		"esfregao_faxina": EsfregaoDaFaxina.comprada,
		"chocolate_evento": ChocolateDoEvento.comprada,
		"passadeira_zelador": PassadeiraDoZelador.comprada,
		"notinha_fiado": NotinhaDoFiado.comprada,
		"pamonha_laranja": PamonhaDoLaranja.comprada,
		"prendedor_corda": PrendedorDaCorda.comprada,
		"oleo_catraca": OleoDaCatraca.comprada,
		"guardanapo_gelada": GuardanapoDaGelada.comprada,
		"pipoqueira_evento": PipoqueiraDoEvento.comprada,
		"flanela_faxina": FlanelaDaFaxina.comprada,
		"moedeiro_balcao": MoedeiroDoBalcao.comprada,
		"tonel_da_chuva": TonelDaChuva.comprada,
		"lustra_vidro_faxina": LustraVidroDaFaxina.comprada,
		"baldinho_faxina": BaldinhoDaFaxina.comprada,
		"rodela_limao": RodelaDeLimao.comprada,
		"taximetro_painel": TaximetroDoPainel.comprada,
		"sementeira_balcao": SementeiraDoBalcao.comprada,
		"taco_sinuca": TacoDaSinuca.comprada,
		"guardanapo_dona": GuardanapoDaDona.comprada,
		"cartaozinho_esquina": CartaozinhoDaEsquina.comprada,
		"isqueiro_banca": IsqueiroDaBanca.comprada,
		"torneira_lavagem": TorneiraDaLavagem.comprada,
		"lampiao_baile": LampiaoDoBaile.comprada,
		"cobertor_evento": CobertorDoEvento.comprada,
		"buque_colheita": BuqueDaColheita.comprada,
		"estopa_zelador": EstopaDoZelador.comprada,
		"cartaz_linha": CartazDaLinha.comprada,
		"pasta_acordo": PastaDoAcordo.comprada,
		"corda_frete": CordaDoFrete.comprada,
		"forro_cofre": ForroDoCofre.comprada,
		"pano_saque": PanoDoSaque.comprada,
		"lata_troco": LataDoTroco.comprada,
		"geleia_dona": GeleiaDaDona.comprada,
		"pulseira_chefao": PulseiraDoChefao.comprada,
		"brasa_esquina": BrasaDaEsquina.comprada,
		"cinzeiro_esquina": CinzeiroDaEsquina.comprada,
		"difusor_quadra": DifusorDaQuadra.comprada,
		"purpurina_baile": PurpurinaDoBaile.comprada,
		"capacho_zelador": CapachoDoZelador.comprada,
		"talco_corredor": TalcoDoCorredor.comprada,
		"fita_embalagem": FitaDeEmbalagem.comprada,
		"etiqueta_armazem": EtiquetaDoArmazem.comprada,
		"barbante_fardo": BarbanteDoFardo.comprada,
		"aroma_taxi": AromaDoTaxi.comprada,
		"bandeja_moedas": BandejaMoedas.comprada,
		"cinto_passageiro": CintoDoPassageiro.comprada,
		"doce_barraca": DoceDaBarraca.comprada,
		"lupinha_caixa": LupinhaDoCaixa.comprada,
		"bandejinha_caixa": BandejinhaDoCaixa.comprada,
		"porta_copos_bar": PortaCoposDoBar.comprada,
		"rolha_adega": RolhaDaAdega.comprada,
		"copinho_adega": CopinhoDaAdega.comprada,
		"gelo_vovo": GeloDaVovó.comprada,
		"caixa_frete": CaixaDoFrete.comprada,
		"estaca_tomate": EstacaDoTomate.comprada,
		"jardineira_vovo": JardineiraDaVovó.comprada,
		"luva_planta": LuvaDePlanta.comprada,
		"esponja_lavagem": EsponjaDaLavagem.comprada,
		"cera_capo": CeraDoCapô.comprada,
		"fita_catraca": FitaDaCatraca.comprada,
		"gorro_cuidador": GorroDoCuidador.comprada,
		"cantil_rocado": CantilDoRoçado.comprada,
		"espantalho_rocado": EspantalhoDoRoçado.comprada,
		"cadeira_ponto": CadeiraDoPonto.comprada,
		"caneta_fiado": CanetaDoFiado.comprada,
		"grampo_caderno": GrampoDoCaderno.comprada,
		"dobradica_caderno": DobradiçaDoCaderno.comprada,
		"balaozinho_venda": BalaozinhoDaVenda.comprada,
		"banquinho_poste": BanquinhoDoPoste.comprada,
		"guardanapo_bar": GuardanapoDoBar.comprada,
		"palito_bar": PalitoDoBar.comprada,
		"cardapio_bar": CardápioDoBar.comprada,
		"luva_garupa": LuvaDaGarupa.comprada,
		"espelho_retrovisor": EspelhoRetrovisor.comprada,
		"bagageiro_moto": BagageiroDaMoto.comprada,
		"selo_acordo": SeloDoAcordo.comprada,
		"lenco_encontro": LençoDoEncontro.comprada,
		"pomada_aperto": PomadaDoAperto.comprada,
		"viola_baile": ViolaDoBaile.comprada,
		"sapato_baile": SapatoDoBaile.comprada,
		"broche_camisa": BrocheDaCamisa.comprada,
		"lampada_cofre": LampadaDoCofre.comprada,
		"elastico_notinha": ElásticoDaNotinha.comprada,
		"tapete_sala": TapeteDaSala.comprada,
		"espelho_sala": EspelhoDaSala.comprada,
		"toalhinha_dona": ToalhinhaDaDona.comprada,
		"ventilador_banca": VentiladorDaBanca.comprada,
		"sombrinha_banca": SombrinhaDaBanca.comprada,
		"termica_banca": TermicaDaBanca.comprada,
		"canivete_laranja": CaniveteDoLaranja.comprada,
		"assoalho_garagem": AssoalhoDaGaragem.comprada,
		"vela_motor": VelaDoMotor.comprada,
		"tampa_do_pote_do_bar": TampaDoPoteDoBar.comprada,
		"colher_do_angu_do_quintal": ColherDoAnguDoQuintal.comprada,
		"cesto_do_pao_da_esquina": CestoDoPaoDaEsquina.comprada,
		"guardanapo_do_churrasco_do_ponto": GuardanapoDoChurrascoDoPonto.comprada,
		"peneira_do_farelo_do_quintal": PeneiraDoFareloDoQuintal.comprada,
		"talher_do_queijo_do_bar": TalherDoQueijoDoBar.comprada,
		"saco_do_carvao_da_esquina": SacoDoCarvaoDaEsquina.comprada,
		"selo_do_vinho_do_adega": SeloDoVinhoDoAdega.comprada,
		"pano_do_balcao_do_ponto": PanoDoBalcaoDoPonto.comprada,
		"cesto_do_bolo_do_quintal": CestoDoBoloDoQuintal.comprada,
		"faca_do_queijo_do_bar": FacaDoQueijoDoBar.comprada,
		"panela_do_angu_do_quintal": PanelaDoAnguDoQuintal.comprada,
		"cesto_de_frutas_da_esquina": CestoDeFrutasDaEsquina.comprada,
		"capa_de_chuva_do_ponto": CapaDeChuvaDoPonto.comprada,
		"enxada_do_canteiro_do_quintal": EnxadaDoCanteiroDoQuintal.comprada,
		"pote_de_requeijao_do_bar": PoteDeRequeijaoDoBar.comprada,
		"bandeja_de_doces_da_esquina": BandejaDeDocesDaEsquina.comprada,
		"taca_do_vinho_do_adega": TacaDoVinhoDoAdega.comprada,
		"quadro_de_recados_do_ponto": QuadroDeRecadosDoPonto.comprada,
		"caixa_de_doces_do_quintal": CaixaDeDocesDoQuintal.comprada,
		"frascos_de_tempero_do_bar": FrascosDeTemperoDoBar.comprada,
		"cesto_de_ovo_do_quintal": CestoDeOvoDoQuintal.comprada,
		"banana_da_banca_da_esquina": BananaDaBancaDaEsquina.comprada,
		"trouxa_de_remedio_do_ponto": TrouxaDeRemedioDoPonto.comprada,
		"tigela_do_mel_do_quintal": TigelaDoMelDoQuintal.comprada,
		"portarolo_de_papel_do_bar": PortaroloDePapelDoBar.comprada,
		"saco_de_areia_da_esquina": SacoDeAreiaDaEsquina.comprada,
		"bule_do_vinho_do_adega": BuleDoVinhoDoAdega.comprada,
		"caderno_de_receitas_do_ponto": CadernoDeReceitasDoPonto.comprada,
		"forno_do_bolo_do_quintal": FornoDoBoloDoQuintal.comprada,
		"balde_de_agua_do_quintal": BaldeDeAguaDoQuintal.comprada,
		"lanterna_do_farol_da_esquina": LanternaDoFarolDaEsquina.comprada,
		"caderneta_de_divida_do_ponto": CadernetaDeDividaDoPonto.comprada,
		"garrafa_de_oleo_do_bar": GarrafaDeOleoDoBar.comprada,
		"cesta_de_pao_do_forno": CestaDePaoDoForno.comprada,
		"chinelo_do_varal_do_quintal": ChineloDoVaralDoQuintal.comprada,
		"radio_velho_do_bar": RadioVelhoDoBar.comprada,
		"cadeado_do_baile_da_esquina": CadeadoDoBaileDaEsquina.comprada,
		"panela_de_pressao_do_ponto": PanelaDePressaoDoPonto.comprada,
		"vela_de_cera_do_adega": VelaDeCeraDoAdega.comprada,
		"peneira_do_acucar_do_quintal": PeneiraDoAcucarDoQuintal.comprada,
		"ampulheta_do_ponto": AmpulhetaDoPonto.comprada,
		"caixote_do_frio_da_esquina": CaixoteDoFrioDaEsquina.comprada,
		"panelinha_do_cha_do_bar": PanelinhaDoChaDoBar.comprada,
		"tabua_do_mural_do_ponto": TabuaDoMuralDoPonto.comprada,
		"caneca_do_cafe_do_bar": CanecaDoCafeDoBar.comprada,
		"cesto_do_trapo_do_quintal": CestoDoTrapoDoQuintal.comprada,
		"espelho_do_vestiario_da_esquina": EspelhoDoVestiarioDaEsquina.comprada,
		"tanque_de_ensaboar_do_quintal": TanqueDeEnsaboarDoQuintal.comprada,
		"retrato_da_familia_do_ponto": RetratoDaFamiliaDoPonto.comprada,
		"tesoura_do_cabeleireiro_do_bar": TesouraDoCabeleireiroDoBar.comprada,
		"ovos_de_galinha_do_quintal": OvosDeGalinhaDoQuintal.comprada,
		"mapa_do_tesouro_da_esquina": MapaDoTesouroDaEsquina.comprada,
		"agenda_do_compromisso_do_ponto": AgendaDoCompromissoDoPonto.comprada,
		"frascos_de_oleo_essencial_do_adega": FrascosDeOleoEssencialDoAdega.comprada,
		"cesto_de_pao_integral_do_quintal": CestoDePaoIntegralDoQuintal.comprada,
		"gancho_do_chapeu_do_ponto": GanchoDoChapeuDoPonto.comprada,
		"lixeira_de_reciclagem_da_esquina": LixeiraDeReciclagemDaEsquina.comprada,
		"panela_de_arroz_do_bar": PanelaDeArrozDoBar.comprada,
		"quadro_de_avisos_do_adega": QuadroDeAvisosDoAdega.comprada,
		"cesto_de_lixa_do_quintal": CestoDeLixaDoQuintal.comprada,
		"gancho_do_oleo_do_bar": GanchoDoOleoDoBar.comprada,
		"mapa_da_praia_da_esquina": MapaDaPraiaDaEsquina.comprada,
		"diario_de_bordo_do_ponto": DiarioDeBordoDoPonto.comprada,
		"saboneteira_do_choao_do_adega": SaboneteiraDoChoaoDoAdega.comprada,
		"peneira_do_farelo_do_forno": PeneiraDoFareloDoForno.comprada,
		"sacola_de_feira_do_ponto": SacolaDeFeiraDoPonto.comprada,
		"vase_de_flor_do_quintal": VaseDeFlorDoQuintal.comprada,
		"tanque_de_detergente_do_bar": TanqueDeDetergenteDoBar.comprada,
		"quadro_de_fotos_do_adega": QuadroDeFotosDoAdega.comprada,
		"cesto_de_pao_de_milho_do_quintal": CestoDePaoDeMilhoDoQuintal.comprada,
		"garrafa_de_aguardente_do_adega": GarrafaDeAguardenteDoAdega.comprada,
		"cadeado_do_cano_do_ponto": CadeadoDoCanoDoPonto.comprada,
		"ventosa_do_vidro_da_esquina": VentosaDoVidroDaEsquina.comprada,
		"sabonete_do_choao_do_quintal": SaboneteDoChoaoDoQuintal.comprada,
		"tabuleta_de_recados_do_ponto": TabuletaDeRecadosDoPonto.comprada,
		"frascos_de_tempero_do_adega": FrascosDeTemperoDoAdega.comprada,
		"balde_de_detergente_do_bar": BaldeDeDetergenteDoBar.comprada,
		"radio_da_cozinha_do_quintal": RadioDaCozinhaDoQuintal.comprada,
		"cestaria_do_pao_da_esquina": CestariaDoPaoDaEsquina.comprada,
		"balanca_de_cozinha_do_quintal": BalancaDeCozinhaDoQuintal.comprada,
		"copo_de_leite_do_quintal": CopoDeLeiteDoQuintal.comprada,
		"poncho_de_chuva_do_ponto": PonchoDeChuvaDoPonto.comprada,
		"pote_de_oleo_do_bar": PoteDeOleoDoBar.comprada,
		"cesto_de_lixo_da_esquina": CestoDeLixoDaEsquina.comprada,
		"quadro_de_horarios_do_ponto": QuadroDeHorariosDoPonto.comprada,
		"panela_de_sopas_do_quintal": PanelaDeSopasDoQuintal.comprada,
		"frasco_de_mel_do_adega": FrascoDeMelDoAdega.comprada,
		"cesto_de_roupa_do_ponto": CestoDeRoupaDoPonto.comprada,
		"balde_de_agua_do_bar": BaldeDeAguaDoBar.comprada,
		"cesto_de_pao_de_queijo_do_quintal": CestoDePaoDeQueijoDoQuintal.comprada,
		"copo_de_vinho_do_bar": CopoDeVinhoDoBar.comprada,
		"mapa_do_bairro_da_esquina": MapaDoBairroDaEsquina.comprada,
		"caderno_de_horarios_do_ponto": CadernoDeHorariosDoPonto.comprada,
		"saboneteira_do_lavabo_do_quintal": SaboneteiraDoLavaboDoQuintal.comprada,
		"frascos_de_ervas_do_adega": FrascosDeErvasDoAdega.comprada,
		"balde_de_agua_da_cozinha": BaldeDeAguaDaCozinha.comprada,
		"radio_do_quintal": RadioDoQuintal.comprada,
		"tabua_de_picada_do_bar": TabuaDePicadaDoBar.comprada,
		"vase_de_ervas_do_quintal": VaseDeErvasDoQuintal.comprada,
		"cesto_de_pao_de_milho_do_forno": CestoDePaoDeMilhoDoForno.comprada,
		"garrafa_de_agua_do_adega": GarrafaDeAguaDoAdega.comprada,
		"cadeado_do_portao_do_ponto": CadeadoDoPortaoDoPonto.comprada,
		"ventosa_do_cartaz_da_esquina": VentosaDoCartazDaEsquina.comprada,
		"saboneteira_do_balcao_do_bar": SaboneteiraDoBalcaoDoBar.comprada,
		"tabuleta_de_precos_do_ponto": TabuletaDePrecosDoPonto.comprada,
		"frascos_de_ervas_do_quintal": FrascosDeErvasDoQuintal.comprada,
		"balde_de_limpeza_do_bar": BaldeDeLimpezaDoBar.comprada,
		"radio_do_bar_da_esquina": RadioDoBarDaEsquina.comprada,
		"cestaria_de_doces_do_quintal": CestariaDeDocesDoQuintal.comprada,
		"cesto_de_pao_de_milho_do_ponto": CestoDePaoDeMilhoDoPonto.comprada,
		"garrafa_de_aguardente_do_bar": GarrafaDeAguardenteDoBar.comprada,
		"cadeado_do_portao_da_esquina": CadeadoDoPortaoDaEsquina.comprada,
		"ventosa_do_cartaz_do_ponto": VentosaDoCartazDoPonto.comprada,
		"saboneteira_do_lavabo_do_bar": SaboneteiraDoLavaboDoBar.comprada,
		"tabuleta_de_recados_do_adega": TabuletaDeRecadosDoAdega.comprada,
		"frascos_de_ervas_do_ponto": FrascosDeErvasDoPonto.comprada,
		"balde_de_limpeza_da_cozinha": BaldeDeLimpezaDaCozinha.comprada,
		"radio_do_adega": RadioDoAdega.comprada,
		"cestaria_de_doces_do_bar": CestariaDeDocesDoBar.comprada,
		"forno_de_pao_do_quintal": FornoDePaoDoQuintal.comprada,
		"garrafa_de_agua_do_bar": GarrafaDeAguaDoBar.comprada,
		"cadeado_do_mureta_da_esquina": CadeadoDoMuretaDaEsquina.comprada,
		"ventosa_do_aviso_do_ponto": VentosaDoAvisoDoPonto.comprada,
		"sabonete_de_choao_do_bar": SaboneteDeChoaoDoBar.comprada,
		"tabuleta_de_precos_da_esquina": TabuletaDePrecosDaEsquina.comprada,
		"frascos_de_ervas_do_bar": FrascosDeErvasDoBar.comprada,
		"balde_de_limpeza_da_esquina": BaldeDeLimpezaDaEsquina.comprada,
		"radio_do_bar": RadioDoBar.comprada,
		"cestaria_de_doces_da_esquina": CestariaDeDocesDaEsquina.comprada,
		"forno_de_pao_do_ponto": FornoDePaoDoPonto.comprada,
		"garrafa_de_agua_do_quintal": GarrafaDeAguaDoQuintal.comprada,
		"cadeado_do_mureta_do_ponto": CadeadoDoMuretaDoPonto.comprada,
		"ventosa_do_aviso_da_esquina": VentosaDoAvisoDaEsquina.comprada,
		"sabonete_de_choao_do_quintal": SaboneteDeChoaoDoQuintal.comprada,
		"tabuleta_de_precos_do_adega": TabuletaDePrecosDoAdega.comprada,
		"frascos_de_ervas_da_esquina": FrascosDeErvasDaEsquina.comprada,
		"balde_de_limpeza_do_ponto": BaldeDeLimpezaDoPonto.comprada,
		"radio_da_cozinha_do_ponto": RadioDaCozinhaDoPonto.comprada,
		"cestaria_de_doces_do_ponto": CestariaDeDocesDoPonto.comprada,
		"pote_de_gelado_do_bar": PoteDeGeladoDoBar.comprada,
		"cesto_de_frutas_do_quintal": CestoDeFrutasDoQuintal.comprada,
		"mapa_do_tesouro_do_ponto": MapaDoTesouroDoPonto.comprada,
		"cadeado_do_baile_do_ponto": CadeadoDoBaileDoPonto.comprada,
		"ventosa_do_aviso_do_bar": VentosaDoAvisoDoBar.comprada,
		"sabonete_de_choao_do_ponto": SaboneteDeChoaoDoPonto.comprada,
		"tabuleta_de_precos_do_bar": TabuletaDePrecosDoBar.comprada,
		"frascos_de_ervas_da_cozinha": FrascosDeErvasDaCozinha.comprada,
		"balde_de_limpeza_do_quintal": BaldeDeLimpezaDoQuintal.comprada,
		"radio_da_cozinha_do_bar": RadioDaCozinhaDoBar.comprada,
		"pote_de_gelado_do_quintal": PoteDeGeladoDoQuintal.comprada,
		"cesto_de_frutas_do_bar": CestoDeFrutasDoBar.comprada,
		"mapa_do_tesouro_do_bar": MapaDoTesouroDoBar.comprada,
		"cadeado_do_baile_do_bar": CadeadoDoBaileDoBar.comprada,
		"ventosa_do_aviso_do_quintal": VentosaDoAvisoDoQuintal.comprada,
		"sabonete_de_choao_do_adega": SaboneteDeChoaoDoAdega.comprada,
		"tabuleta_de_precos_do_quintal": TabuletaDePrecosDoQuintal.comprada,
		"pote_de_ervas_do_bar": PoteDeErvasDoBar.comprada,
		"cesto_de_limpeza_do_bar": CestoDeLimpezaDoBar.comprada,
		"radio_da_cozinha_da_esquina": RadioDaCozinhaDaEsquina.comprada,
		"pote_de_gelado_do_ponto": PoteDeGeladoDoPonto.comprada,
		"cesto_de_frutas_do_adega": CestoDeFrutasDoAdega.comprada,
		"mapa_do_tesouro_do_quintal": MapaDoTesouroDoQuintal.comprada,
		"cadeado_do_baile_do_adega": CadeadoDoBaileDoAdega.comprada,
		"ventosa_do_aviso_do_adega": VentosaDoAvisoDoAdega.comprada,
		"sabonete_de_choao_da_esquina": SaboneteDeChoaoDaEsquina.comprada,
		"aviso_de_precos_do_adega": AvisoDePrecosDoAdega.comprada,
		"pote_de_ervas_do_quintal": PoteDeErvasDoQuintal.comprada,
		"cesto_de_limpeza_do_adega": CestoDeLimpezaDoAdega.comprada,
		"radio_velho_do_ponto": RadioVelhoDoPonto.comprada,
		"bandeja_de_doces_do_bar": BandejaDeDocesDoBar.comprada,
		"caneca_de_leite_do_quintal": CanecaDeLeiteDoQuintal.comprada,
		"lancheira_do_ponto": LancheiraDoPonto.comprada,
		"placa_de_neon_da_esquina": PlacaDeNeonDaEsquina.comprada,
		"taca_de_chope_do_bar": TacaDeChopeDoBar.comprada,
		"peneira_de_farinha_do_quintal": PeneiraDeFarinhaDoQuintal.comprada,
		"lanterna_do_salao_do_adega": LanternaDoSalaoDoAdega.comprada,
		"banqueta_de_couro_do_ponto": BanquetaDeCouroDoPonto.comprada,
		"megafone_da_esquina": MegafoneDaEsquina.comprada,
		"carrinho_de_compras_da_esquina": CarrinhoDeComprasDaEsquina.comprada,
		"bule_de_cha_do_quintal": BuleDeChaDoQuintal.comprada,
		"panela_de_pressao_do_bar": PanelaDePressaoDoBar.comprada,
		"cesto_de_pao_da_esquina": CestoDePaoDaEsquina.comprada,
		"lampada_de_oleo_do_adega": LampadaDeOleoDoAdega.comprada,
		"banco_de_trem_do_ponto": BancoDeTremDoPonto.comprada,
		"pano_de_boca_do_bar": PanoDeBocaDoBar.comprada,
		"coador_de_cafe_do_quintal": CoadorDeCafeDoQuintal.comprada,
		"amarelinha_da_esquina": AmarelinhaDaEsquina.comprada,
		"cesto_de_roupas_do_quintal": CestoDeRoupasDoQuintal.comprada,
		"sinaleira_do_ponto": SinaleiraDoPonto.comprada,
		"tabua_de_frias_do_bar": TabuaDeFriasDoBar.comprada,
		"moedor_de_pimenta_do_bar": MoedorDePimentaDoBar.comprada,
		"cesto_de_jornal_da_esquina": CestoDeJornalDaEsquina.comprada,
		"candeeiro_do_adega": CandeeiroDoAdega.comprada,
		"torniquete_do_ponto": TorniqueteDoPonto.comprada,
		"regador_de_plantas_do_quintal": RegadorDePlantasDoQuintal.comprada,
		"tesoura_de_poda_do_quintal": TesouraDePodaDoQuintal.comprada,
		"sacola_de_compras_da_esquina": SacolaDeComprasDaEsquina.comprada,
		"jarro_de_sumo_do_bar": JarroDeSumoDoBar.comprada,
		"balao_de_festa_do_adega": BalaoDeFestaDoAdega.comprada,
		"abajur_do_canto_do_bar": AbajurDoCantoDoBar.comprada,
		"forma_de_bolo_do_quintal": FormaDeBoloDoQuintal.comprada,
		"caixote_de_leite_do_ponto": CaixoteDeLeiteDoPonto.comprada,
		"leque_de_palha_da_esquina": LequeDePalhaDaEsquina.comprada,
		"garrafao_de_agua_do_adega": GarrafaoDeAguaDoAdega.comprada,
		"carimbo_do_ponto": CarimboDoPonto.comprada,
		"enxada_de_jardim_do_quintal": EnxadaDeJardimDoQuintal.comprada,
		"guardanapo_de_linho_do_bar": GuardanapoDeLinhoDoBar.comprada,
		"banca_de_revista_da_esquina": BancaDeRevistaDaEsquina.comprada,
		"alicate_do_adega": AlicateDoAdega.comprada,
		"copo_de_vidro_do_bar": CopoDeVidroDoBar.comprada,
		"fruteira_de_barro_do_quintal": FruteiraDeBarroDoQuintal.comprada,
		"binoculo_do_ponto": BinoculoDoPonto.comprada,
		"pastelheira_do_bar": PastelheiraDoBar.comprada,
		"cinzeiro_do_adega": CinzeiroDoAdega.comprada,
		"balanca_de_padaria_do_quintal": BalancaDePadariaDoQuintal.comprada,
		"peteca_da_esquina": PetecaDaEsquina.comprada,
		"bucha_de_limpeza_do_adega": BuchaDeLimpezaDoAdega.comprada,
		"relogio_de_parede_do_bar": RelogioDeParedeDoBar.comprada,
		"caneca_termica_do_ponto": CanecaTermicaDoPonto.comprada,
		"gamela_de_lavar_do_quintal": GamelaDeLavarDoQuintal.comprada,
		"lousa_de_precos_do_bar": LousaDePrecosDoBar.comprada,
		"prancha_do_ponto": PranchaDoPonto.comprada,
		"poncho_da_esquina": PonchoDaEsquina.comprada,
		"torneira_do_adega": TorneiraDoAdega.comprada,
		"moedor_de_cafe_do_quintal": MoedorDeCafeDoQuintal.comprada,
		"estante_de_livros_do_bar": EstanteDeLivrosDoBar.comprada,
		"lixeiro_de_papel_da_esquina": LixeiroDePapelDaEsquina.comprada,
		"barril_de_chope_do_bar": BarrilDeChopeDoBar.comprada,
		"extintor_do_ponto": ExtintorDoPonto.comprada,
		"tigela_de_sorvete_do_bar": TigelaDeSorveteDoBar.comprada,
		"assadeira_de_pao_do_quintal": AssadeiraDePaoDoQuintal.comprada,
		"bilheteira_do_ponto": BilheteiraDoPonto.comprada,
		"tenda_da_esquina": TendaDaEsquina.comprada,
		"bombona_do_adega": BombonaDoAdega.comprada,
		"penela_de_cozinhar_do_quintal": PenelaDeCozinharDoQuintal.comprada,
		"abridor_de_garrafas_do_bar": AbridorDeGarrafasDoBar.comprada,
		"jornaleiro_da_esquina": JornaleiroDaEsquina.comprada,
		"termometro_do_adega": TermometroDoAdega.comprada,
		"catraca_do_ponto": CatracaDoPonto.comprada,
		"pires_de_cha_do_quintal": PiresDeChaDoQuintal.comprada,
		"escorredor_de_pratos_do_bar": EscorredorDePratosDoBar.comprada,
		"passadeira_do_ponto": PassadeiraDoPonto.comprada,
		"bone_de_palha_da_esquina": BoneDePalhaDaEsquina.comprada,
		"decanter_do_adega": DecanterDoAdega.comprada,
		"filtro_de_agua_do_quintal": FiltroDeAguaDoQuintal.comprada,
		"toalha_de_boca_do_bar": ToalhaDeBocaDoBar.comprada,
		"porta_jornal_da_esquina": PortaJornalDaEsquina.comprada,
		"rolo_de_fita_do_adega": RoloDeFitaDoAdega.comprada,
		"plateia_do_ponto": PlateiaDoPonto.comprada,
		"chaleira_do_quintal": ChaleiraDoQuintal.comprada,
		"tabuleiro_de_doces_do_bar": TabuleiroDeDocesDoBar.comprada,
		"baliza_do_ponto": BalizaDoPonto.comprada,
		"impermeavel_da_esquina": ImpermeavelDaEsquina.comprada,
		"caixote_de_vinho_do_adega": CaixoteDeVinhoDoAdega.comprada,
		"amassadeira_do_quintal": AmassadeiraDoQuintal.comprada,
		"pano_de_cozinha_do_bar": PanoDeCozinhaDoBar.comprada,
		"revisteiro_da_esquina": RevisteiroDaEsquina.comprada,
		"barometro_do_adega": BarometroDoAdega.comprada,
		"guarda_volume_do_ponto": GuardaVolumeDoPonto.comprada,
		"saca_rolhas_do_bar": SacaRolhasDoBar.comprada,
		"leiteira_do_quintal": LeiteiraDoQuintal.comprada,
		"carrinho_de_mala_do_ponto": CarrinhoDeMalaDoPonto.comprada,
		"canga_da_esquina": CangaDaEsquina.comprada,
		"ampola_do_adega": AmpolaDoAdega.comprada,
		"rodo_de_limpeza_do_quintal": RodoDeLimpezaDoQuintal.comprada,
		"escova_de_roupas_do_bar": EscovaDeRoupasDoBar.comprada,
		"almanaque_da_esquina": AlmanaqueDaEsquina.comprada,
		"higrometro_do_adega": HigrometroDoAdega.comprada,
		"consigna_do_ponto": ConsignaDoPonto.comprada,
		"abrelatas_do_bar": AbrelatasDoBar.comprada,
		"cacarola_do_quintal": CacarolaDoQuintal.comprada,
		"balancim_do_ponto": BalancimDoPonto.comprada,
		"sombrinha_da_esquina": SombrinhaDaEsquina.comprada,
		"garrafa_de_vinho_do_adega": GarrafaDeVinhoDoAdega.comprada,
		"vassoura_de_palma_do_quintal": VassouraDePalmaDoQuintal.comprada,
		"detergente_do_bar": DetergenteDoBar.comprada,
		"calendario_da_esquina": CalendarioDaEsquina.comprada,
		"anemometro_do_adega": AnemometroDoAdega.comprada,
		"armazem_do_ponto": ArmazemDoPonto.comprada,
		"destampador_do_bar": DestampadorDoBar.comprada,
		"tacho_de_ensopado_do_quintal": TachoDeEnsopadoDoQuintal.comprada,
		"farol_do_ponto": FarolDoPonto.comprada,
		"guarda_sol_da_esquina": GuardaSolDaEsquina.comprada,
		"taquilha_do_adega": TaquilhaDoAdega.comprada,
		"pa_do_quintal": PaDoQuintal.comprada,
		"esponja_do_bar": EsponjaDoBar.comprada,
		"agenda_da_esquina": AgendaDaEsquina.comprada,
		"pluviometro_do_adega": PluviometroDoAdega.comprada,
		"deposito_do_ponto": DepositoDoPonto.comprada,
		"chave_de_fenda_do_bar": ChaveDeFendaDoBar.comprada,
		"panela_de_arroz_do_quintal": PanelaDeArrozDoQuintal.comprada,
		"holofote_do_ponto": HolofoteDoPonto.comprada,
		"toldo_de_lona_da_esquina": ToldoDeLonaDaEsquina.comprada,
		"prateleira_do_adega": PrateleiraDoAdega.comprada,
		"forquilha_do_quintal": ForquilhaDoQuintal.comprada,
		"palha_de_aco_do_bar": PalhaDeAcoDoBar.comprada,
		"caderno_da_esquina": CadernoDaEsquina.comprada,
		"umidimetro_do_adega": UmidimetroDoAdega.comprada,
		"estoque_do_ponto": EstoqueDoPonto.comprada,
		"chave_inglesa_do_bar": ChaveInglesaDoBar.comprada,
		"panela_de_feijao_do_quintal": PanelaDeFeijaoDoQuintal.comprada,
		"refletor_do_ponto": RefletorDoPonto.comprada,
		"lona_da_esquina": LonaDaEsquina.comprada,
		"gaveteiro_do_adega": GaveteiroDoAdega.comprada,
		"enxada_de_cava_do_quintal": EnxadaDeCavaDoQuintal.comprada,
		"panos_de_limpeza_do_bar": PanosDeLimpezaDoBar.comprada,
		"bloco_de_notas_da_esquina": BlocoDeNotasDaEsquina.comprada,
		"termografo_do_adega": TermografoDoAdega.comprada,
		"inventario_do_ponto": InventarioDoPonto.comprada,
		"chave_de_estrela_do_bar": ChaveDeEstrelaDoBar.comprada,
		"panela_de_sopa_do_quintal": PanelaDeSopaDoQuintal.comprada,
		"spot_do_ponto": SpotDoPonto.comprada,
		"lona_de_protecao_da_esquina": LonaDeProtecaoDaEsquina.comprada,
		"gaveta_do_adega": GavetaDoAdega.comprada,
		"rastelo_de_jardim_do_quintal": RasteloDeJardimDoQuintal.comprada,
		"panos_de_prato_do_bar": PanosDePratoDoBar.comprada,
		"bloco_de_desenho_da_esquina": BlocoDeDesenhoDaEsquina.comprada,
		"termohigrigrafo_do_adega": TermohigrigrafoDoAdega.comprada,
		"controle_de_estoque_do_ponto": ControleDeEstoqueDoPonto.comprada,
		"chave_phillips_do_bar": ChavePhillipsDoBar.comprada,
		"panela_de_milho_do_quintal": PanelaDeMilhoDoQuintal.comprada,
		"refletor_de_teto_do_ponto": RefletorDeTetoDoPonto.comprada,
		"tarp_da_esquina": TarpDaEsquina.comprada,
		"compartimento_do_adega": CompartimentoDoAdega.comprada,
		"rastelo_de_folhas_do_quintal": RasteloDeFolhasDoQuintal.comprada,
		"panos_de_cozinha_do_bar": PanosDeCozinhaDoBar.comprada,
		"bloco_de_anotacoes_da_esquina": BlocoDeAnotacoesDaEsquina.comprada,
		"higrigrafo_do_adega": HigrigrafoDoAdega.comprada,
		"controle_de_acesso_do_ponto": ControleDeAcessoDoPonto.comprada,
		"chave_de_boca_do_bar": ChaveDeBocaDoBar.comprada,
		"panela_de_ervilha_do_quintal": PanelaDeErvilhaDoQuintal.comprada,
		"refletor_de_parede_do_ponto": RefletorDeParedeDoPonto.comprada,
		"tarp_de_lona_da_esquina": TarpDeLonaDaEsquina.comprada,
		"compartimento_de_garrafas_do_adega": CompartimentoDeGarrafasDoAdega.comprada,
		"rastelo_de_terreiro_do_quintal": RasteloDeTerreiroDoQuintal.comprada,
		"panos_de_mesa_do_bar": PanosDeMesaDoBar.comprada,
		"bloco_de_recados_da_esquina": BlocoDeRecadosDaEsquina.comprada,
		"higrigrafo_de_parede_do_adega": HigrigrafoDeParedeDoAdega.comprada,
		"controle_de_portaria_do_ponto": ControleDePortariaDoPonto.comprada,
		"chave_allen_do_bar": ChaveAllenDoBar.comprada,
		"panela_de_lentilha_do_quintal": PanelaDeLentilhaDoQuintal.comprada,
		"refletor_de_chao_do_ponto": RefletorDeChaoDoPonto.comprada,
		"tarp_de_protecao_da_esquina": TarpDeProtecaoDaEsquina.comprada,
		"compartimento_de_acessorios_do_adega": CompartimentoDeAcessoriosDoAdega.comprada,
		"rastelo_de_canteiro_do_quintal": RasteloDeCanteiroDoQuintal.comprada,
		"panos_de_boca_do_bar": PanosDeBocaDoBar.comprada,
		"bloco_de_mensagens_da_esquina": BlocoDeMensagensDaEsquina.comprada,
		"higrigrafo_de_teto_do_adega": HigrigrafoDeTetoDoAdega.comprada,
		"controle_de_horarios_do_ponto": ControleDeHorariosDoPonto.comprada,
		"chave_de_porca_do_bar": ChaveDePorcaDoBar.comprada,
		"panela_de_grao_de_bico_do_quintal": PanelaDeGraoDeBicoDoQuintal.comprada,
		"refletor_de_bancada_do_ponto": RefletorDeBancadaDoPonto.comprada,
		"tarp_de_chuva_da_esquina": TarpDeChuvaDaEsquina.comprada,
		"compartimento_de_rolhas_do_adega": CompartimentoDeRolhasDoAdega.comprada,
		"rastelo_de_horta_do_quintal": RasteloDeHortaDoQuintal.comprada,
		"escova_de_limpeza_do_bar": EscovaDeLimpezaDoBar.comprada,
		"bloco_de_lembretes_da_esquina": BlocoDeLembretesDaEsquina.comprada,
		"higrigrafo_de_chao_do_adega": HigrigrafoDeChaoDoAdega.comprada,
		"controle_de_fluxo_do_ponto": ControleDeFluxoDoPonto.comprada,
		"chave_torx_do_bar": ChaveTorxDoBar.comprada,
		"panela_de_feijao_branco_do_quintal": PanelaDeFeijaoBrancoDoQuintal.comprada,
		"refletor_de_balcao_do_ponto": RefletorDeBalcaoDoPonto.comprada,
		"tarp_de_vento_da_esquina": TarpDeVentoDaEsquina.comprada,
		"compartimento_de_tampas_do_adega": CompartimentoDeTampasDoAdega.comprada,
		"rastelo_de_vasos_do_quintal": RasteloDeVasosDoQuintal.comprada,
		"esponja_de_aco_do_bar": EsponjaDeAcoDoBar.comprada,
		"bloco_de_pauta_da_esquina": BlocoDePautaDaEsquina.comprada,
		"higrigrafo_de_balcao_do_adega": HigrigrafoDeBalcaoDoAdega.comprada,
		"controle_de_fila_do_ponto": ControleDeFilaDoPonto.comprada,
		"chave_de_torx_do_bar": ChaveDeTorxDoBar.comprada,
		"panela_de_feijao_carioca_do_quintal": PanelaDeFeijaoCariocaDoQuintal.comprada,
		"refletor_de_guiche_do_ponto": RefletorDeGuicheDoPonto.comprada,
		"tarp_de_sol_da_esquina": TarpDeSolDaEsquina.comprada,
		"compartimento_de_capsulas_do_adega": CompartimentoDeCapsulasDoAdega.comprada,
		"rastelo_de_mudas_do_quintal": RasteloDeMudasDoQuintal.comprada,
		"esponja_de_limpeza_do_bar": EsponjaDeLimpezaDoBar.comprada,
		"quadro_de_recados_da_esquina": QuadroDeRecadosDaEsquina.comprada,
		"higrigrafo_de_guiche_do_adega": HigrigrafoDeGuicheDoAdega.comprada,
		"controle_de_embarque_do_ponto": ControleDeEmbarqueDoPonto.comprada,
		"chave_sextavada_do_bar": ChaveSextavadaDoBar.comprada,
		"panela_de_feijao_fradinho_do_quintal": PanelaDeFeijaoFradinhoDoQuintal.comprada,
		"refletor_de_mesa_do_ponto": RefletorDeMesaDoPonto.comprada,
		"tarp_de_tempestade_da_esquina": TarpDeTempestadeDaEsquina.comprada,
		"compartimento_de_bicos_do_adega": CompartimentoDeBicosDoAdega.comprada,
		"rastelo_de_sementeiras_do_quintal": RasteloDeSementeirasDoQuintal.comprada,
		"bucha_de_aco_do_bar": BuchaDeAcoDoBar.comprada,
		"mural_de_recados_da_esquina": MuralDeRecadosDaEsquina.comprada,
		"higrigrafo_de_mesa_do_adega": HigrigrafoDeMesaDoAdega.comprada,
		"controle_de_desembarque_do_ponto": ControleDeDesembarqueDoPonto.comprada,
		"chave_philips_do_bar": ChavePhilipsDoBar.comprada,
		"panela_de_feijao_caupi_do_quintal": PanelaDeFeijaoCaupiDoQuintal.comprada,
		"refletor_de_farol_do_ponto": RefletorDeFarolDoPonto.comprada,
		"tarp_de_temporal_da_esquina": TarpDeTemporalDaEsquina.comprada,
		"compartimento_de_valvulas_do_adega": CompartimentoDeValvulasDoAdega.comprada,
		"rastelo_de_plantio_do_quintal": RasteloDePlantioDoQuintal.comprada,
		"bucha_de_limpeza_do_bar": BuchaDeLimpezaDoBar.comprada,
		"caderneta_de_recados_da_esquina": CadernetaDeRecadosDaEsquina.comprada,
		"higrigrafo_de_porta_do_adega": HigrigrafoDePortaDoAdega.comprada,
		"controle_de_transito_do_ponto": ControleDeTransitoDoPonto.comprada,
		"alicate_de_bico_do_bar": AlicateDeBicoDoBar.comprada,
		"panelao_do_quintal": PanelaoDoQuintal.comprada,
		"lampara_do_ponto": LamparaDoPonto.comprada,
		"capa_de_protecao_da_esquina": CapaDeProtecaoDaEsquina.comprada,
		"armario_do_adega": ArmarioDoAdega.comprada,
		"regador_de_mudas_do_quintal": RegadorDeMudasDoQuintal.comprada,
		"sabonete_de_limpeza_do_bar": SaboneteDeLimpezaDoBar.comprada,
		"lousa_de_recados_da_esquina": LousaDeRecadosDaEsquina.comprada,
		"climometro_do_adega": ClimometroDoAdega.comprada,
		"fluxometro_do_ponto": FluxometroDoPonto.comprada,
		"abridor_de_latas_do_bar": AbridorDeLatasDoBar.comprada,
		"panela_de_vapor_do_quintal": PanelaDeVaporDoQuintal.comprada,
		"lampada_de_teto_do_ponto": LampadaDeTetoDoPonto.comprada,
		"capa_de_temporal_da_esquina": CapaDeTemporalDaEsquina.comprada,
		"armario_de_vinhos_do_adega": ArmarioDeVinhosDoAdega.comprada,
		"regador_de_horta_do_quintal": RegadorDeHortaDoQuintal.comprada,
		"sabonete_liquido_do_bar": SaboneteLiquidoDoBar.comprada,
		"lousa_de_mensagens_da_esquina": LousaDeMensagensDaEsquina.comprada,
		"climometro_de_parede_do_adega": ClimometroDeParedeDoAdega.comprada,
		"fluxometro_de_portaria_do_ponto": FluxometroDePortariaDoPonto.comprada,
		"saca_latas_do_bar": SacaLatasDoBar.comprada,
		"panela_de_cozimento_do_quintal": PanelaDeCozimentoDoQuintal.comprada,
		"lampada_de_parede_do_ponto": LampadaDeParedeDoPonto.comprada,
		"poncho_de_protecao_da_esquina": PonchoDeProtecaoDaEsquina.comprada,
		"armario_de_garrafas_do_adega": ArmarioDeGarrafasDoAdega.comprada,
		"regador_de_jardim_do_quintal": RegadorDeJardimDoQuintal.comprada,
		"sabonete_em_barra_do_bar": SaboneteEmBarraDoBar.comprada,
		"lousa_de_anotacoes_da_esquina": LousaDeAnotacoesDaEsquina.comprada,
		"climometro_de_teto_do_adega": ClimometroDeTetoDoAdega.comprada,
		"fluxometro_de_acesso_do_ponto": FluxometroDeAcessoDoPonto.comprada,
		"tira_rolhas_do_bar": TiraRolhasDoBar.comprada,
		"panela_de_fervura_do_quintal": PanelaDeFervuraDoQuintal.comprada,
		"lampada_de_chao_do_ponto": LampadaDeChaoDoPonto.comprada,
		"poncho_de_chuva_da_esquina": PonchoDeChuvaDaEsquina.comprada,
		"armario_de_tampas_do_adega": ArmarioDeTampasDoAdega.comprada,
		"regador_de_vasos_do_quintal": RegadorDeVasosDoQuintal.comprada,
		"sabonete_de_glicerina_do_bar": SaboneteDeGlicerinaDoBar.comprada,
		"lousa_de_lembretes_da_esquina": LousaDeLembretesDaEsquina.comprada,
		"climometro_de_chao_do_adega": ClimometroDeChaoDoAdega.comprada,
		"fluxometro_de_saida_do_ponto": FluxometroDeSaidaDoPonto.comprada,
		"balcao_de_atendimento_do_bar": BalcaoDeAtendimentoDoBar.comprada,
		"cadeado_de_ferramentas_do_quintal": CadeadoDeFerramentasDoQuintal.comprada,
		"escada_de_manutencao_do_ponto": EscadaDeManutencaoDoPonto.comprada,
		"bandeja_de_servicos_da_esquina": BandejaDeServicosDaEsquina.comprada,
		"guarda_chuva_do_adega": GuardaChuvaDoAdega.comprada,
		"organizador_de_cabos_do_bar": OrganizadorDeCabosDoBar.comprada,
		"crivo_de_farinha_do_quintal": CrivoDeFarinhaDoQuintal.comprada,
		"sinaleira_de_embarque_do_ponto": SinaleiraDeEmbarqueDoPonto.comprada,
		"letreiro_de_precos_da_esquina": LetreiroDePrecosDaEsquina.comprada,
		"termometro_de_conservacao_do_adega": TermometroDeConservacaoDoAdega.comprada,
		"torneira_de_limao_do_bar": TorneiraDeLimaoDoBar.comprada,
		"prensa_de_ervas_do_quintal": PrensaDeErvasDoQuintal.comprada,
		"guiche_de_passagens_do_ponto": GuicheDePassagensDoPonto.comprada,
		"arrastao_de_redes_da_esquina": ArrastaoDeRedesDaEsquina.comprada,
		"desumidificador_de_ar_do_adega": DesumidificadorDeArDoAdega.comprada,
		"moedor_de_canela_do_bar": MoedorDeCanelaDoBar.comprada,
		"enxada_de_canteiro_do_quintal": EnxadaDeCanteiroDoQuintal.comprada,
		"torniquete_de_embarque_do_ponto": TorniqueteDeEmbarqueDoPonto.comprada,
		"cabo_de_bandeira_da_esquina": CaboDeBandeiraDaEsquina.comprada,
		"geladeira_de_laticinios_do_adega": GeladeiraDeLaticiniosDoAdega.comprada,
		"espremedor_de_laranjas_do_bar": EspremedorDeLaranjasDoBar.comprada,
		"regua_de_medida_do_quintal": ReguaDeMedidaDoQuintal.comprada,
		"catraca_de_portao_do_ponto": CatracaDePortaoDoPonto.comprada,
		"mastro_de_bandeira_da_esquina": MastroDeBandeiraDaEsquina.comprada,
		"aquecedor_de_agua_do_adega": AquecedorDeAguaDoAdega.comprada,
		"moinho_de_cafe_do_bar": MoinhoDeCafeDoBar.comprada,
		"forquilha_de_jardim_do_quintal": ForquilhaDeJardimDoQuintal.comprada,
		"cancelas_de_acesso_do_ponto": CancelasDeAcessoDoPonto.comprada,
		"esteca_de_sinalizacao_da_esquina": EstecaDeSinalizacaoDaEsquina.comprada,
		"climatizador_de_vinhos_do_adega": ClimatizadorDeVinhosDoAdega.comprada,
		"coador_de_papel_do_bar": CoadorDePapelDoBar.comprada,
		"pa_de_jardinagem_do_quintal": PaDeJardinagemDoQuintal.comprada,
		"guiche_de_info_do_ponto": GuicheDeInfoDoPonto.comprada,
		"faixa_de_anuncios_da_esquina": FaixaDeAnunciosDaEsquina.comprada,
		"resfriador_de_agua_do_adega": ResfriadorDeAguaDoAdega.comprada,
		"moinho_de_pimentado_do_bar": MoinhoDePimentadoDoBar.comprada,
		"regador_de_mudas_do_quintal_3883": RegadorDeMudasDoQuintalLote3883.comprada,
		"guarda_volume_do_ponto_3884": GuardaVolumeDoPontoLote3884.comprada,
		"painel_de_avisos_da_esquina": PainelDeAvisosDaEsquina.comprada,
		"termostato_de_cava_do_adega": TermostatoDeCavaDoAdega.comprada,
		"filtro_de_cha_do_bar": FiltroDeChaDoBar.comprada,
		"peneira_de_farelo_do_quintal": PeneiraDeFareloDoQuintal.comprada,
		"guiche_de_bagagem_do_ponto": GuicheDeBagagemDoPonto.comprada,
		"faixa_de_precos_da_esquina": FaixaDePrecosDaEsquina.comprada,
		"resfriador_de_vinhos_do_adega": ResfriadorDeVinhosDoAdega.comprada,
		"moedor_de_noz_moscada_do_bar": MoedorDeNozMoscadaDoBar.comprada,
		"forquilha_de_canteiro_do_quintal": ForquilhaDeCanteiroDoQuintal.comprada,
		"guiche_de_embarque_do_ponto": GuicheDeEmbarqueDoPonto.comprada,
		"painel_de_precos_da_esquina": PainelDePrecosDaEsquina.comprada,
		"termostato_de_garrafas_do_adega": TermostatoDeGarrafasDoAdega.comprada,
		"coador_de_ervas_do_bar": CoadorDeErvasDoBar.comprada,
		"peneira_de_substrato_do_quintal": PeneiraDeSubstratoDoQuintal.comprada,
		"guiche_de_passagem_do_ponto": GuicheDePassagemDoPonto.comprada,
		"faixa_de_ofertas_da_esquina": FaixaDeOfertasDaEsquina.comprada,
		"resfriador_de_cervejas_do_adega": ResfriadorDeCervejasDoAdega.comprada,
		"moedor_de_cravo_do_bar": MoedorDeCravoDoBar.comprada,
		"forquilha_de_vasos_do_quintal": ForquilhaDeVasosDoQuintal.comprada,
		"guiche_de_horarios_do_ponto": GuicheDeHorariosDoPonto.comprada,
		"painel_de_ofertas_da_esquina": PainelDeOfertasDaEsquina.comprada,
		"termostato_de_queijos_do_adega": TermostatoDeQueijosDoAdega.comprada,
		"coador_de_frutas_do_bar": CoadorDeFrutasDoBar.comprada,
		"peneira_de_areia_do_quintal": PeneiraDeAreiaDoQuintal.comprada,
		"guiche_de_atendimento_do_ponto": GuicheDeAtendimentoDoPonto.comprada,
		"faixa_de_promocoes_da_esquina": FaixaDePromocoesDaEsquina.comprada,
		"resfriador_de_sucos_do_adega": ResfriadorDeSucosDoAdega.comprada,
		"moedor_de_pimenta_do_bar_3912": MoedorDePimentaDoBarLote3912.comprada,
		"forquilha_de_canteiros_do_quintal": ForquilhaDeCanteirosDoQuintal.comprada,
		"guiche_de_embarques_do_ponto": GuicheDeEmbarquesDoPonto.comprada,
		"painel_de_promocoes_da_esquina": PainelDePromocoesDaEsquina.comprada,
		"termostato_de_vinhos_do_adega": TermostatoDeVinhosDoAdega.comprada,
		"coador_de_cha_do_bar": CoadorDeChaDoBar.comprada,
		"peneira_de_terra_do_quintal": PeneiraDeTerraDoQuintal.comprada,
		"guiche_de_passageiros_do_ponto": GuicheDePassageirosDoPonto.comprada,
		"faixa_de_destaques_da_esquina": FaixaDeDestaquesDaEsquina.comprada,
		"resfriador_de_agua_do_adega_3921": ResfriadorDeAguaDoAdegaLote3921.comprada,
		"moedor_de_ervas_do_bar": MoedorDeErvasDoBar.comprada,
		"forquilha_de_mudas_do_quintal": ForquilhaDeMudasDoQuintal.comprada,
		"guiche_de_voltas_do_ponto": GuicheDeVoltasDoPonto.comprada,
		"painel_de_destaques_da_esquina": PainelDeDestaquesDaEsquina.comprada,
		"termostato_de_cervejas_do_adega": TermostatoDeCervejasDoAdega.comprada,
		"coador_de_limao_do_bar": CoadorDeLimaoDoBar.comprada,
		"peneira_de_ervas_do_quintal": PeneiraDeErvasDoQuintal.comprada,
		"catraca_de_embarque_do_ponto": CatracaDeEmbarqueDoPonto.comprada,
		"faixa_de_avisos_da_esquina": FaixaDeAvisosDaEsquina.comprada,
		"resfriador_de_leite_do_adega": ResfriadorDeLeiteDoAdega.comprada,
		"moedor_de_gengibre_do_bar": MoedorDeGengibreDoBar.comprada,
		"forquilha_de_ervas_do_quintal": ForquilhaDeErvasDoQuintal.comprada,
		"guiche_de_horario_do_ponto": GuicheDeHorarioDoPonto.comprada,
		"painel_de_recados_da_esquina": PainelDeRecadosDaEsquina.comprada,
		"termostato_de_leite_do_adega": TermostatoDeLeiteDoAdega.comprada,
		"coador_de_gengibre_do_bar": CoadorDeGengibreDoBar.comprada,
		"peneira_de_folhas_do_quintal": PeneiraDeFolhasDoQuintal.comprada,
		"catraca_de_passagem_do_ponto": CatracaDePassagemDoPonto.comprada,
		"faixa_de_recados_da_esquina": FaixaDeRecadosDaEsquina.comprada,
		"resfriador_de_queijos_do_adega": ResfriadorDeQueijosDoAdega.comprada,
		"moedor_de_limao_do_bar": MoedorDeLimaoDoBar.comprada,
		"forquilha_de_folhas_do_quintal": ForquilhaDeFolhasDoQuintal.comprada,
		"catraca_de_saida_do_ponto": CatracaDeSaidaDoPonto.comprada,
		"painel_de_mensagens_da_esquina": PainelDeMensagensDaEsquina.comprada,
		"termostato_de_sucos_do_adega": TermostatoDeSucosDoAdega.comprada,
		"coador_de_cravo_do_bar": CoadorDeCravoDoBar.comprada,
		"peneira_de_raizes_do_quintal": PeneiraDeRaizesDoQuintal.comprada,
		"catraca_de_entrada_do_ponto": CatracaDeEntradaDoPonto.comprada,
		"faixa_de_mensagens_da_esquina": FaixaDeMensagensDaEsquina.comprada,
		"resfriador_de_manteiga_do_adega": ResfriadorDeManteigaDoAdega.comprada,
		"moedor_de_noz_do_bar": MoedorDeNozDoBar.comprada,
		"forquilha_de_raizes_do_quintal": ForquilhaDeRaizesDoQuintal.comprada,
		"catraca_de_retorno_do_ponto": CatracaDeRetornoDoPonto.comprada,
		"painel_de_comunicados_da_esquina": PainelDeComunicadosDaEsquina.comprada,
		"termostato_de_manteiga_do_adega": TermostatoDeManteigaDoAdega.comprada,
		"coador_de_noz_do_bar": CoadorDeNozDoBar.comprada,
		"peneira_de_cascas_do_quintal": PeneiraDeCascasDoQuintal.comprada,
		"catraca_de_acesso_do_ponto": CatracaDeAcessoDoPonto.comprada,
		"faixa_de_comunicados_da_esquina": FaixaDeComunicadosDaEsquina.comprada,
		"resfriador_de_iogurte_do_adega": ResfriadorDeIogurteDoAdega.comprada,
		"moedor_de_cascas_do_bar": MoedorDeCascasDoBar.comprada,
		"forquilha_de_cascas_do_quintal": ForquilhaDeCascasDoQuintal.comprada,
		"guiche_de_retorno_do_ponto": GuicheDeRetornoDoPonto.comprada,
		"painel_de_informacoes_da_esquina": PainelDeInformacoesDaEsquina.comprada,
		"termostato_de_iogurte_do_adega": TermostatoDeIogurteDoAdega.comprada,
		"coador_de_cascas_do_bar": CoadorDeCascasDoBar.comprada,
		"peneira_de_sementes_do_quintal": PeneiraDeSementesDoQuintal.comprada,
		"catraca_de_atendimento_do_ponto": CatracaDeAtendimentoDoPonto.comprada,
		"faixa_de_informacoes_da_esquina": FaixaDeInformacoesDaEsquina.comprada,
		"resfriador_de_ovos_do_adega": ResfriadorDeOvosDoAdega.comprada,
		"moedor_de_sementes_do_bar": MoedorDeSementesDoBar.comprada,
		"forquilha_de_sementes_do_quintal": ForquilhaDeSementesDoQuintal.comprada,
		"guiche_de_saida_do_ponto": GuicheDeSaidaDoPonto.comprada,
		"painel_de_noticias_da_esquina": PainelDeNoticiasDaEsquina.comprada,
		"termostato_de_ovos_do_adega": TermostatoDeOvosDoAdega.comprada,
		"coador_de_sementes_do_bar": CoadorDeSementesDoBar.comprada,
		"peneira_de_fibras_do_quintal": PeneiraDeFibrasDoQuintal.comprada,
		"catraca_de_fila_do_ponto": CatracaDeFilaDoPonto.comprada,
		"faixa_de_noticias_da_esquina": FaixaDeNoticiasDaEsquina.comprada,
		"resfriador_de_creme_do_adega": ResfriadorDeCremeDoAdega.comprada,
		"moedor_de_fibras_do_bar": MoedorDeFibrasDoBar.comprada,
		"forquilha_de_fibras_do_quintal": ForquilhaDeFibrasDoQuintal.comprada,
		"guiche_de_fila_do_ponto": GuicheDeFilaDoPonto.comprada,
		"mural_de_recados_da_esquina_3985": MuralDeRecadosDaEsquinaLote3985.comprada,
		"termostato_de_creme_do_adega": TermostatoDeCremeDoAdega.comprada,
		"coador_de_fibras_do_bar": CoadorDeFibrasDoBar.comprada,
		"peneira_de_residuos_do_quintal": PeneiraDeResiduosDoQuintal.comprada,
		"catraca_de_prioridade_do_ponto": CatracaDePrioridadeDoPonto.comprada,
		"mural_de_informacoes_da_esquina": MuralDeInformacoesDaEsquina.comprada,
		"resfriador_de_requeijao_do_adega": ResfriadorDeRequeijaoDoAdega.comprada,
		"moedor_de_graos_do_bar": MoedorDeGraosDoBar.comprada,
		"forquilha_de_residuos_do_quintal": ForquilhaDeResiduosDoQuintal.comprada,
		"guiche_de_prioridade_do_ponto": GuicheDePrioridadeDoPonto.comprada,
		"mural_de_noticias_da_esquina": MuralDeNoticiasDaEsquina.comprada,
		"termostato_de_requeijao_do_adega": TermostatoDeRequeijaoDoAdega.comprada,
		"coador_de_graos_do_bar": CoadorDeGraosDoBar.comprada,
		"peneira_de_graos_do_quintal": PeneiraDeGraosDoQuintal.comprada,
		"catraca_de_emergencia_do_ponto": CatracaDeEmergenciaDoPonto.comprada,
		"mural_de_comunicados_da_esquina": MuralDeComunicadosDaEsquina.comprada,
		"resfriador_de_ricota_do_adega": ResfriadorDeRicotaDoAdega.comprada,
		"moedor_de_cafe_do_bar": MoedorDeCafeDoBar.comprada,
		"forquilha_de_graos_do_quintal": ForquilhaDeGraosDoQuintal.comprada,
		"guiche_de_emergencia_do_ponto": GuicheDeEmergenciaDoPonto.comprada,
		"mural_de_avisos_da_esquina": MuralDeAvisosDaEsquina.comprada,
		"termostato_de_ricota_do_adega": TermostatoDeRicotaDoAdega.comprada,
		"coador_de_arroz_do_bar": CoadorDeArrozDoBar.comprada,
		"peneira_de_milho_do_quintal": PeneiraDeMilhoDoQuintal.comprada,
		"catraca_de_passageiros_do_ponto": CatracaDePassageirosDoPonto.comprada,
		"mural_de_avisos_da_esquina_4010": MuralDeAvisosDaEsquinaLote4010.comprada,
		"resfriador_de_ricota_do_adega_4011": ResfriadorDeRicotaDoAdegaLote4011.comprada,
		"moedor_de_arroz_do_bar": MoedorDeArrozDoBar.comprada,
		"forquilha_de_milho_do_quintal": ForquilhaDeMilhoDoQuintal.comprada,
		"guiche_de_passageiros_do_ponto_4014": GuicheDePassageirosDoPontoLote4014.comprada,
		"mural_de_comunicados_da_esquina_4015": MuralDeComunicadosDaEsquinaLote4015.comprada,
		"termostato_de_ricota_do_adega_4016": TermostatoDeRicotaDoAdegaLote4016.comprada,
		"coador_de_feijao_do_bar": CoadorDeFeijaoDoBar.comprada,
		"peneira_de_trigo_do_quintal": PeneiraDeTrigoDoQuintal.comprada,
		"catraca_de_embarque_do_ponto_4019": CatracaDeEmbarqueDoPontoLote4019.comprada,
		"mural_de_noticias_da_esquina_4020": MuralDeNoticiasDaEsquinaLote4020.comprada,
		"resfriador_de_queijo_do_adega": ResfriadorDeQueijoDoAdega.comprada,
		"moedor_de_feijao_do_bar": MoedorDeFeijaoDoBar.comprada,
		"forquilha_de_trigo_do_quintal": ForquilhaDeTrigoDoQuintal.comprada,
		"guiche_de_embarque_do_ponto_4024": GuicheDeEmbarqueDoPontoLote4024.comprada,
		"faixa_de_noticias_da_esquina_4025": FaixaDeNoticiasDaEsquinaLote4025.comprada,
		"termostato_de_queijo_do_adega": TermostatoDeQueijoDoAdega.comprada,
		"coador_de_trigo_do_bar": CoadorDeTrigoDoBar.comprada,
		"peneira_de_feijao_do_quintal": PeneiraDeFeijaoDoQuintal.comprada,
		"catraca_de_retorno_do_ponto_4029": CatracaDeRetornoDoPontoLote4029.comprada,
		"faixa_de_noticias_da_esquina_4030": FaixaDeNoticiasDaEsquinaLote4030.comprada,
		"resfriador_de_iogurte_do_adega_4031": ResfriadorDeIogurteDoAdegaLote4031.comprada,
		"moedor_de_trigo_do_bar": MoedorDeTrigoDoBar.comprada,
		"forquilha_de_feijao_do_quintal": ForquilhaDeFeijaoDoQuintal.comprada,
		"guiche_de_retorno_do_ponto_4034": GuicheDeRetornoDoPontoLote4034.comprada,
		"mural_de_avisos_da_esquina_4035": MuralDeAvisosDaEsquinaLote4035.comprada,
		"termostato_de_iogurte_do_adega_4036": TermostatoDeIogurteDoAdegaLote4036.comprada,
		"coador_de_milho_do_bar": CoadorDeMilhoDoBar.comprada,
		"peneira_de_arroz_do_quintal": PeneiraDeArrozDoQuintal.comprada,
		"catraca_de_passageiros_do_ponto_4039": CatracaDePassageirosDoPontoLote4039.comprada,
		"mural_de_comunicados_da_esquina_4040": MuralDeComunicadosDaEsquinaLote4040.comprada,
		"resfriador_de_manteiga_do_adega_4041": ResfriadorDeManteigaDoAdegaLote4041.comprada,
		"moedor_de_milho_do_bar": MoedorDeMilhoDoBar.comprada,
		"forquilha_de_arroz_do_quintal": ForquilhaDeArrozDoQuintal.comprada,
		"guiche_de_passageiros_do_ponto_4044": GuicheDePassageirosDoPontoLote4044.comprada,
		"faixa_de_comunicados_da_esquina_4045": FaixaDeComunicadosDaEsquinaLote4045.comprada,
		"termostato_de_manteiga_do_adega_4046": TermostatoDeManteigaDoAdegaLote4046.comprada,
		"coador_de_aveia_do_bar": CoadorDeAveiaDoBar.comprada,
		"peneira_de_cevada_do_quintal": PeneiraDeCevadaDoQuintal.comprada,
		"catraca_de_embarque_do_ponto_4049": CatracaDeEmbarqueDoPontoLote4049.comprada,
		"mural_de_noticias_da_esquina_4050": MuralDeNoticiasDaEsquinaLote4050.comprada,
		"resfriador_de_queijo_do_adega_4051": ResfriadorDeQueijoDoAdegaLote4051.comprada,
		"moedor_de_aveia_do_bar": MoedorDeAveiaDoBar.comprada,
		"forquilha_de_cevada_do_quintal": ForquilhaDeCevadaDoQuintal.comprada,
		"guiche_de_embarque_do_ponto_4054": GuicheDeEmbarqueDoPontoLote4054.comprada,
		"mural_de_noticias_da_esquina_4055": MuralDeNoticiasDaEsquinaLote4055.comprada,
		"termostato_de_queijo_do_adega_4056": TermostatoDeQueijoDoAdegaLote4056.comprada,
		"coador_de_quinoa_do_bar": CoadorDeQuinoaDoBar.comprada,
		"peneira_de_linho_do_quintal": PeneiraDeLinhoDoQuintal.comprada,
		"catraca_de_embarque_do_ponto_4059": CatracaDeEmbarqueDoPontoLote4059.comprada,
		"mural_de_noticias_da_esquina_4060": MuralDeNoticiasDaEsquinaLote4060.comprada,
		"resfriador_de_queijo_do_adega_4061": ResfriadorDeQueijoDoAdegaLote4061.comprada,
		"moedor_de_quinoa_do_bar": MoedorDeQuinoaDoBar.comprada,
		"forquilha_de_linho_do_quintal": ForquilhaDeLinhoDoQuintal.comprada,
		"guiche_de_embarque_do_ponto_4064": GuicheDeEmbarqueDoPontoLote4064.comprada,
		"mural_de_noticias_da_esquina_4065": MuralDeNoticiasDaEsquinaLote4065.comprada,
		"termostato_de_queijo_do_adega_4066": TermostatoDeQueijoDoAdegaLote4066.comprada,
		"coador_de_chia_do_bar": CoadorDeChiaDoBar.comprada,
		"peneira_de_quinoa_do_quintal": PeneiraDeQuinoaDoQuintal.comprada,
		"catraca_de_embarque_do_ponto_4069": CatracaDeEmbarqueDoPontoLote4069.comprada,
		"mural_de_noticias_da_esquina_4070": MuralDeNoticiasDaEsquinaLote4070.comprada,
		"resfriador_de_queijo_do_adega_4071": ResfriadorDeQueijoDoAdegaLote4071.comprada,
		"moedor_de_chia_do_bar": MoedorDeChiaDoBar.comprada,
		"forquilha_de_quinoa_do_quintal": ForquilhaDeQuinoaDoQuintal.comprada,
		"guiche_de_embarque_do_ponto_4074": GuicheDeEmbarqueDoPontoLote4074.comprada,
		"mural_de_noticias_da_esquina_4075": MuralDeNoticiasDaEsquinaLote4075.comprada,
		"termostato_de_queijo_do_adega_4076": TermostatoDeQueijoDoAdegaLote4076.comprada,
		"coador_de_arroz_do_bar_4077": CoadorDeArrozDoBarLote4077.comprada,
		"peneira_de_feijao_do_quintal_4078": PeneiraDeFeijaoDoQuintalLote4078.comprada,
		"catraca_de_embarque_do_ponto_4079": CatracaDeEmbarqueDoPontoLote4079.comprada,
		"mural_de_noticias_da_esquina_4080": MuralDeNoticiasDaEsquinaLote4080.comprada,
		"resfriador_de_queijo_da_adega": ResfriadorDeQueijoDaAdega.comprada,
		"moedor_de_cevada_do_bar": MoedorDeCevadaDoBar.comprada,
		"forquilha_de_quinoa_do_quintal_4083": ForquilhaDeQuinoaDoQuintalLote4083.comprada,
		"guiche_de_embarque_do_ponto_4084": GuicheDeEmbarqueDoPontoLote4084.comprada,
		"faixa_de_noticias_da_esquina_4085": FaixaDeNoticiasDaEsquinaLote4085.comprada,
		"termostato_de_queijo_da_adega": TermostatoDeQueijoDaAdega.comprada,
		"coador_de_feijao_do_bar_4087": CoadorDeFeijaoDoBarLote4087.comprada,
		"peneira_de_trigo_do_quintal_4088": PeneiraDeTrigoDoQuintalLote4088.comprada,
		"catraca_de_passageiros_do_ponto_4089": CatracaDePassageirosDoPontoLote4089.comprada,
		"mural_de_avisos_da_esquina_4090": MuralDeAvisosDaEsquinaLote4090.comprada,
		"resfriador_de_iogurte_da_adega": ResfriadorDeIogurteDaAdega.comprada,
		"moedor_de_quinoa_do_bar_4092": MoedorDeQuinoaDoBarLote4092.comprada,
		"forquilha_de_linho_do_quintal_4093": ForquilhaDeLinhoDoQuintalLote4093.comprada,
		"guiche_de_passageiros_do_ponto_4094": GuicheDePassageirosDoPontoLote4094.comprada,
		"faixa_de_avisos_da_esquina_4095": FaixaDeAvisosDaEsquinaLote4095.comprada,
		"termostato_de_iogurte_da_adega": TermostatoDeIogurteDaAdega.comprada,
		"coador_de_trigo_do_bar_4097": CoadorDeTrigoDoBarLote4097.comprada,
		"peneira_de_milho_do_quintal_4098": PeneiraDeMilhoDoQuintalLote4098.comprada,
		"catraca_de_retorno_do_ponto_4099": CatracaDeRetornoDoPontoLote4099.comprada,
		"mural_de_comunicados_da_esquina_4100": MuralDeComunicadosDaEsquinaLote4100.comprada,
		"resfriador_de_manteiga_da_adega": ResfriadorDeManteigaDaAdega.comprada,
		"moedor_de_linho_do_bar": MoedorDeLinhoDoBar.comprada,
		"forquilha_de_chia_do_quintal": ForquilhaDeChiaDoQuintal.comprada,
		"guiche_de_retorno_do_ponto_4104": GuicheDeRetornoDoPontoLote4104.comprada,
		"faixa_de_comunicados_da_esquina_4105": FaixaDeComunicadosDaEsquinaLote4105.comprada,
		"termostato_de_manteiga_da_adega": TermostatoDeManteigaDaAdega.comprada,
		"coador_de_milho_do_bar_4107": CoadorDeMilhoDoBarLote4107.comprada,
		"peneira_de_aveia_do_quintal": PeneiraDeAveiaDoQuintal.comprada,
		"catraca_de_fila_do_ponto_4109": CatracaDeFilaDoPontoLote4109.comprada,
		"mural_de_informacoes_da_esquina_4110": MuralDeInformacoesDaEsquinaLote4110.comprada,
		"resfriador_de_ricota_da_adega": ResfriadorDeRicotaDaAdega.comprada,
		"moedor_de_chia_do_bar_4112": MoedorDeChiaDoBarLote4112.comprada,
		"forquilha_de_milho_do_quintal_4113": ForquilhaDeMilhoDoQuintalLote4113.comprada,
		"guiche_de_fila_do_ponto_4114": GuicheDeFilaDoPontoLote4114.comprada,
		"faixa_de_informacoes_da_esquina_4115": FaixaDeInformacoesDaEsquinaLote4115.comprada,
		"termostato_de_ricota_da_adega": TermostatoDeRicotaDaAdega.comprada,
		"coador_de_aveia_do_bar_4117": CoadorDeAveiaDoBarLote4117.comprada,
		"peneira_de_cevada_do_quintal_4118": PeneiraDeCevadaDoQuintalLote4118.comprada,
		"catraca_de_prioridade_do_ponto_4119": CatracaDePrioridadeDoPontoLote4119.comprada,
		"mural_de_recados_da_esquina_4120": MuralDeRecadosDaEsquinaLote4120.comprada,
		"resfriador_de_creme_da_adega": ResfriadorDeCremeDaAdega.comprada,
		"moedor_de_milho_do_bar_4122": MoedorDeMilhoDoBarLote4122.comprada,
		"forquilha_de_arroz_do_quintal_4123": ForquilhaDeArrozDoQuintalLote4123.comprada,
		"guiche_de_prioridade_do_ponto_4124": GuicheDePrioridadeDoPontoLote4124.comprada,
		"faixa_de_recados_da_esquina_4125": FaixaDeRecadosDaEsquinaLote4125.comprada,
		"termostato_de_creme_da_adega": TermostatoDeCremeDaAdega.comprada,
		"coador_de_cevada_do_bar": CoadorDeCevadaDoBar.comprada,
		"peneira_de_quinoa_do_quintal_4128": PeneiraDeQuinoaDoQuintalLote4128.comprada,
		"catraca_de_embarque_do_ponto_4129": CatracaDeEmbarqueDoPontoLote4129.comprada,
		"mural_de_noticias_da_esquina_4130": MuralDeNoticiasDaEsquinaLote4130.comprada,
		"resfriador_de_queijo_da_adega_4131": ResfriadorDeQueijoDaAdegaLote4131.comprada,
		"moedor_de_arroz_do_bar_4132": MoedorDeArrozDoBarLote4132.comprada,
		"forquilha_de_feijao_do_quintal_4133": ForquilhaDeFeijaoDoQuintalLote4133.comprada,
		"guiche_de_embarque_do_ponto_4134": GuicheDeEmbarqueDoPontoLote4134.comprada,
		"faixa_de_noticias_da_esquina_4135": FaixaDeNoticiasDaEsquinaLote4135.comprada,
		"termostato_de_queijo_da_adega_4136": TermostatoDeQueijoDaAdegaLote4136.comprada,
		"coador_de_quinoa_do_bar_4137": CoadorDeQuinoaDoBarLote4137.comprada,
		"peneira_de_linho_do_quintal_4138": PeneiraDeLinhoDoQuintalLote4138.comprada,
		"catraca_de_passageiros_do_ponto_4139": CatracaDePassageirosDoPontoLote4139.comprada,
		"mural_de_avisos_da_esquina_4140": MuralDeAvisosDaEsquinaLote4140.comprada,
		"resfriador_de_iogurte_da_adega_4141": ResfriadorDeIogurteDaAdegaLote4141.comprada,
		"moedor_de_feijao_do_bar_4142": MoedorDeFeijaoDoBarLote4142.comprada,
		"forquilha_de_trigo_do_quintal_4143": ForquilhaDeTrigoDoQuintalLote4143.comprada,
		"guiche_de_passageiros_do_ponto_4144": GuicheDePassageirosDoPontoLote4144.comprada,
		"faixa_de_avisos_da_esquina_4145": FaixaDeAvisosDaEsquinaLote4145.comprada,
		"termostato_de_iogurte_da_adega_4146": TermostatoDeIogurteDaAdegaLote4146.comprada,
		"calor": Calor.nivel,
		"bicos_nivel": Bicos.nivel,
		"bicos_feitos": Bicos.feitos_no_nivel,
		"clientes_memoria": Clientela.memoria,
		"clientes_reputacao": Clientela.reputacao,
		"clientes_vendas_rua": Clientela.vendas_na_rua,
		"clientes_total_vendas": Clientela.total_vendas,
		"crew_contracts": Gangue.contratados,
		"gangue_contratados": Gangue.contratados,
		"ponto_fundou_algum": PontoFumeway.fundou_algum,
		"comendador_alianca": Comendador.alianca,
		"comendador_respeito": Comendador.respeito,
		"comendador_cidade_dele": Comendador.cidade_sabidamente_dele,
		"mare_pressao": DaMare.pressao,
		"mare_dominada": DaMare.dominada,
		"mare_temporada_fechada": DaMare.temporada_fechada,
		"temporada": Temporadas.numero,
		"v6_hora": CidadeViva.hora,
		"v6_dia": CidadeViva.dia,
		"v6_clima": CidadeViva.clima,
		"v6_area": CidadeViva.area_atual,
		"v6_acoes": CidadeViva.acoes,
		"v6_reputacao": CidadeViva.reputacao,
		"serra_nivel": SerraDaCidade.nivel,
		"serra_reputacao": SerraDaCidade.reputacao,
		"serra_concluidas": SerraDaCidade.concluidas,
		"serra_missao_ativa": SerraDaCidade.missao_ativa,
		"serra_conversa": SerraDaCidade.conversa_atual,
		"serra_conversadas": SerraDaCidade.conversadas,
		"serra_conversa_aberta": SerraDaCidade.conversa_aberta,
		"serra_secundarias": MissoesSecundariasDaSerra.concluidas,
		"serra_entregas": SerraDaCidade.entregas_concluidas,
		"farol_serra": FarolDaSerra.comprado,
		"mapa_mirante": MapaMiranteSerra.comprado,
		"vendedora_serra": VendedoraDaSerra.comprada,
		"gerente_ativo": GerenteDaFaccao.ativo,
		"gerente_lucro": GerenteDaFaccao.lucro_total,
		"gerente_vendas_arma": GerenteDaFaccao.vendas_arma,
		"pvp_smoke": GuerraDaFaccao.vitorias_smoke,
		"pvp_damare": GuerraDaFaccao.vitorias_damare,
		"policia_orgao": Policial.orgao,
		"policia_patente": Policial.patente,
		"policia_funcao": Policial.funcao,
		"chefaos_alianca": HierarquiaDeChefaos.alianca,
		"chefaos_estoque": HierarquiaDeChefaos.estoque,
		"chefaos_missao": HierarquiaDeChefaos.missao_atual,
		"chefaos_missoes": HierarquiaDeChefaos.missoes_concluidas,
		"chefaos_respeito": HierarquiaDeChefaos.respeito,
		"chefaos_lado_final": HierarquiaDeChefaos.lado_final,
		"chefaos_trabalhadores": HierarquiaDeChefaos.trabalhadores_contratados,
		"chefaos_atribuicoes": HierarquiaDeChefaos.trabalhos_atribuidos,
		"chefaos_trabalhos_feitos": HierarquiaDeChefaos.trabalhos_feitos,
		"smoke_inventario": SmokeNPC.inventario,
		"smoke_modificacoes": SmokeNPC.modificacoes,
		"smoke_empregos": SmokeNPC.empregos_feitos,
		"elenco_indice": ElencoSemirrealista.indice,
		"desafios_dia": DesafiosDiarios.dia,
		"desafios_sequencia": DesafiosDiarios.sequencia,
		"desafios_progresso": DesafiosDiarios.progresso,
		"desafios_reclamadas": DesafiosDiarios.reclamadas,
		"campanha_capitulo": CampanhaDaBrisa.capitulo,
		"campanha_concluidos": CampanhaDaBrisa.concluidos,
		"campanha_respeito": CampanhaDaBrisa.respeito,
		"campanha_escolhas": CampanhaDaBrisa.escolhas,
		"campanha_opcao_ativa": CampanhaDaBrisa.opcao_ativa,
		"campanha_diario": CampanhaDaBrisa.entradas,
		"lar_upgrades": LarDoNino.upgrades,
		"finais": FinalDaBrisa.finais,
		"inicio_cadeia": FinalDaBrisa.inicio_cadeia,
		"bonds": Vinculos.niveis,
		"vinculos": Vinculos.niveis,
		"moradia": Moradias.atual,
		"garagem_carro": GaragemDoNino.carro_comprado,
		"garagem_motor": GaragemDoNino.motor_aprimorado,
		"garagem_som": GaragemDoNino.som_instalado,
		"garagem_pecas": GaragemDoNino.pecas_adicionais,
		"veiculos_estados": Veiculos.estados,
		"garagem_cidade": GaragemDaCidade.estado_save(),
		"investigacao": Investigacao.estado_save(),
		"contratos_ilegais": ContratosIlegais.estado_save(),
		"corridas_ilegais": CorridasIlegais.estado_save(),
		"clube_da_luta": ClubeDaLuta.estado_save(),
		"leiloes": LeiloesDaCidade.estado_save(),
		"fiado_divida": FiadoDoCorredor.divida,
		"fiado_principal": FiadoDoCorredor.principal,
		"fazenda_ciclos": FazendaDoPonto.ciclos,
		"atacado_lotes": LoteDoAtacado.lotes_vendidos,
		"vip_entregas": ClienteVip.entregas,
		"contratos_fechados": ContratosDoChefao.contratados,
		"vizinho_denuncias": VizinhoDedoDuro.denuncias,
		"dicas_vistas": DicasDaQuebrada.vistas,
		"placas": PlacasDeBrisa.coletadas,
		"cofre": CofreDoPonto.valor,
	}
	var ponto := get_node_or_null("../PontoDaQuadra")
	if ponto != null:
		dados["ponto_fundado"] = ponto.fundado
		dados["ponto_nome"] = ponto.nome_do_ponto
	var quintal := get_node_or_null("../QuintalDoTrailer")
	if quintal != null:
		dados["quintal_estado"] = quintal.estado
		dados["quintal_regas"] = quintal.regas
	var player := get_tree().get_first_node_in_group("Player")
	if player != null and player is Node3D:
		dados["posicao"] = [player.position.x, player.position.y, player.position.z]
	return dados

func salvar() -> void:
	var arquivo := FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	if arquivo == null:
		return
	arquivo.store_string(JSON.stringify(coletar()))

func carregar() -> void:
	if not FileAccess.file_exists(SAVE_PATH):
		return
	var arquivo := FileAccess.open(SAVE_PATH, FileAccess.READ)
	if arquivo == null:
		return
	var dados: Variant = JSON.parse_string(arquivo.get_as_text())
	if typeof(dados) != TYPE_DICTIONARY:
		return
	if int(dados.get("save_version", 0)) not in VERSOES_ACEITAS:
		return
	Grana.grana = int(dados.get("grana", 0))
	Grana.grana_suja = int(dados.get("grana_suja", 0))
	Grana.brisa = int(dados.get("brisa", 0))
	Grana.diamantes = maxi(int(dados.get("diamantes", 0)), 0)
	Grana.sementes = int(dados.get("sementes", 0))
	MochilaTermica.comprada = bool(dados.get("mochila", false))
	CorrenteDaBoca.seguidas = int(dados.get("corrente", 0))
	CorrenteDaBoca.recorde = int(dados.get("corrente_recorde", 0))
	AdegaDoSet.estoque = int(dados.get("adega", 0))
	FmPirata.comprada = bool(dados.get("fm", false))
	FmPirata.propagandas = int(dados.get("fm_propagandas", 0))
	BoletimDoSet.boletins_fechados = int(dados.get("boletins", 0))
	CachorroDoQuintal.adotada = bool(dados.get("cachorro", false))
	BanqueteDoSet.banquetes = int(dados.get("banquetes", 0))
	MutiraoDaFaxina.mutiroes = int(dados.get("mutiroes", 0))
	SeguroDoSet.cobertura = bool(dados.get("seguro", false))
	SeguroDoSet.apolices = int(dados.get("apolices", 0))
	EstatuaDoSet.construida = bool(dados.get("estatua", false))
	Bicos.faxinas = int(dados.get("faxinas", 0))
	CadeadoDaMochila.instalado = bool(dados.get("cadeado", false))
	BarDoPixote.compras_no_bar = int(dados.get("compras_no_bar", 0))
	RotaDaMoto.comprada = bool(dados.get("rota", false))
	AduboDoPeixeiro.ativo = bool(dados.get("adubo", false))
	CameraDoQuintal.instalada = bool(dados.get("camera", false))
	ContratoDaDona.assinado = bool(dados.get("contrato", false))
	GuildaDosMotos.filiada = bool(dados.get("guilda", false))
	RifaDoSet.bilhetes = int(dados.get("rifas", 0))
	RifaDoSet.premios = int(dados.get("rifas_ganhas", 0))
	AcordoDaMare.firmado = bool(dados.get("acordo", false))
	SegundoAndar.construido = bool(dados.get("andar", false))
	VozDoChefao.instalada = bool(dados.get("voz", false))
	Bicos.cobradas = int(dados.get("cobradas", 0))
	Bicos.zeladas = int(dados.get("zeladas", 0))
	BocaDoCorredor.fechada = bool(dados.get("boca", false))
	BoneAbaReta.comprado = bool(dados.get("bone", false))
	CarteiraFalsa.comprada = bool(dados.get("carteira", false))
	PanelaDePressao.comprada = bool(dados.get("panela", false))
	PacoteDoDede.fechado = bool(dados.get("dede", false))
	FidelidadeDaEsquina.comprado = bool(dados.get("fidelidade", false))
	SacolaDoCorredor.comprada = bool(dados.get("sacola", false))
	FarolDeLed.comprado = bool(dados.get("farol", false))
	VentiladorDoQuintal.comprado = bool(dados.get("ventilador", false))
	AmuletoDaMadrinha.comprado = bool(dados.get("amuleto", false))
	AntenaNovinha.comprada = bool(dados.get("antena", false))
	CadernetaDoFiado.comprada = bool(dados.get("caderneta", false))
	AdvogadoDoSet.contratado = bool(dados.get("advogado", false))
	BalancaDePrecisao.comprada = bool(dados.get("balanca", false))
	FitaDePiso.comprada = bool(dados.get("fita", false))
	SinoDaPorta.comprado = bool(dados.get("sino", false))
	SinoDaPorta.duplas = int(dados.get("sinos", 0))
	VelaDoAltar.comprada = bool(dados.get("vela", false))
	CapuzDoSilencio.comprado = bool(dados.get("capuz", false))
	NomeNaRua.comprado = bool(dados.get("nome", false))
	CaixaDeSomDoSet.comprada = bool(dados.get("caixa", false))
	SinalDoComendador.comprado = bool(dados.get("sinal", false))
	LampiaoDoQuintal.comprado = bool(dados.get("lampiao", false))
	TermometroDoCorredor.comprado = bool(dados.get("termometro", false))
	CarteiraDeVeludo.comprada = bool(dados.get("veludo", false))
	ChaveDoVaral.comprada = bool(dados.get("varal", false))
	ColeteDoVaranda.comprado = bool(dados.get("colete", false))
	CopoDoPandao.comprado = bool(dados.get("copo", false))
	CordaoDeOuro.comprado = bool(dados.get("cordao", false))
	ApitoDoVigia.comprado = bool(dados.get("apito", false))
	PoteDoCofre.comprado = bool(dados.get("pote", false))
	CartaoDoTaxi.comprado = bool(dados.get("cartao_taxi", false))
	BilhetePremiado.comprado = bool(dados.get("bilhete_premiado", false))
	GravataDoFechamento.comprado = bool(dados.get("gravata", false))
	GeloSecoDaFesta.comprado = bool(dados.get("gelo_seco", false))
	PeneiraDeTela.comprada = bool(dados.get("peneira", false))
	ValvulaNova.comprada = bool(dados.get("valvula", false))
	BagDeLona.comprada = bool(dados.get("bag_lona", false))
	GritoDaPraca.comprado = bool(dados.get("grito", false))
	BolsaCosturada.comprada = bool(dados.get("bolsa", false))
	ApostilaDaPraca.comprada = bool(dados.get("apostila", false))
	GarrafaDoRecado.comprada = bool(dados.get("garrafa", false))
	LuvaDeCouro.comprada = bool(dados.get("luva", false))
	EstojoDoCobrador.comprado = bool(dados.get("estojo", false))
	ChaveiroDoSindicato.comprado = bool(dados.get("chaveiro", false))
	FoneDoPinho.comprado = bool(dados.get("fone", false))
	CaixaDeGelo.comprada = bool(dados.get("gelo", false))
	TapeteDaPorta.comprado = bool(dados.get("tapete", false))
	SobremesaDaVo.comprada = bool(dados.get("sobremesa", false))
	DadoDoVinte.comprado = bool(dados.get("dado", false))
	CapaDeChuva.comprada = bool(dados.get("capa", false))
	LancheDaGalera.comprado = bool(dados.get("lanche", false))
	PlacaDeCobre.comprada = bool(dados.get("placa", false))
	ColeteDaGuilda.comprado = bool(dados.get("colete_guilda", false))
	RadinhoDaBoca.comprado = bool(dados.get("radinho", false))
	TorneiraDoQuintal.comprada = bool(dados.get("torneira", false))
	LuvaDeJardinagem.comprada = bool(dados.get("luva_jardinagem", false))
	SeloDaApolice.comprada = bool(dados.get("selo", false))
	KitDoNitro.comprada = bool(dados.get("nitro", false))
	RelogioDaVo.comprada = bool(dados.get("relogio", false))
	CamisetaDoSet.comprada = bool(dados.get("camiseta", false))
	FardoDoAtacado.comprada = bool(dados.get("fardo", false))
	BuzinaDoCorre.comprada = bool(dados.get("buzina", false))
	FichaDoCorredor.comprada = bool(dados.get("ficha", false))
	IsqueiroDaEsquina.comprada = bool(dados.get("isqueiro", false))
	GeladeiraDoPonto.comprada = bool(dados.get("geladeira", false))
	CaixaDeSomDoSetDoBaile.comprada = bool(dados.get("caixa_som", false))
	TernoDoNino.no_corpo = bool(dados.get("terno", false))
	SobretudoDoCorre.no_corpo = bool(dados.get("sobretudo", false))
	QuadroDoFundador.pendurado = bool(dados.get("quadro", false))
	SofaDaSede.comprada = bool(dados.get("sofa_sede", false))
	LuvaDoChefao.comprada = bool(dados.get("luva_chefao", false))
	ChaveiroDaApolice.comprada = bool(dados.get("chaveiro_apolice", false))
	MoedaDoReves.comprada = bool(dados.get("moeda_reves", false))
	ChineloDaPlaca.comprada = bool(dados.get("chinelo_placa", false))
	GalaoDoOleo.comprada = bool(dados.get("galao_oleo", false))
	CopinhoDoEvento.comprada = bool(dados.get("copinho_evento", false))
	TampaDoCofre.comprada = bool(dados.get("tampa_cofre", false))
	AntenaDoSom.comprada = bool(dados.get("antena_som", false))
	FarolDeNeblina.comprada = bool(dados.get("farol_neblina", false))
	ConfeteDaVirada.comprada = bool(dados.get("confete_virada", false))
	CanetaDaRifa.comprada = bool(dados.get("caneta_rifa", false))
	PaleteDoArmazem.comprada = bool(dados.get("palete_armazem", false))
	PapeleiraDoBalcao.comprada = bool(dados.get("papeleira_balcao", false))
	CarbonoDoAcordo.comprada = bool(dados.get("carbono_acordo", false))
	GavetaDoTroco.comprada = bool(dados.get("gaveta_troco", false))
	FlorinteDaSala.comprada = bool(dados.get("florinte_sala", false))
	ApitoDoMestre.comprado = bool(dados.get("apito_mestre", false))
	BalaDeMenta.comprada = bool(dados.get("bala_de_menta", false))
	CestaDoCuidador.comprada = bool(dados.get("cesta_do_cuidador", false))
	BarricaDaRoca.comprada = bool(dados.get("barrica_da_roca", false))
	RegadorDeCobre.comprado = bool(dados.get("regador_de_cobre", false))
	AbaDaBanca.comprada = bool(dados.get("aba_da_banca", false))
	AmpulhetaDoBar.comprada = bool(dados.get("ampulheta_do_bar", false))
	PortaIsopor.comprada = bool(dados.get("porta_isopor", false))
	BauDaMoto.comprado = bool(dados.get("bau_da_moto", false))
	FiltroDeBarro.comprado = bool(dados.get("filtro_de_barro", false))
	CasacoDoDespachante.comprado = bool(dados.get("casaco_do_despachante", false))
	TrevoDeQuatroFolhas.comprado = bool(dados.get("trevo_de_quatro_folhas", false))
	LataDeTinta.comprada = bool(dados.get("lata_de_tinta", false))
	FunilDeZinco.comprado = bool(dados.get("funil_de_zinco", false))
	CoximDoEvento.comprado = bool(dados.get("coxim_do_evento", false))
	FitaDeCetim.comprado = bool(dados.get("fita_de_cetim", false))
	AromatizanteDoTaxi.comprado = bool(dados.get("aromatizante_do_taxi", false))
	PanoDoCofre.comprado = bool(dados.get("pano_do_cofre", false))
	CartuchoDaRifa.comprado = bool(dados.get("cartucho_da_rifa", false))
	CeraDaCarroceria.comprado = bool(dados.get("cera_da_carroceria", false))
	BalancaDoQuiosque.comprado = bool(dados.get("balanca_do_quiosque", false))
	CordaDoFardo.comprado = bool(dados.get("corda_do_fardo", false))
	PalhaDeAco.comprado = bool(dados.get("palha_de_aco", false))
	CarimboDaFirma.comprado = bool(dados.get("carimbo_da_firma", false))
	CanetinhaDoBoletim.comprado = bool(dados.get("canetinha_do_boletim", false))
	VentinhoDaVirada.comprado = bool(dados.get("ventinho_da_virada", false))
	PingenteDoChefao.comprado = bool(dados.get("pingente_do_chefao", false))
	GuardanapoDaSede.comprado = bool(dados.get("guardanapo_da_sede", false))
	PortaRetratoDaSala.comprado = bool(dados.get("porta_retrato_da_sala", false))
	LuminosoDoBar.comprado = bool(dados.get("luminoso_do_bar", false))
	ToalhaDaAdega.comprado = bool(dados.get("toalha_da_adega", false))
	CapaDeChuvaDoFrete.comprado = bool(dados.get("capa_de_chuva_do_frete", false))
	FitaDeLuzDoBaile.comprado = bool(dados.get("fita_de_luz_do_baile", false))
	PingenteDaVitrine.comprado = bool(dados.get("pingente_da_vitrine", false))
	MochilaDaApolice.comprado = bool(dados.get("mochila_da_apolice", false))
	PataDaSorte.comprado = bool(dados.get("pata_da_sorte", false))
	PincelDaRisca.comprado = bool(dados.get("pincel_da_risca", false))
	BicoDaTinta.comprado = bool(dados.get("bico_da_tinta", false))
	CerdinhaDoCanteiro.comprado = bool(dados.get("cerdinha_do_canteiro", false))
	PastilhaDaEsquina.comprado = bool(dados.get("pastilha_da_esquina", false))
	ToalhinhaDaBanca.comprado = bool(dados.get("toalhinha_da_banca", false))
	EspiralDoZelador.comprado = bool(dados.get("espiral_do_zelador", false))
	PendriveDaPlaylist.comprado = bool(dados.get("pendrive_da_playlist", false))
	PoteDeBiscoitoDaSede.comprado = bool(dados.get("pote_de_biscoito_da_sede", false))
	BobinaDoCaixa.comprada = bool(dados.get("bobina_do_caixa", false))
	AlmofadaDoCarimbo.comprada = bool(dados.get("almofada_do_carimbo", false))
	VentosaDoPainel.comprada = bool(dados.get("ventosa_do_painel", false))
	GloboDaPista.comprado = bool(dados.get("globo_da_pista", false))
	EstepeDaRoca.comprado = bool(dados.get("estepe_da_roca", false))
	LupaDaClausula.comprada = bool(dados.get("lupa_da_clausula", false))
	PapelaoDoLote.comprado = bool(dados.get("papelao_do_lote", false))
	ReguaDaMargem.comprada = bool(dados.get("regua_da_margem", false))
	TigelaDoSaque.comprada = bool(dados.get("tigela_do_saque", false))
	PizarraDoBar.comprada = bool(dados.get("pizarra_do_bar", false))
	FaixaRefletivaDoFrete.comprada = bool(dados.get("faixa_refletiva_do_frete", false))
	BandejaDaSede.comprada = bool(dados.get("bandeja_da_sede", false))
	EncostoDoBanco.comprada = bool(dados.get("encosto_do_banco", false))
	CarrinhoDeFeira.comprada = bool(dados.get("carrinho_de_feira", false))
	PrateleiraDoFiado.comprada = bool(dados.get("prateleira_do_fiado", false))
	VentiladorDaGaragem.comprada = bool(dados.get("ventilador_da_garagem", false))
	CortinaDoBaile.comprada = bool(dados.get("cortina_do_baile", false))
	FitaGomada.comprada = bool(dados.get("fita_gomada", false))
	GrampeadorDaMesa.comprada = bool(dados.get("grampeador_da_mesa", false))
	PaleteDoAtacado.comprada = bool(dados.get("palete_do_atacado", false))
	ApontadorDoBoletim.comprada = bool(dados.get("apontador_do_boletim", false))
	CarteirinhaDoCofre.comprada = bool(dados.get("carteirinha_do_cofre", false))
	PortaCoposDaSede.comprada = bool(dados.get("porta_copos_da_sede", false))
	CasquinhaDoBar.comprada = bool(dados.get("casquinha_do_bar", false))
	AmendoimDoBar.comprada = bool(dados.get("amendoim_do_bar", false))
	CampoDeTrigoDaVila.comprada = bool(dados.get("campo_de_trigo_da_vila", false))
	VentoNaPlantation.comprada = bool(dados.get("vento_na_plantacao", false))
	DouradoDaVila.comprada = bool(dados.get("por_do_sol_da_vila", false))
	PosFxTela.comprada = bool(dados.get("posfx_tela", false))
	PlacaSmokeWayDoPonto.comprada = bool(dados.get("placa_smoke_way_do_ponto", false))
	OrelhaoDoPonto.comprada = bool(dados.get("orelhao_do_ponto", false))
	BalancaDaAdega.comprada = bool(dados.get("balanca_da_adega", false))
	CaixaDeCorreioDaEsquina.comprada = bool(dados.get("caixa_de_correio_da_esquina", false))
	GeladeiraDoBar.comprada = bool(dados.get("geladeira_do_bar", false))
	BarrilDeGeloDoPonto.comprada = bool(dados.get("barril_de_gelo_do_ponto", false))
	ToalhaVermelhaDoBar.comprada = bool(dados.get("toalha_vermelha_do_bar", false))
	BicicletaDaEsquina.comprada = bool(dados.get("bicicleta_da_esquina", false))
	BaldeDaAdega.comprada = bool(dados.get("balde_da_adega", false))
	PiaDoQuintal.comprada = bool(dados.get("pia_do_quintal", false))
	RadioDoPonto.comprada = bool(dados.get("radio_do_ponto", false))
	JukeboxDoBar.comprada = bool(dados.get("jukebox_do_bar", false))
	BolaDeGudeDaEsquina.comprada = bool(dados.get("bola_de_gude_da_esquina", false))
	VelaDaAdega.comprada = bool(dados.get("vela_da_adega", false))
	MesaDoQuintal.comprada = bool(dados.get("mesa_do_quintal", false))
	PrateleiraDoPonto.comprada = bool(dados.get("prateleira_do_ponto", false))
	PortaChavesDoBar.comprada = bool(dados.get("porta_chaves_do_bar", false))
	FloreiraDaEsquina.comprada = bool(dados.get("floreira_da_esquina", false))
	PortaGuardanapoDaAdega.comprada = bool(dados.get("porta_guardanapo_da_adega", false))
	VassouraDoQuintal.comprada = bool(dados.get("vassoura_do_quintal", false))
	MuralDeAvisosDoPonto.comprada = bool(dados.get("mural_de_avisos_do_ponto", false))
	PlacaDeSaidaDoBar.comprada = bool(dados.get("placa_de_saida_do_bar", false))
	LixeiraDaEsquina.comprada = bool(dados.get("lixeira_da_esquina", false))
	CumbucaDaAdega.comprada = bool(dados.get("cumbuca_da_adega", false))
	PortaoNovoDoQuintal.comprada = bool(dados.get("portao_novo_do_quintal", false))
	VentiladorDeTetoDoPonto.comprada = bool(dados.get("ventilador_de_teto_do_ponto", false))
	EspelhoDoBar.comprada = bool(dados.get("espelho_do_bar", false))
	FerraduraDaEsquina.comprada = bool(dados.get("ferradura_da_esquina", false))
	CestoDeVimeDaAdega.comprada = bool(dados.get("cesto_de_vime_da_adega", false))
	ComedouroDoQuintal.comprada = bool(dados.get("comedouro_do_quintal", false))
	QuadroDoTimeDoPonto.comprada = bool(dados.get("quadro_do_time_do_ponto", false))
	AbridorDeParedeDoBar.comprada = bool(dados.get("abridor_de_parede_do_bar", false))
	GuitarraDaEsquina.comprada = bool(dados.get("guitarra_da_esquina", false))
	AbajurDaAdega.comprada = bool(dados.get("abajur_da_adega", false))
	CadeiraDeBalancoDoQuintal.comprada = bool(dados.get("cadeira_de_balanco_do_quintal", false))
	EspiralDoPonto.comprada = bool(dados.get("espiral_do_ponto", false))
	PalpiteiroDoBar.comprada = bool(dados.get("palpiteiro_do_bar", false))
	GrafiteDaEsquina.comprada = bool(dados.get("grafite_da_esquina", false))
	TampaDeBarroDaAdega.comprada = bool(dados.get("tampa_de_barro_da_adega", false))
	RegadorDoQuintal.comprada = bool(dados.get("regador_do_quintal", false))
	LivroDeContasDoPonto.comprada = bool(dados.get("livro_de_contas_do_ponto", false))
	CortininhaDoBar.comprada = bool(dados.get("cortininha_do_bar", false))
	TabuleiroDeDamaDaEsquina.comprada = bool(dados.get("tabuleiro_de_dama_da_esquina", false))
	ViolaDaAdega.comprada = bool(dados.get("viola_da_adega", false))
	BancoDeTroncoDoQuintal.comprada = bool(dados.get("banco_de_tronco_do_quintal", false))
	PortaBilheteDoPonto.comprada = bool(dados.get("porta_bilhete_do_ponto", false))
	QuadroDeRecordeDoBar.comprada = bool(dados.get("quadro_de_recorde_do_bar", false))
	FaixaDePedestreDaEsquina.comprada = bool(dados.get("faixa_de_pedestre_da_esquina", false))
	GarrafaoDeVidroDaAdega.comprada = bool(dados.get("garrafao_de_vidro_da_adega", false))
	CaminhoDePedraDoQuintal.comprada = bool(dados.get("caminho_de_pedra_do_quintal", false))
	PadeiraDoPonto.comprada = bool(dados.get("padeira_do_ponto", false))
	PortaDentesDoBar.comprada = bool(dados.get("porta_dentes_do_bar", false))
	CampainhaDaEsquina.comprada = bool(dados.get("campainha_da_esquina", false))
	CasticalDaAdega.comprada = bool(dados.get("castical_da_adega", false))
	LampiaoDeQueroseneDoQuintal.comprada = bool(dados.get("lampiao_de_querosene_do_quintal", false))
	BandeijaDoPonto.comprada = bool(dados.get("bandeija_do_ponto", false))
	CestoDeLataDoBar.comprada = bool(dados.get("cesto_de_lata_do_bar", false))
	CaixaDaguaDaEsquina.comprada = bool(dados.get("caixa_dagua_da_esquina", false))
	PortaTampaDaAdega.comprada = bool(dados.get("porta_tampa_da_adega", false))
	PedraDaSorteDoQuintal.comprada = bool(dados.get("pedra_da_sorte_do_quintal", false))
	FerroDePassarDoPonto.comprada = bool(dados.get("ferro_de_passar_do_ponto", false))
	BolaDeBilharDoBar.comprada = bool(dados.get("bola_de_bilhar_do_bar", false))
	PlantaPenduradaDaEsquina.comprada = bool(dados.get("planta_pendurada_da_esquina", false))
	CepoDeCorteDaAdega.comprada = bool(dados.get("cepo_de_corte_da_adega", false))
	PortaFerramentaDoQuintal.comprada = bool(dados.get("porta_ferramenta_do_quintal", false))
	CoadorDePanoDoPonto.comprada = bool(dados.get("coador_de_pano_do_ponto", false))
	PortaGuardanapoDoBar.comprada = bool(dados.get("porta_guardanapo_do_bar", false))
	PontoDeOnibusDaEsquina.comprada = bool(dados.get("ponto_de_onibus_da_esquina", false))
	RadioVelhoDaAdega.comprada = bool(dados.get("radio_velho_da_adega", false))
	TanqueDeLavarDoQuintal.comprada = bool(dados.get("tanque_de_lavar_do_quintal", false))
	CadernoDeEncomendaDoPonto.comprada = bool(dados.get("caderno_de_encomenda_do_ponto", false))
	PortaCanudosDoBar.comprada = bool(dados.get("porta_canudos_do_bar", false))
	OrelhaoDaEsquina.comprada = bool(dados.get("orelhao_da_esquina", false))
	BarrilDeVinagreDaAdega.comprada = bool(dados.get("barril_de_vinagre_da_adega", false))
	GalinhaCaipiraDoQuintal.comprada = bool(dados.get("galinha_caipira_do_quintal", false))
	GarrafaTermicaDoPonto.comprada = bool(dados.get("garrafa_termica_do_ponto", false))
	SinucaDeLataDoBar.comprada = bool(dados.get("sinuca_de_lata_do_bar", false))
	BancaDeJornalDaEsquina.comprada = bool(dados.get("banca_de_jornal_da_esquina", false))
	PingenteDeAlhoDaAdega.comprada = bool(dados.get("pingente_de_alho_da_adega", false))
	ChiqueiroDoQuintal.comprada = bool(dados.get("chiqueiro_do_quintal", false))
	PoteDeCanelaDoPonto.comprada = bool(dados.get("pote_de_canela_do_ponto", false))
	LousaDeGizDoBar.comprada = bool(dados.get("lousa_de_giz_do_bar", false))
	BombaDeGasolinaDaEsquina.comprada = bool(dados.get("bomba_de_gasolina_da_esquina", false))
	RedeDeDescansoDaAdega.comprada = bool(dados.get("rede_de_descanso_da_adega", false))
	CisternaDoQuintal.comprada = bool(dados.get("cisterna_do_quintal", false))
	HortaDaVovoDoQuintal.comprada = bool(dados.get("horta_da_vovo_do_quintal", false))
	BancoDePracaDoPonto.comprada = bool(dados.get("banco_de_praca_do_ponto", false))
	EstanteDeGarrafasDaAdega.comprada = bool(dados.get("estante_de_garrafas_da_adega", false))
	PosteDeLuzDaEsquina.comprada = bool(dados.get("poste_de_luz_da_esquina", false))
	FliperamaDoBar.comprada = bool(dados.get("fliperama_do_bar", false))
	VaralDeRoupaDoQuintal.comprada = bool(dados.get("varal_de_roupa_do_quintal", false))
	TonelDouradoDaAdega.comprada = bool(dados.get("tonel_dourado_da_adega", false))
	LanternaVerdeDaEsquina.comprada = bool(dados.get("lanterna_verde_da_esquina", false))
	CavaquinhoDoBar.comprada = bool(dados.get("cavaquinho_do_bar", false))
	RedeDeDescansoDoQuintal.comprada = bool(dados.get("rede_de_descanso_do_quintal", false))
	BalcaoDeFumewayDoPonto.comprada = bool(dados.get("balcao_de_fumeway_do_ponto", false))
	BarrilDeCarvalhoDaAdega.comprada = bool(dados.get("barril_de_carvalho_da_adega", false))
	CaixaDeSomDaEsquina.comprada = bool(dados.get("caixa_de_som_da_esquina", false))
	PlacaDeNeonDoBar.comprada = bool(dados.get("placa_de_neon_do_bar", false))
	CercaDeMadeiraDoQuintal.comprada = bool(dados.get("cerca_de_madeira_do_quintal", false))
	DouradoDaVila.comprada = bool(dados.get("por_do_sol_da_vila", false))
	CintaDaCargaDoFrete.comprada = bool(dados.get("cinta_da_carga_do_frete", false))
	TecidoDoTetoDoTaxi.comprada = bool(dados.get("tecido_do_teto_do_taxi", false))
	BalancaDigitalDoMercado.comprada = bool(dados.get("balanca_digital_do_mercado", false))
	SinetaDoFiado.comprada = bool(dados.get("sineta_do_fiado", false))
	MangueiraDaGaragem.comprada = bool(dados.get("mangueira_da_garagem", false))
	EstroboscopioDoBaile.comprada = bool(dados.get("estroboscopio_do_baile", false))
	FitaMetricaDaEncomenda.comprada = bool(dados.get("fita_metrica_da_encomenda", false))
	EtiqueteiraDosContratos.comprada = bool(dados.get("etiqueteira_dos_contratos", false))
	BandejaDeGondolaDoAtacado.comprada = bool(dados.get("bandeja_de_gondola_do_atacado", false))
	FicharioDoBoletim.comprada = bool(dados.get("fichario_do_boletim", false))
	EstanteDaAdega.comprada = bool(dados.get("estante_da_adega", false))
	LampadaDaPlaca.comprada = bool(dados.get("lampada_da_placa", false))
	FiltroDoOleo.comprada = bool(dados.get("filtro_do_oleo", false))
	LanternaDoSeguro.comprada = bool(dados.get("lanterna_do_seguro", false))
	TrevoDaSorte.comprada = bool(dados.get("trevo_da_sorte", false))
	AlmofadaDaSala.comprada = bool(dados.get("almofada_da_sala", false))
	LuminariaDoEvento.comprada = bool(dados.get("luminaria_do_evento", false))
	GavetaDaRifa.comprada = bool(dados.get("gaveta_da_rifa", false))
	CachimboDoChefao.comprada = bool(dados.get("cachimbo_do_chefao", false))
	CaixaSomDaBanca.comprada = bool(dados.get("caixa_som_da_banca", false))
	EspantalhoDoQuintal.comprada = bool(dados.get("espantalho_do_quintal", false))
	BaldeDoZelador.comprada = bool(dados.get("balde_do_zelador", false))
	BancoDaEsquina.comprada = bool(dados.get("banco_da_esquina", false))
	FosforoDaEsquina.comprada = bool(dados.get("fosforo_da_esquina", false))
	FitaDaVirada.comprada = bool(dados.get("fita_da_virada", false))
	CoadorDaSede.comprada = bool(dados.get("coador_da_sede", false))
	CanetaDoBoletim.comprada = bool(dados.get("caneta_do_boletim", false))
	TacaDaAdega.comprada = bool(dados.get("taca_da_adega", false))
	PregosDaPlaca.comprada = bool(dados.get("pregos_da_placa", false))
	VaretaDoOleo.comprada = bool(dados.get("vareta_do_oleo", false))
	FunilDoOleo.comprada = bool(dados.get("funil_do_oleo", false))
	PeneiraDoOleo.comprada = bool(dados.get("peneira_do_oleo", false))
	CoadorDoOleo.comprada = bool(dados.get("coador_do_oleo", false))
	BaldeDoOleo.comprada = bool(dados.get("balde_do_oleo", false))
	BorraDoOleo.comprada = bool(dados.get("borra_do_oleo", false))
	BicoDoOleo.comprada = bool(dados.get("bico_do_oleo", false))
	PanoDoOleo.comprada = bool(dados.get("pano_do_oleo", false))
	TampaDoOleo.comprada = bool(dados.get("tampa_do_oleo", false))
	SifaoDoOleo.comprada = bool(dados.get("sifao_do_oleo", false))
	GuardaChuvaDoSeguro.comprada = bool(dados.get("guarda_chuva_do_seguro", false))
	VistoriaDoSeguro.comprada = bool(dados.get("vistoria_do_seguro", false))
	GuinchoDoSeguro.comprada = bool(dados.get("guincho_do_seguro", false))
	ApoliceDoSeguro.comprada = bool(dados.get("apolice_do_seguro", false))
	FrigideiraDoSeguro.comprada = bool(dados.get("frigideira_do_seguro", false))
	BoletoDoSeguro.comprada = bool(dados.get("boleto_do_seguro", false))
	ChineloDoSeguro.comprada = bool(dados.get("chinelo_do_seguro", false))
	TrianguloDoSeguro.comprada = bool(dados.get("triangulo_do_seguro", false))
	StepDoSeguro.comprada = bool(dados.get("step_do_seguro", false))
	CintoDoSeguro.comprada = bool(dados.get("cinto_do_seguro", false))
	FerraduraDaSorte.comprada = bool(dados.get("ferradura_da_sorte", false))
	MoedaDaSorte.comprada = bool(dados.get("moeda_da_sorte", false))
	DadoDaSorte.comprada = bool(dados.get("dado_da_sorte", false))
	AmuletoDoSorte.comprada = bool(dados.get("amuleto_da_sorte", false))
	ChaveiroDaSorte.comprada = bool(dados.get("chaveiro_da_sorte", false))
	PatuDaSorte.comprada = bool(dados.get("patu_da_sorte", false))
	FichaDaSorte.comprada = bool(dados.get("ficha_da_sorte", false))
	CoelhoDaSorte.comprada = bool(dados.get("coelho_da_sorte", false))
	FumacaDaSorte.comprada = bool(dados.get("fumaca_da_sorte", false))
	CartaDaSorte.comprada = bool(dados.get("carta_da_sorte", false))
	CortinaDaSala.comprada = bool(dados.get("cortina_da_sala", false))
	LustreDoVip.comprada = bool(dados.get("lustre_do_vip", false))
	ToalhaDoVip.comprada = bool(dados.get("toalha_do_vip", false))
	CordaoDoVip.comprada = bool(dados.get("cordao_do_vip", false))
	SanduicheDoVip.comprada = bool(dados.get("sanduiche_do_vip", false))
	RefriDoVip.comprada = bool(dados.get("refri_do_vip", false))
	GeloDoVip.comprada = bool(dados.get("gelo_do_vip", false))
	CanudoDoVip.comprada = bool(dados.get("canudo_do_vip", false))
	PratoDoVip.comprada = bool(dados.get("prato_do_vip", false))
	SobremesaDoVip.comprada = bool(dados.get("sobremesa_do_vip", false))
	BalaoDoEvento.comprada = bool(dados.get("balao_do_evento", false))
	ConfeteDoEvento.comprada = bool(dados.get("confete_do_evento", false))
	SerpentinaDoEvento.comprada = bool(dados.get("serpentina_do_evento", false))
	ConfeteDaFesta.comprada = bool(dados.get("confete_da_festa", false))
	SerpentadoEventos.comprada = bool(dados.get("serpentado_de_eventos", false))
	FogosEventos.comprada = bool(dados.get("fogos_de_eventos", false))
	SomDoEventos.comprada = bool(dados.get("som_de_eventos", false))
	PalcoDoEventos.comprada = bool(dados.get("palco_de_eventos", false))
	BandeirinhaDoEventos.comprada = bool(dados.get("bandeirinha_de_eventos", false))
	FarolDoEventos.comprada = bool(dados.get("farol_de_eventos", false))
	SeloDaRifa.comprada = bool(dados.get("selo_da_rifa", false))
	BolaDeCristalDaRifa.comprada = bool(dados.get("bola_de_cristal_da_rifa", false))
	TamborDaRifa.comprada = bool(dados.get("tambor_da_rifa", false))
	BilheteDoPremio.comprada = bool(dados.get("bilhete_do_premio", false))
	PrensaDaRifa.comprada = bool(dados.get("prensa_da_rifa", false))
	CartelaDaRifa.comprada = bool(dados.get("cartela_da_rifa", false))
	BolaDaRifa.comprada = bool(dados.get("bola_da_rifa", false))
	GloboDaRifa.comprada = bool(dados.get("globo_da_rifa", false))
	BanquinhoDaRifa.comprada = bool(dados.get("banquinho_da_rifa", false))
	TituloDaRifa.comprada = bool(dados.get("titulo_da_rifa", false))
	BengalaDoChefao.comprada = bool(dados.get("bengala_do_chefao", false))
	CronometroDoPonto.comprada = bool(dados.get("cronometro_do_ponto", false))
	EnxadaDoQuintal.comprada = bool(dados.get("enxada_do_quintal", false))
	GamelaDaSede.comprada = bool(dados.get("gamela_da_sede", false))
	TinteiroDoBoletim.comprada = bool(dados.get("tinteiro_do_boletim", false))
	SacaRolhasDaAdega.comprada = bool(dados.get("saca_rolhas_da_adega", false))
	ParafusoDaPlaca.comprada = bool(dados.get("parafuso_da_placa", false))
	AlicateDoOleo.comprada = bool(dados.get("alicate_do_oleo", false))
	ExtintorDoSeguro.comprada = bool(dados.get("extintor_do_seguro", false))
	EstrelaDaSorte.comprada = bool(dados.get("estrela_da_sorte", false))
	PoltronaDoVip.comprada = bool(dados.get("poltrona_do_vip", false))
	TendaDoEventos.comprada = bool(dados.get("tenda_do_eventos", false))
	CofrinhoDaRifa.comprada = bool(dados.get("cofrinho_da_rifa", false))
	MedalhaDoChefao.comprada = bool(dados.get("medalha_do_chefao", false))
	GuardaSolDoPonto.comprada = bool(dados.get("guarda_sol_do_ponto", false))
	CovoDoQuintal.comprada = bool(dados.get("covo_do_quintal", false))
	MoringaDaSede.comprada = bool(dados.get("moringa_da_sede", false))
	LousaDoBoletim.comprada = bool(dados.get("lousa_do_boletim", false))
	AlambiqueDaAdega.comprada = bool(dados.get("alambique_da_adega", false))
	TrenaDaPlaca.comprada = bool(dados.get("trena_da_placa", false))
	JuntaDoOleo.comprada = bool(dados.get("junta_do_oleo", false))
	MacacoDoSeguro.comprada = bool(dados.get("macaco_do_seguro", false))
	CravoDaSorte.comprada = bool(dados.get("cravo_da_sorte", false))
	CristaleiraDoVip.comprada = bool(dados.get("cristaleira_do_vip", false))
	EcoDoEventos.comprada = bool(dados.get("eco_do_eventos", false))
	RaspadinhaDaRifa.comprada = bool(dados.get("raspadinha_da_rifa", false))
	GravataDoChefao.comprada = bool(dados.get("gravata_do_chefao", false))
	LequeDoPonto.comprada = bool(dados.get("leque_do_ponto", false))
	BorrifadorDoQuintal.comprada = bool(dados.get("borrifador_do_quintal", false))
	GarrafaoDaSede.comprada = bool(dados.get("garrafao_da_sede", false))
	PautaDoBoletim.comprada = bool(dados.get("pauta_do_boletim", false))
	DestiladoDaAdega.comprada = bool(dados.get("destilado_da_adega", false))
	EsquadroDaPlaca.comprada = bool(dados.get("esquadro_da_placa", false))
	DosadorDoOleo.comprada = bool(dados.get("dosador_do_oleo", false))
	CapaceteDoSeguro.comprada = bool(dados.get("capacete_do_seguro", false))
	FigaDaSorte.comprada = bool(dados.get("figa_da_sorte", false))
	AlcapaDoVip.comprada = bool(dados.get("alcapa_do_vip", false))
	HolofoteDoEventos.comprada = bool(dados.get("holofote_do_eventos", false))
	PandeiroDaRifa.comprada = bool(dados.get("pandeiro_da_rifa", false))
	TramelaDoChefao.comprada = bool(dados.get("tramela_do_chefao", false))
	BanquetaDoPonto.comprada = bool(dados.get("banqueta_do_ponto", false))
	GalinheiroDoQuintal.comprada = bool(dados.get("galinheiro_do_quintal", false))
	QuartinhaDaSede.comprada = bool(dados.get("quartinha_da_sede", false))
	ClampoDoBoletim.comprada = bool(dados.get("clampo_do_boletim", false))
	PipaDaAdega.comprada = bool(dados.get("pipa_da_adega", false))
	BrocaDaPlaca.comprada = bool(dados.get("broca_da_placa", false))
	CarterDoOleo.comprada = bool(dados.get("carter_do_oleo", false))
	AirbagDoSeguro.comprada = bool(dados.get("airbag_do_seguro", false))
	MedalhinhaDaSorte.comprada = bool(dados.get("medalhinha_da_sorte", false))
	XicaraDoVip.comprada = bool(dados.get("xicara_do_vip", false))
	SalgadinhoDoVip.comprada = bool(dados.get("salgadinho_do_vip", false))
	MastroDoEventos.comprada = bool(dados.get("mastro_do_eventos", false))
	RoletaDaRifa.comprada = bool(dados.get("roleta_da_rifa", false))
	BigodeDoChefao.comprada = bool(dados.get("bigode_do_chefao", false))
	PalhinhaDoPonto.comprada = bool(dados.get("palhinha_do_ponto", false))
	PeDeCabraDoQuintal.comprada = bool(dados.get("pe_de_cabra_do_quintal", false))
	SuqueiraDaSede.comprada = bool(dados.get("suqueira_da_sede", false))
	BorraoDoBoletim.comprada = bool(dados.get("borrao_do_boletim", false))
	CochoDaAdega.comprada = bool(dados.get("cocho_da_adega", false))
	RebiteDaPlaca.comprada = bool(dados.get("rebite_da_placa", false))
	EspatulaDoOleo.comprada = bool(dados.get("espatula_do_oleo", false))
	ChaveDeRodaDoSeguro.comprada = bool(dados.get("chave_de_roda_do_seguro", false))
	EspigaDaSorte.comprada = bool(dados.get("espiga_da_sorte", false))
	CoquetelDoVip.comprada = bool(dados.get("coquetel_do_vip", false))
	PalanqueDoEventos.comprada = bool(dados.get("palanque_do_eventos", false))
	CestaDaRifa.comprada = bool(dados.get("cesta_da_rifa", false))
	AbotoaduraDoChefao.comprada = bool(dados.get("abotoadura_do_chefao", false))
	VassourinhaDoPonto.comprada = bool(dados.get("vassourinha_do_ponto", false))
	SarrafoDoQuintal.comprada = bool(dados.get("sarrafo_do_quintal", false))
	CervejeiraDaSede.comprada = bool(dados.get("cervejeira_da_sede", false))
	CarimboDoBoletim.comprada = bool(dados.get("carimbo_do_boletim", false))
	ConhaqueDaAdega.comprada = bool(dados.get("conhaque_da_adega", false))
	LixaDaPlaca.comprada = bool(dados.get("lixa_da_placa", false))
	EsmerilDaPlaca.comprada = bool(dados.get("esmeril_da_placa", false))
	SulcoDaPlaca.comprada = bool(dados.get("sulco_da_placa", false))
	LampanaDaPlaca.comprada = bool(dados.get("lampana_da_placa", false))
	FantasiaDaPlaca.comprada = bool(dados.get("fantasia_da_placa", false))
	GaxetaDoOleo.comprada = bool(dados.get("gaxeta_do_oleo", false))
	GraxaDoOleo.comprada = bool(dados.get("graxa_do_oleo", false))
	BisnagaDoOleo.comprada = bool(dados.get("bisnaga_do_oleo", false))
	BotijaDoOleo.comprada = bool(dados.get("botija_do_oleo", false))
	JericocaDoSeguro.comprada = bool(dados.get("jericoca_do_seguro", false))
	CosteletaDaSorte.comprada = bool(dados.get("costeleta_da_sorte", false))
	GuaranaDoVip.comprada = bool(dados.get("guarana_do_vip", false))
	CavacoDoEventos.comprada = bool(dados.get("cavaco_do_eventos", false))
	RolinhoDaRifa.comprada = bool(dados.get("rolinho_da_rifa", false))
	AcendedorDoChefao.comprada = bool(dados.get("acendedor_do_chefao", false))
	CadeirinhaDoPonto.comprada = bool(dados.get("cadeirinha_do_ponto", false))
	JalapaoDoQuintal.comprada = bool(dados.get("jalapao_do_quintal", false))
	GeladinhoDaSede.comprada = bool(dados.get("geladinho_da_sede", false))
	EditalDoBoletim.comprada = bool(dados.get("edital_do_boletim", false))
	TorneirinhaDaAdega.comprada = bool(dados.get("torneirinha_da_adega", false))
	EstencilDaPlaca.comprada = bool(dados.get("estencil_da_placa", false))
	MeguinhaDoOleo.comprada = bool(dados.get("meguinha_do_oleo", false))
	SaboneteDoSeguro.comprada = bool(dados.get("sabonete_do_seguro", false))
	GuardinhaDaEntrada.comprada = bool(dados.get("guardinha_da_entrada", false))
	TrevozinhoDaSorte.comprada = bool(dados.get("trevozinho_da_sorte", false))
	DominhoDaFifa.comprada = bool(dados.get("dominho_da_fifa", false))
	AbanicoDoVip.comprada = bool(dados.get("abanico_do_vip", false))
	LitrinhaDoCadeirao.comprada = bool(dados.get("litrinha_do_cadeirao", false))
	PescariaDoEventos.comprada = bool(dados.get("pescaria_do_eventos", false))
	SiriguelaDoToldo.comprada = bool(dados.get("siriguela_do_toldo", false))
	TombolaDaRifa.comprada = bool(dados.get("tombola_da_rifa", false))
	PitangaDaRifa.comprada = bool(dados.get("pitanga_da_rifa", false))
	TraguinhoDoChefao.comprada = bool(dados.get("traguinho_do_chefao", false))
	TamarindoDoChefao.comprada = bool(dados.get("tamarindo_do_chefao", false))
	PastelzinhoDoPonto.comprada = bool(dados.get("pastelzinho_do_ponto", false))
	GoiabinhaDoPonto.comprada = bool(dados.get("goiabinha_do_ponto", false))
	BananeiraDoQuintal.comprada = bool(dados.get("bananeira_do_quintal", false))
	JacaDoQuintal.comprada = bool(dados.get("jaca_do_quintal", false))
	CajuzinhoDaSede.comprada = bool(dados.get("cajuzinho_da_sede", false))
	MangabaDaSede.comprada = bool(dados.get("mangaba_da_sede", false))
	DiarioDoBoletim.comprada = bool(dados.get("diario_do_boletim", false))
	CorujaDoBoletim.comprada = bool(dados.get("coruja_do_boletim", false))
	GotinhaDaAdega.comprada = bool(dados.get("gotinha_da_adega", false))
	CoroteDaAdega.comprada = bool(dados.get("corote_da_adega", false))
	LetrinhaDaPlaca.comprada = bool(dados.get("letrinha_da_placa", false))
	GizDaPlaca.comprada = bool(dados.get("giz_da_placa", false))
	GolesinhoDoOleo.comprada = bool(dados.get("golesinho_do_oleo", false))
	SamburaDoSeguro.comprada = bool(dados.get("sambura_do_seguro", false))
	DeboasDaSorte.comprada = bool(dados.get("deboas_da_sorte", false))
	CotoneteDoVip.comprada = bool(dados.get("cotonete_do_vip", false))
	CoqueiroDoEventos.comprada = bool(dados.get("coqueiro_do_eventos", false))
	MangaRosaDaRifa.comprada = bool(dados.get("manga_rosa_da_rifa", false))
	CharutinhoDoChefao.comprada = bool(dados.get("charutinho_do_chefao", false))
	PracinhaDoPonto.comprada = bool(dados.get("pracinha_do_ponto", false))
	LimoeiroDoQuintal.comprada = bool(dados.get("limoeiro_do_quintal", false))
	GoiabaDaSede.comprada = bool(dados.get("goiaba_da_sede", false))
	ColinhaDoBoletim.comprada = bool(dados.get("colinha_do_boletim", false))
	GargaloDaAdega.comprada = bool(dados.get("gargalo_da_adega", false))
	GelinhoDaPlaca.comprada = bool(dados.get("gelinho_da_placa", false))
	MentirinhaDoOleo.comprada = bool(dados.get("mentirinha_do_oleo", false))
	PitangueiraDoSeguro.comprada = bool(dados.get("pitangueira_do_seguro", false))
	CarambolaDaSorte.comprada = bool(dados.get("carambola_da_sorte", false))
	MelanciaDoVip.comprada = bool(dados.get("melancia_do_vip", false))
	PitaiaDoEventos.comprada = bool(dados.get("pitaia_do_eventos", false))
	SertanejoDaRifa.comprada = bool(dados.get("sertanejo_da_rifa", false))
	FarofaDoChefao.comprada = bool(dados.get("farofa_do_chefao", false))
	CajaaDoPonto.comprada = bool(dados.get("cajaa_do_ponto", false))
	CajuinhaDoQuintal.comprada = bool(dados.get("cajuinha_do_quintal", false))
	UrsinhoDaSede.comprada = bool(dados.get("ursinho_da_sede", false))
	TangerinaDoBoletim.comprada = bool(dados.get("tangerina_do_boletim", false))
	AmendoimDaAdega.comprada = bool(dados.get("amendoim_da_adega", false))
	XerifeDaPlaca.comprada = bool(dados.get("xerife_da_placa", false))
	BujaoDoOleo.comprada = bool(dados.get("bujao_do_oleo", false))
	FerrolhoDoSeguro.comprada = bool(dados.get("ferrolho_do_seguro", false))
	CandeiaDaSorte.comprada = bool(dados.get("candeia_da_sorte", false))
	LunetaDoVip.comprada = bool(dados.get("luneta_do_vip", false))
	FogueiraDoEventos.comprada = bool(dados.get("fogueira_do_eventos", false))
	GalhetaDaRifa.comprada = bool(dados.get("galheta_da_rifa", false))
	MocaoDoChefao.comprada = bool(dados.get("mocao_do_chefao", false))
	EspinhaDoPonto.comprada = bool(dados.get("espinha_do_ponto", false))
	SururuDoQuintal.comprada = bool(dados.get("sururu_do_quintal", false))
	MonoculoDaSede.comprada = bool(dados.get("monoculo_da_sede", false))
	PifanoDoBoletim.comprada = bool(dados.get("pifano_do_boletim", false))
	PescocaDaAdega.comprada = bool(dados.get("pescoca_da_adega", false))
	GravetoDaPlaca.comprada = bool(dados.get("graveto_da_placa", false))
	RosetaDoOleo.comprada = bool(dados.get("roseta_do_oleo", false))
	TamborilDoSeguro.comprada = bool(dados.get("tamboril_do_seguro", false))
	BreuDaSorte.comprada = bool(dados.get("breu_da_sorte", false))
	TorradeiraDoVip.comprada = bool(dados.get("torradeira_do_vip", false))
	RolamentoDoEventos.comprada = bool(dados.get("rolamento_do_eventos", false))
	SerenoDaRifa.comprada = bool(dados.get("sereno_da_rifa", false))
	LenhaDoChefao.comprada = bool(dados.get("lenha_do_chefao", false))
	CamboaDoPonto.comprada = bool(dados.get("camboa_do_ponto", false))
	JangadaDoQuintal.comprada = bool(dados.get("jangada_do_quintal", false))
	BirutaDaSede.comprada = bool(dados.get("biruta_da_sede", false))
	GaleaoDoBoletim.comprada = bool(dados.get("galeao_do_boletim", false))
	BoiaDaAdega.comprada = bool(dados.get("boia_da_adega", false))
	PonteDaPlaca.comprada = bool(dados.get("ponte_da_placa", false))
	CanoaDoOleo.comprada = bool(dados.get("canoa_do_oleo", false))
	CandeeiroDoSeguro.comprada = bool(dados.get("candeeiro_do_seguro", false))
	GuaiacaDaSorte.comprada = bool(dados.get("guaiaca_da_sorte", false))
	GergelimDoVip.comprada = bool(dados.get("gergelim_do_vip", false))
	MoendaDoEventos.comprada = bool(dados.get("moenda_do_eventos", false))
	JarrinhaDaRifa.comprada = bool(dados.get("jarrinha_da_rifa", false))
	XeretaDoChefao.comprada = bool(dados.get("xereta_do_chefao", false))
	ColmeiaDoPonto.comprada = bool(dados.get("colmeia_do_ponto", false))
	PeDeMangaDoQuintal.comprada = bool(dados.get("pe_de_manga_do_quintal", false))
	FloreiraDaSede.comprada = bool(dados.get("floreira_da_sede", false))
	BrigadeiroDoBoletim.comprada = bool(dados.get("brigadeiro_do_boletim", false))
	CopoRasoDaAdega.comprada = bool(dados.get("copo_raso_da_adega", false))
	BalizaDaPlaca.comprada = bool(dados.get("baliza_da_placa", false))
	SireteDoOleo.comprada = bool(dados.get("sirete_do_oleo", false))
	TrigalDoSeguro.comprada = bool(dados.get("trigal_do_seguro", false))
	FivelaDaSorte.comprada = bool(dados.get("fivela_da_sorte", false))
	LapeleiraDoVip.comprada = bool(dados.get("lapeleira_do_vip", false))
	PalhicoDoEventos.comprada = bool(dados.get("palhico_do_eventos", false))
	CumbaDaRifa.comprada = bool(dados.get("cumba_da_rifa", false))
	CasernaDoChefao.comprada = bool(dados.get("caserna_do_chefao", false))
	ZangaoDoPonto.comprada = bool(dados.get("zangao_do_ponto", false))
	MacieiraDoQuintal.comprada = bool(dados.get("macieira_do_quintal", false))
	GaveteiroDaSede.comprada = bool(dados.get("gaveteiro_da_sede", false))
	BibliotecaDoBoletim.comprada = bool(dados.get("biblioteca_do_boletim", false))
	DespensaDaAdega.comprada = bool(dados.get("despensa_da_adega", false))
	FlechaDaPlaca.comprada = bool(dados.get("flecha_da_placa", false))
	PipetaDoOleo.comprada = bool(dados.get("pipeta_do_oleo", false))
	JaneleiraDoSeguro.comprada = bool(dados.get("janeleira_do_seguro", false))
	PencaDaSorte.comprada = bool(dados.get("penca_da_sorte", false))
	AndorDoVip.comprada = bool(dados.get("andor_do_vip", false))
	ChilliDoEventos.comprada = bool(dados.get("chilli_do_eventos", false))
	AlgibeiraDaRifa.comprada = bool(dados.get("algibeira_da_rifa", false))
	EngenhoDoChefao.comprada = bool(dados.get("engenho_do_chefao", false))
	TarrafaDoPonto.comprada = bool(dados.get("tarrafa_do_ponto", false))
	ViveiroDoQuintal.comprada = bool(dados.get("viveiro_do_quintal", false))
	CamareiraDaSede.comprada = bool(dados.get("camareira_da_sede", false))
	ApliqueDoBoletim.comprada = bool(dados.get("aplique_do_boletim", false))
	DamajuanaDaAdega.comprada = bool(dados.get("damajuana_da_adega", false))
	TonelicaDaPlaca.comprada = bool(dados.get("tonelica_da_placa", false))
	CantimploraDoOleo.comprada = bool(dados.get("cantimplora_do_oleo", false))
	RezadeiraDoSeguro.comprada = bool(dados.get("rezadeira_do_seguro", false))
	BenzedeiraDaSorte.comprada = bool(dados.get("benzedeira_da_sorte", false))
	CoxiaDoVip.comprada = bool(dados.get("coxia_do_vip", false))
	SanfonaDoEventos.comprada = bool(dados.get("sanfona_do_eventos", false))
	CarretelDaRifa.comprada = bool(dados.get("carretel_da_rifa", false))
	CaciqueDoChefao.comprada = bool(dados.get("cacique_do_chefao", false))
	ArgolaDoPonto.comprada = bool(dados.get("argola_do_ponto", false))
	ValenteDoQuintal.comprada = bool(dados.get("valente_do_quintal", false))
	BilhaDaSede.comprada = bool(dados.get("bilha_da_sede", false))
	RolimaDoBoletim.comprada = bool(dados.get("rolima_do_boletim", false))
	PistolaDaAdega.comprada = bool(dados.get("pistola_da_adega", false))
	BoleadeirasDaPlaca.comprada = bool(dados.get("boleadeiras_da_placa", false))
	ChiqueiroDoOleo.comprada = bool(dados.get("chiqueiro_do_oleo", false))
	DoutorDoSeguro.comprada = bool(dados.get("doutor_do_seguro", false))
	BerranteDaSorte.comprada = bool(dados.get("berrante_da_sorte", false))
	DoceiraDoVip.comprada = bool(dados.get("doceira_do_vip", false))
	CoxoDoEventos.comprada = bool(dados.get("coxo_do_eventos", false))
	FoiceDaRifa.comprada = bool(dados.get("foice_da_rifa", false))
	ArroioDoChefao.comprada = bool(dados.get("arroio_do_chefao", false))
	BombachaDoPonto.comprada = bool(dados.get("bombacha_do_ponto", false))
	RezendeDoQuintal.comprada = bool(dados.get("rezende_do_quintal", false))
	CharruaDaSede.comprada = bool(dados.get("charrua_da_sede", false))
	VargueiroDoBoletim.comprada = bool(dados.get("vargueiro_do_boletim", false))
	MinuanoDaAdega.comprada = bool(dados.get("minuano_da_adega", false))
	CuiasDaPlaca.comprada = bool(dados.get("cuias_da_placa", false))
	TarroDoOleo.comprada = bool(dados.get("tarro_do_oleo", false))
	PonchoDoSeguro.comprada = bool(dados.get("poncho_do_seguro", false))
	PoleiroDaSorte.comprada = bool(dados.get("poleiro_da_sorte", false))
	PalenqueDoVip.comprada = bool(dados.get("palenque_do_vip", false))
	TropaDoEventos.comprada = bool(dados.get("tropa_do_eventos", false))
	TalabarteDaRifa.comprada = bool(dados.get("talabarte_da_rifa", false))
	RebenqueDoChefao.comprada = bool(dados.get("rebenque_do_chefao", false))
	CangalhaDoPonto.comprada = bool(dados.get("cangalha_do_ponto", false))
	ManilhaDoQuintal.comprada = bool(dados.get("manilha_do_quintal", false))
	BotinaDaSede.comprada = bool(dados.get("botina_da_sede", false))
	AbanoDoBoletim.comprada = bool(dados.get("abano_do_boletim", false))
	BachichaDaAdega.comprada = bool(dados.get("bachicha_da_adega", false))
	BorregoDaPlaca.comprada = bool(dados.get("borrego_da_placa", false))
	BorralheiraDoOleo.comprada = bool(dados.get("borralheira_do_oleo", false))
	BuleDoSeguro.comprada = bool(dados.get("bule_do_seguro", false))
	CuspideiraDaSorte.comprada = bool(dados.get("cuspideira_da_sorte", false))
	GuampaDoVip.comprada = bool(dados.get("guampa_do_vip", false))
	TrinchetaDoEventos.comprada = bool(dados.get("trincheta_do_eventos", false))
	CuteloDaRifa.comprada = bool(dados.get("cutelo_da_rifa", false))
	PeiaDoChefao.comprada = bool(dados.get("peia_do_chefao", false))
	CurroDoPonto.comprada = bool(dados.get("curro_do_ponto", false))
	CuringaDoQuintal.comprada = bool(dados.get("curinga_do_quintal", false))
	BatenteDaSede.comprada = bool(dados.get("batente_da_sede", false))
	SurraoDoBoletim.comprada = bool(dados.get("surrao_do_boletim", false))
	AlqueireDaAdega.comprada = bool(dados.get("alqueire_da_adega", false))
	EsporaoDaPlaca.comprada = bool(dados.get("esporao_da_placa", false))
	FrascoDoOleo.comprada = bool(dados.get("frasco_do_oleo", false))
	BotasDoSeguro.comprada = bool(dados.get("botas_do_seguro", false))
	TrucoDaSorte.comprada = bool(dados.get("truco_da_sorte", false))
	SombreroDoVip.comprada = bool(dados.get("sombrero_do_vip", false))
	CarretaDoEventos.comprada = bool(dados.get("carreta_do_eventos", false))
	BoleadoraDaRifa.comprada = bool(dados.get("boleadora_da_rifa", false))
	CassinoDoChefao.comprada = bool(dados.get("cassino_do_chefao", false))
	SorongoDoPonto.comprada = bool(dados.get("sorongo_do_ponto", false))
	TaquaraDoQuintal.comprada = bool(dados.get("taquara_do_quintal", false))
	ChiripaDaSede.comprada = bool(dados.get("chiripa_da_sede", false))
	MoscaDoBoletim.comprada = bool(dados.get("mosca_do_boletim", false))
	PinguelaDaAdega.comprada = bool(dados.get("pinguela_da_adega", false))
	BanderilhaDaPlaca.comprada = bool(dados.get("banderilha_da_placa", false))
	CadimbaDoOleo.comprada = bool(dados.get("cadimba_do_oleo", false))
	FraldaDoSeguro.comprada = bool(dados.get("fralda_do_seguro", false))
	JaezDaSorte.comprada = bool(dados.get("jaez_da_sorte", false))
	LacacaDoVip.comprada = bool(dados.get("lacaca_do_vip", false))
	RetretaDoEventos.comprada = bool(dados.get("retreta_do_eventos", false))
	UrnaDaRifa.comprada = bool(dados.get("urna_da_rifa", false))
	CavaloDePauDoChefao.comprada = bool(dados.get("cavalo_de_pau_do_chefao", false))
	MataBurroDoPonto.comprada = bool(dados.get("mata_burro_do_ponto", false))
	MamoeiroDoQuintal.comprada = bool(dados.get("mamoeiro_do_quintal", false))
	CanecoDaSede.comprada = bool(dados.get("caneco_da_sede", false))
	LacreDoBoletim.comprada = bool(dados.get("lacre_do_boletim", false))
	CachacaDaAdega.comprada = bool(dados.get("cachaca_da_adega", false))
	PranchaDaPlaca.comprada = bool(dados.get("prancha_da_placa", false))
	BagaceiraDoOleo.comprada = bool(dados.get("bagaceira_do_oleo", false))
	RebocoDoSeguro.comprada = bool(dados.get("reboco_do_seguro", false))
	ChinelaDaSorte.comprada = bool(dados.get("chinela_da_sorte", false))
	FaiscaDoVip.comprada = bool(dados.get("faisca_do_vip", false))
	BastiaoDoEventos.comprada = bool(dados.get("bastiao_do_eventos", false))
	RecoRecoDaRifa.comprada = bool(dados.get("reco_reco_da_rifa", false))
	TocaiaDoChefao.comprada = bool(dados.get("tocaia_do_chefao", false))
	MarfimDoPonto.comprada = bool(dados.get("marfim_do_ponto", false))
	PessegueiroDoQuintal.comprada = bool(dados.get("pessegueiro_do_quintal", false))
	AlpendreDaSede.comprada = bool(dados.get("alpendre_da_sede", false))
	CapaDeCouroDoBoletim.comprada = bool(dados.get("capa_de_couro_do_boletim", false))
	TamancoDaAdega.comprada = bool(dados.get("tamanco_da_adega", false))
	CerneDaPlaca.comprada = bool(dados.get("cerne_da_placa", false))
	BicaDoOleo.comprada = bool(dados.get("bica_do_oleo", false))
	CorrentezaDoSeguro.comprada = bool(dados.get("correnteza_do_seguro", false))
	MoedaDouradaDaSorte.comprada = bool(dados.get("moeda_dourada_da_sorte", false))
	LuaDePrataDoVip.comprada = bool(dados.get("lua_de_prata_do_vip", false))
	FachoDoEventos.comprada = bool(dados.get("facho_do_eventos", false))
	PedraFirmeDaRifa.comprada = bool(dados.get("pedra_firme_da_rifa", false))
	ChumboFrioDoChefao.comprada = bool(dados.get("chumbo_frio_do_chefao", false))
	BuleDeFerroDoPonto.comprada = bool(dados.get("bule_de_ferro_do_ponto", false))
	LaranjeiraDoQuintal.comprada = bool(dados.get("laranjeira_do_quintal", false))
	VitrolaDaSede.comprada = bool(dados.get("vitrola_da_sede", false))
	BicoDePenaDoBoletim.comprada = bool(dados.get("bico_de_pena_do_boletim", false))
	CopoBaixoDaAdega.comprada = bool(dados.get("copo_baixo_da_adega", false))
	LousaoDaPlaca.comprada = bool(dados.get("lousao_da_placa", false))
	MancalDoOleo.comprada = bool(dados.get("mancal_do_oleo", false))
	AvalistaDoSeguro.comprada = bool(dados.get("avalista_do_seguro", false))
	PataDeCoelhoDaSorte.comprada = bool(dados.get("pata_de_coelho_da_sorte", false))
	CadeiraDePausaDoVip.comprada = bool(dados.get("cadeira_de_pausa_do_vip", false))
	PalhetaDoEventos.comprada = bool(dados.get("palheta_do_eventos", false))
	MinhocaDaRifa.comprada = bool(dados.get("minhoca_da_rifa", false))
	ChicoteDoChefao.comprada = bool(dados.get("chicote_do_chefao", false))
	CafezeiroDoPonto.comprada = bool(dados.get("cafezeiro_do_ponto", false))
	JabuticabeiraDoQuintal.comprada = bool(dados.get("jabuticabeira_do_quintal", false))
	MesaDeJantarDaSede.comprada = bool(dados.get("mesa_de_jantar_da_sede", false))
	EstileteDoBoletim.comprada = bool(dados.get("estilete_do_boletim", false))
	PregaoDaPlaca.comprada = bool(dados.get("pregao_da_placa", false))
	VirolaDoOleo.comprada = bool(dados.get("virola_do_oleo", false))
	FiadorDoSeguro.comprada = bool(dados.get("fiador_do_seguro", false))
	DomingoDaSorte.comprada = bool(dados.get("domingo_da_sorte", false))
	CopoDePrataDoVip.comprada = bool(dados.get("copo_de_prata_do_vip", false))
	LampeaoDoEventos.comprada = bool(dados.get("lampeao_do_eventos", false))
	GaiolaDaRifa.comprada = bool(dados.get("gaiola_da_rifa", false))
	CaceteDoChefao.comprada = bool(dados.get("cacete_do_chefao", false))
	BroaDoPonto.comprada = bool(dados.get("broa_do_ponto", false))
	GoiabeiraDoQuintal.comprada = bool(dados.get("goiabeira_do_quintal", false))
	ToalhaBordadaDaSede.comprada = bool(dados.get("toalha_bordada_da_sede", false))
	RubricaDoBoletim.comprada = bool(dados.get("rubrica_do_boletim", false))
	LetraDeFormaDaPlaca.comprada = bool(dados.get("letra_de_forma_da_placa", false))
	AlmotoliaDoOleo.comprada = bool(dados.get("almotolia_do_oleo", false))
	GarantiaRealDoSeguro.comprada = bool(dados.get("garantia_real_do_seguro", false))
	SezinhoDaSorte.comprada = bool(dados.get("sezinho_da_sorte", false))
	FumaceiroDoVip.comprada = bool(dados.get("fumaceiro_do_vip", false))
	ComeComeDoEventos.comprada = bool(dados.get("come_come_do_eventos", false))
	CantigaDaRifa.comprada = bool(dados.get("cantiga_da_rifa", false))
	PombaDoChefao.comprada = bool(dados.get("pomba_do_chefao", false))
	FarturaDoPonto.comprada = bool(dados.get("fartura_do_ponto", false))
	JamboDoQuintal.comprada = bool(dados.get("jambo_do_quintal", false))
	SalinhaDaSede.comprada = bool(dados.get("salinha_da_sede", false))
	SmaltoDoBoletim.comprada = bool(dados.get("smalto_do_boletim", false))
	RolhadorDaAdega.comprada = bool(dados.get("rolhador_da_adega", false))
	EsmalteDaPlaca.comprada = bool(dados.get("esmalte_da_placa", false))
	PistaoDoOleo.comprada = bool(dados.get("pistao_do_oleo", false))
	TestemunhaDoSeguro.comprada = bool(dados.get("testemunha_do_seguro", false))
	CartomanteDaSorte.comprada = bool(dados.get("cartomante_da_sorte", false))
	PaliteiroDoVip.comprada = bool(dados.get("paliteiro_do_vip", false))
	BexigaDoEventos.comprada = bool(dados.get("bexiga_do_eventos", false))
	TabuletaDaRifa.comprada = bool(dados.get("tabuleta_da_rifa", false))
	GuardaCostasDoChefao.comprada = bool(dados.get("guarda_costas_do_chefao", false))
	RaladorDoPonto.comprada = bool(dados.get("ralador_do_ponto", false))
	CajueiroDoQuintal.comprada = bool(dados.get("cajueiro_do_quintal", false))
	CampanhiaDaSede.comprada = bool(dados.get("campanhia_da_sede", false))
	EnceradeiraDaSede.comprada = bool(dados.get("enceradeira_da_sede", false))
	GoiabinheiraDaSede.comprada = bool(dados.get("goiabinheira_da_sede", false))
	VarandaoDaSede.comprada = bool(dados.get("varandao_da_sede", false))
	EscumadeiraDaSede.comprada = bool(dados.get("escumadeira_da_sede", false))
	AmortecedorDaSede.comprada = bool(dados.get("amortecedor_da_sede", false))
	MartelinhoDaSede.comprada = bool(dados.get("martelinho_da_sede", false))
	BicadeiraDaSede.comprada = bool(dados.get("bicadeira_da_sede", false))
	CumbuquinhaDaSede.comprada = bool(dados.get("cumbuquinha_da_sede", false))
	EstampaDoBoletim.comprada = bool(dados.get("estampa_do_boletim", false))
	ClampinhoDoBoletim.comprada = bool(dados.get("clampinho_do_boletim", false))
	ColunaDeLataDoBoletim.comprada = bool(dados.get("coluna_de_lata_do_boletim", false))
	TachaoDoBoletim.comprada = bool(dados.get("tachao_do_boletim", false))
	CabideDoBoletim.comprada = bool(dados.get("cabide_do_boletim", false))
	PedraDeAmolarDoBoletim.comprada = bool(dados.get("pedra_de_amolar_do_boletim", false))
	GamelaoDoBoletim.comprada = bool(dados.get("gamelao_do_boletim", false))
	PebeteDoBoletim.comprada = bool(dados.get("pebete_do_boletim", false))
	AlcaraviaDaAdega.comprada = bool(dados.get("alcaravia_da_adega", false))
	FunilinhoDaAdega.comprada = bool(dados.get("funilinho_da_adega", false))
	PinguelaDuplaDaAdega.comprada = bool(dados.get("pinguela_dupla_da_adega", false))
	CunhinhaDaAdega.comprada = bool(dados.get("cunhinha_da_adega", false))
	PalhaDeMilhoDaAdega.comprada = bool(dados.get("palha_de_milho_da_adega", false))
	TricotaDaAdega.comprada = bool(dados.get("tricota_da_adega", false))
	RosquinhaDaAdega.comprada = bool(dados.get("rosquinha_da_adega", false))
	TulhaDaAdega.comprada = bool(dados.get("tulha_da_adega", false))
	MarquiseDaPlaca.comprada = bool(dados.get("marquise_da_placa", false))
	BeiralDaPlaca.comprada = bool(dados.get("beiral_da_placa", false))
	CumeeiraDaPlaca.comprada = bool(dados.get("cumeeira_da_placa", false))
	SarrafaoDaPlaca.comprada = bool(dados.get("sarrafao_da_placa", false))
	MaracazinhoDaPlaca.comprada = bool(dados.get("maracazinho_da_placa", false))
	JiquinhoDaPlaca.comprada = bool(dados.get("jiquinho_da_placa", false))
	VarginhaDaPlaca.comprada = bool(dados.get("varginha_da_placa", false))
	AguadeiroDaPlaca.comprada = bool(dados.get("aguadeiro_da_placa", false))
	BalaizinhaDaPlaca.comprada = bool(dados.get("balaizinha_da_placa", false))
	LampiaoDaPlaca.comprada = bool(dados.get("lampiao_da_placa", false))
	EscadinhaDaPlaca.comprada = bool(dados.get("escadinha_da_placa", false))
	ManometroDoOleo.comprada = bool(dados.get("manometro_do_oleo", false))
	GotejadorDoOleo.comprada = bool(dados.get("gotejador_do_oleo", false))
	MedidorDoOleo.comprada = bool(dados.get("medidor_do_oleo", false))
	BorbulhadorDoOleo.comprada = bool(dados.get("borbulhador_do_oleo", false))
	ViscosimetroDoOleo.comprada = bool(dados.get("viscosimetro_do_oleo", false))
	ColherDePauDoOleo.comprada = bool(dados.get("colher_de_pau_do_oleo", false))
	BorboletinhaDoOleo.comprada = bool(dados.get("borboletinha_do_oleo", false))
	SeringaDoOleo.comprada = bool(dados.get("seringa_do_oleo", false))
	CopoDeRedeDoOleo.comprada = bool(dados.get("copo_de_rede_do_oleo", false))
	VidroDeRelogioDoOleo.comprada = bool(dados.get("vidro_de_relogio_do_oleo", false))
	GuardiaoDoSeguro.comprada = bool(dados.get("guardiao_do_seguro", false))
	PeritoDoSeguro.comprada = bool(dados.get("perito_do_seguro", false))
	AtendenteDoSeguro.comprada = bool(dados.get("atendente_do_seguro", false))
	BilhetinhoDePrataDoSeguro.comprada = bool(dados.get("bilhetinho_de_prata_do_seguro", false))
	PescocoDeCisneDoSeguro.comprada = bool(dados.get("pescoco_de_cisne_do_seguro", false))
	LamparinaDoSeguro.comprada = bool(dados.get("lamparina_do_seguro", false))
	SeladoraDoSeguro.comprada = bool(dados.get("seladora_do_seguro", false))
	AzaradoDoSeguro.comprada = bool(dados.get("azarado_do_seguro", false))
	TarjaDoSeguro.comprada = bool(dados.get("tarja_do_seguro", false))
	SelinhoDoSeguro.comprada = bool(dados.get("selinho_do_seguro", false))
	CometaDaSorte.comprada = bool(dados.get("cometa_da_sorte", false))
	SeteDeOurosDaSorte.comprada = bool(dados.get("sete_de_ouros_da_sorte", false))
	DamaDeOurosDaSorte.comprada = bool(dados.get("dama_de_ouros_da_sorte", false))
	CuiaDeSorte.comprada = bool(dados.get("cuia_de_sorte", false))
	BatedorDaSorte.comprada = bool(dados.get("batedor_da_sorte", false))
	PalminhaDaSorte.comprada = bool(dados.get("palminha_da_sorte", false))
	DezeninhaDaSorte.comprada = bool(dados.get("dezeninha_da_sorte", false))
	MilharDouradaDaSorte.comprada = bool(dados.get("milhar_dourada_da_sorte", false))
	LanternaDeMaoDaSorte.comprada = bool(dados.get("lanterna_de_mao_da_sorte", false))
	PalitoDeFrenteDaSorte.comprada = bool(dados.get("palito_de_frente_da_sorte", false))
	CharuteiraDoVip.comprada = bool(dados.get("charuteira_do_vip", false))
	PortaCigarrosDoVip.comprada = bool(dados.get("porta_cigarros_do_vip", false))
	CinzeiroDePrataDoVip.comprada = bool(dados.get("cinzeiro_de_prata_do_vip", false))
	FerroDeSalaDoVip.comprada = bool(dados.get("ferro_de_sala_do_vip", false))
	IctericiaDoVip.comprada = bool(dados.get("ictericia_do_vip", false))
	LencinhoDoVip.comprada = bool(dados.get("lencinho_do_vip", false))
	LustrinhaDoVip.comprada = bool(dados.get("lustrinha_do_vip", false))
	TapecinhaDoVip.comprada = bool(dados.get("tapecinha_do_vip", false))
	CipoDeArrastaoDoVip.comprada = bool(dados.get("cipo_de_arrastao_do_vip", false))
	CacetinhoDoVip.comprada = bool(dados.get("cacetinho_do_vip", false))
	MatracaDoEventos.comprada = bool(dados.get("matraca_do_eventos", false))
	ZabumbaDoEventos.comprada = bool(dados.get("zabumba_do_eventos", false))
	PandeiretaDoEventos.comprada = bool(dados.get("pandeireta_do_eventos", false))
	BerimbauzinhoDoEventos.comprada = bool(dados.get("berimbauzinho_do_eventos", false))
	FunaDoEventos.comprada = bool(dados.get("funa_do_eventos", false))
	FlorzinhaDoEventos.comprada = bool(dados.get("florzinha_do_eventos", false))
	PratinhoDoEventos.comprada = bool(dados.get("pratinho_do_eventos", false))
	BandeijinhaDoEventos.comprada = bool(dados.get("bandeijinha_do_eventos", false))
	AcucarMascavoDoEventos.comprada = bool(dados.get("acucar_mascavo_do_eventos", false))
	ChinelinhoDoEventos.comprada = bool(dados.get("chinelinho_do_eventos", false))
	TarraxaDaRifa.comprada = bool(dados.get("tarraxa_da_rifa", false))
	GaiolinhaDaRifa.comprada = bool(dados.get("gaiolinha_da_rifa", false))
	PeruinhaDaRifa.comprada = bool(dados.get("peruinha_da_rifa", false))
	BalaoMulticoloridoDaRifa.comprada = bool(dados.get("balao_multicolorido_da_rifa", false))
	PeneirinhaDeLataDaRifa.comprada = bool(dados.get("peneirinha_de_lata_da_rifa", false))
	GalinhoDaRifa.comprada = bool(dados.get("galinho_da_rifa", false))
	CumbucasDaRifa.comprada = bool(dados.get("cumbucas_da_rifa", false))
	FunilzinhaDaRifa.comprada = bool(dados.get("funilzinha_da_rifa", false))
	ChapeuDePalhaDaRifa.comprada = bool(dados.get("chapeu_de_palha_da_rifa", false))
	SarilhoDaRifa.comprada = bool(dados.get("sarilho_da_rifa", false))
	TiranoDoChefao.comprada = bool(dados.get("tirano_do_chefao", false))
	CetroDoChefao.comprada = bool(dados.get("cetro_do_chefao", false))
	TronoDePauDoChefao.comprada = bool(dados.get("trono_de_pau_do_chefao", false))
	TrezinhoDoChefao.comprada = bool(dados.get("trezinho_do_chefao", false))
	PalheiroDePrataDoChefao.comprada = bool(dados.get("palheiro_de_prata_do_chefao", false))
	CinzeiroDeLataDoChefao.comprada = bool(dados.get("cinzeiro_de_lata_do_chefao", false))
	RapaduraDoChefao.comprada = bool(dados.get("rapadura_do_chefao", false))
	CaixinhaDeZincoDoChefao.comprada = bool(dados.get("caixinha_de_zinco_do_chefao", false))
	TintaDeOvoDoChefao.comprada = bool(dados.get("tinta_de_ovo_do_chefao", false))
	GangorraDoChefao.comprada = bool(dados.get("gangorra_do_chefao", false))
	GarfoDoPonto.comprada = bool(dados.get("garfo_do_ponto", false))
	SaleiroDoPonto.comprada = bool(dados.get("saleiro_do_ponto", false))
	GarrofaDoPonto.comprada = bool(dados.get("garrofa_do_ponto", false))
	SolarDoPonto.comprada = bool(dados.get("solar_do_ponto", false))
	IsqueiroDeOuroDoPonto.comprada = bool(dados.get("isqueiro_de_ouro_do_ponto", false))
	EspetinhoDoPonto.comprada = bool(dados.get("espetinho_do_ponto", false))
	SamburaDoPonto.comprada = bool(dados.get("sambura_do_ponto", false))
	BroinhaDoPonto.comprada = bool(dados.get("broinha_do_ponto", false))
	PalhaDePalmeiraDoPonto.comprada = bool(dados.get("palha_de_palmeira_do_ponto", false))
	CinzeiroDoPonto.comprada = bool(dados.get("cinzeiro_do_ponto", false))
	SaleteDoPonto.comprada = bool(dados.get("salete_do_ponto", false))
	AbacaxiDoQuintal.comprada = bool(dados.get("abacaxi_do_quintal", false))
	MaracujazeiroDoQuintal.comprada = bool(dados.get("maracujazeiro_do_quintal", false))
	JaboticabeiraDoQuintal.comprada = bool(dados.get("jaboticabeira_do_quintal", false))
	PinheiraDoQuintal.comprada = bool(dados.get("pinheira_do_quintal", false))
	CajuzeiroDoQuintal.comprada = bool(dados.get("cajuzeiro_do_quintal", false))
	FigueiraDoQuintal.comprada = bool(dados.get("figueira_do_quintal", false))
	PimentaRosaDoQuintal.comprada = bool(dados.get("pimenta_rosa_do_quintal", false))
	OuriqueDoQuintal.comprada = bool(dados.get("ourique_do_quintal", false))
	PalmatoriaDoQuintal.comprada = bool(dados.get("palmatoria_do_quintal", false))
	PanoDePratoDoQuintal.comprada = bool(dados.get("pano_de_prato_do_quintal", false))
	EsponjinhaDoOleo.comprada = bool(dados.get("esponjinha_do_oleo", false))
	FunilariaDoSeguro.comprada = bool(dados.get("funilaria_do_seguro", false))
	ParabrisaDoSeguro.comprada = bool(dados.get("parabrisa_do_seguro", false))
	BigodeiraDoSeguro.comprada = bool(dados.get("bigodeira_do_seguro", false))
	PimentinhaDaSorte.comprada = bool(dados.get("pimentinha_da_sorte", false))
	FerradurinhaDaSorte.comprada = bool(dados.get("ferradurinha_da_sorte", false))
	FiguinhaDaSorte.comprada = bool(dados.get("figuinha_da_sorte", false))
	TorradinhaDoVip.comprada = bool(dados.get("torradinha_do_vip", false))
	SorvetinhoDoVip.comprada = bool(dados.get("sorvetinho_do_vip", false))
	CoquinhoDoVip.comprada = bool(dados.get("coquinho_do_vip", false))
	TochaDoEventos.comprada = bool(dados.get("tocha_do_eventos", false))
	CotufaDoEventos.comprada = bool(dados.get("cotufa_do_eventos", false))
	PandeirinhoDoEventos.comprada = bool(dados.get("pandeirinho_do_eventos", false))
	CordinhaDaRifa.comprada = bool(dados.get("cordinha_da_rifa", false))
	FichinhaDaRifa.comprada = bool(dados.get("fichinha_da_rifa", false))
	PatazinhaDaRifa.comprada = bool(dados.get("patazinha_da_rifa", false))
	CavanhaqueDoChefao.comprada = bool(dados.get("cavanhaque_do_chefao", false))
	CartolaDoChefao.comprada = bool(dados.get("cartola_do_chefao", false))
	ChumacoDoChefao.comprada = bool(dados.get("chumaco_do_chefao", false))
	PlantinhaDoPonto.comprada = bool(dados.get("plantinha_do_ponto", false))
	PalmeiraDoPonto.comprada = bool(dados.get("palmeira_do_ponto", false))
	TapetinhoDoPonto.comprada = bool(dados.get("tapetinho_do_ponto", false))
	AdubinhoDoQuintal.comprada = bool(dados.get("adubinho_do_quintal", false))
	CipoDoQuintal.comprada = bool(dados.get("cipo_do_quintal", false))
	GambiarraDoQuintal.comprada = bool(dados.get("gambiarra_do_quintal", false))
	PipoquinhaDaSede.comprada = bool(dados.get("pipoquinha_da_sede", false))
	TrempeDaSede.comprada = bool(dados.get("trempe_da_sede", false))
	CangoteDaSede.comprada = bool(dados.get("cangote_da_sede", false))
	DuplicataDoBoletim.comprada = bool(dados.get("duplicata_do_boletim", false))
	EtiquetinhaDoBoletim.comprada = bool(dados.get("etiquetinha_do_boletim", false))
	CartazzinhoDoBoletim.comprada = bool(dados.get("cartazzinho_do_boletim", false))
	LicorDaAdega.comprada = bool(dados.get("licor_da_adega", false))
	AbsintoDaAdega.comprada = bool(dados.get("absinto_da_adega", false))
	LorgonDaAdega.comprada = bool(dados.get("lorgon_da_adega", false))
	MicrofoneDoEventos.comprada = bool(dados.get("microfone_do_eventos", false))
	AlmofadinhaDaRifa.comprada = bool(dados.get("almofadinha_da_rifa", false))
	PanamaDoChefao.comprada = bool(dados.get("panama_do_chefao", false))
	QuiosqueDoPonto.comprada = bool(dados.get("quiosque_do_ponto", false))
	GirassolDoQuintal.comprada = bool(dados.get("girassol_do_quintal", false))
	MateiraDaSede.comprada = bool(dados.get("mateira_da_sede", false))
	AgendaDoBoletim.comprada = bool(dados.get("agenda_do_boletim", false))
	GarrafeiraDaAdega.comprada = bool(dados.get("garrafeira_da_adega", false))
	BuchaDaPlaca.comprada = bool(dados.get("bucha_da_placa", false))
	VedacaoDoOleo.comprada = bool(dados.get("vedacao_do_oleo", false))
	FranquiaDoSeguro.comprada = bool(dados.get("franquia_do_seguro", false))
	FavaDaSorte.comprada = bool(dados.get("fava_da_sorte", false))
	AnelDoChefao.comprada = bool(dados.get("anel_do_chefao", false))
	CharutoDoChefao.comprada = bool(dados.get("charuto_do_chefao", false))
	CaveiraDoChefao.comprada = bool(dados.get("caveira_do_chefao", false))
	ChapeuDoChefao.comprada = bool(dados.get("chapeu_do_chefao", false))
	FitaDoChefao.comprada = bool(dados.get("fita_do_chefao", false))
	CadeiraDoChefao.comprada = bool(dados.get("cadeira_do_chefao", false))
	CinzeiroDoChefao.comprada = bool(dados.get("cinzeiro_do_chefao", false))
	RelogioDoChefao.comprada = bool(dados.get("relogio_do_chefao", false))
	FraqueDoChefao.comprada = bool(dados.get("fraque_do_chefao", false))
	BandeirolaDoPonto.comprada = bool(dados.get("bandeirola_do_ponto", false))
	LuminosoDoPonto.comprada = bool(dados.get("luminoso_do_ponto", false))
	AmpolaDoPonto.comprada = bool(dados.get("ampola_do_ponto", false))
	LetreiroDoPonto.comprada = bool(dados.get("letreiro_do_ponto", false))
	NeonDoPonto.comprada = bool(dados.get("neon_do_ponto", false))
	ToldoListradoDoPonto.comprada = bool(dados.get("toldo_listrado_do_ponto", false))
	BancaDoPonto.comprada = bool(dados.get("banca_do_ponto", false))
	CordaDoPonto.comprada = bool(dados.get("corda_do_ponto", false))
	GavetaDoPonto.comprada = bool(dados.get("gaveta_do_ponto", false))
	CercaDoQuintal.comprada = bool(dados.get("cerca_do_quintal", false))
	TanqueDoQuintal.comprada = bool(dados.get("tanque_do_quintal", false))
	EstufaDoQuintal.comprada = bool(dados.get("estufa_do_quintal", false))
	BancadaDoQuintal.comprada = bool(dados.get("bancada_do_quintal", false))
	VaralDoQuintal.comprada = bool(dados.get("varal_do_quintal", false))
	MangueiraDoQuintal.comprada = bool(dados.get("mangueira_do_quintal", false))
	PocoDePedraDoQuintal.comprada = bool(dados.get("poco_de_pedra_do_quintal", false))
	FerroDeBarrarDoPonto.comprada = bool(dados.get("ferro_de_barrar_do_ponto", false))
	CofreDeTampinhaDoBar.comprada = bool(dados.get("cofre_de_tampinha_do_bar", false))
	RelogioDeSolDaEsquina.comprada = bool(dados.get("relogio_de_sol_da_esquina", false))
	AlmofadaDeCosturaDaAdega.comprada = bool(dados.get("almofada_de_costura_da_adega", false))
	EspantalhoDaHortaDoQuintal.comprada = bool(dados.get("espantalho_da_horta_do_quintal", false))
	EscorredorDeLoucaDoPonto.comprada = bool(dados.get("escorredor_de_louca_do_ponto", false))
	CinzeiroDeCocoDoBar.comprada = bool(dados.get("cinzeiro_de_coco_do_bar", false))
	CarrinhoDePipaDaEsquina.comprada = bool(dados.get("carrinho_de_pipa_da_esquina", false))
	PesebreDaAdega.comprada = bool(dados.get("pesebre_da_adega", false))
	CercaDeArameDoQuintal.comprada = bool(dados.get("cerca_de_arame_do_quintal", false))
	CuscuzeiraDoPonto.comprada = bool(dados.get("cuscuzeira_do_ponto", false))
	PortaLimonadaDoBar.comprada = bool(dados.get("porta_limonada_do_bar", false))
	ParquinhoDaEsquina.comprada = bool(dados.get("parquinho_da_esquina", false))
	CaixaDeBiscoitoDaAdega.comprada = bool(dados.get("caixa_de_biscoito_da_adega", false))
	CaramanchaoDoQuintal.comprada = bool(dados.get("caramanchao_do_quintal", false))
	BuleDeChaleiraDoPonto.comprada = bool(dados.get("bule_de_chaleira_do_ponto", false))
	EspelhoDaRodadaDoBar.comprada = bool(dados.get("espelho_da_rodada_do_bar", false))
	FonteDaEsquina.comprada = bool(dados.get("fonte_da_esquina", false))
	BalancaDeFeiraDaAdega.comprada = bool(dados.get("balanca_de_feira_da_adega", false))
	CalcaDaVaraDoQuintal.comprada = bool(dados.get("calca_da_vara_do_quintal", false))
	FormaDeBoloDoPonto.comprada = bool(dados.get("forma_de_bolo_do_ponto", false))
	GavetaDeNaipesDoBar.comprada = bool(dados.get("gaveta_de_naipes_do_bar", false))
	QuadroDeAvisoDaEsquina.comprada = bool(dados.get("quadro_de_aviso_da_esquina", false))
	RoloDeMassaDaAdega.comprada = bool(dados.get("rolo_de_massa_da_adega", false))
	JardineiraDoQuintal.comprada = bool(dados.get("jardineira_do_quintal", false))
	CaxixiDoPonto.comprada = bool(dados.get("caxixi_do_ponto", false))
	AparelhoDeVaporDoBar.comprada = bool(dados.get("aparelho_de_vapor_do_bar", false))
	BancoDeOnibusDaEsquina.comprada = bool(dados.get("banco_de_onibus_da_esquina", false))
	CoberturaDeVidroDaAdega.comprada = bool(dados.get("cobertura_de_vidro_da_adega", false))
	FogareiroDoQuintal.comprada = bool(dados.get("fogareiro_do_quintal", false))
	PeneiraDeCafeDoPonto.comprada = bool(dados.get("peneira_de_cafe_do_ponto", false))
	MesinhaDeDominóDoBar.comprada = bool(dados.get("mesinha_de_domino_do_bar", false))
	CanteiroDeErvasDaEsquina.comprada = bool(dados.get("canteiro_de_ervas_da_esquina", false))
	PrateleiraDeConservasDaAdega.comprada = bool(dados.get("prateleira_de_conservas_da_adega", false))
	BancoDeCipóDoQuintal.comprada = bool(dados.get("banco_de_cipo_do_quintal", false))
	ManteigueiraDoPonto.comprada = bool(dados.get("manteigueira_do_ponto", false))
	ApitoDaRodadaDoBar.comprada = bool(dados.get("apito_da_rodada_do_bar", false))
	MuralDeDesenhoDaEsquina.comprada = bool(dados.get("mural_de_desenho_da_esquina", false))
	QueijeiraDaAdega.comprada = bool(dados.get("queijeira_da_adega", false))
	GaiolaDoSabiaDoQuintal.comprada = bool(dados.get("gaiola_do_sabia_do_quintal", false))
	CadeiraDeBalancoDoPonto.comprada = bool(dados.get("cadeira_de_balanco_do_ponto", false))
	SifaoDeCervejaDoBar.comprada = bool(dados.get("sifao_de_cerveja_do_bar", false))
	CalçadaDeMosaicoDaEsquina.comprada = bool(dados.get("calcada_de_mosaico_da_esquina", false))
	TorneiraDeBarrilDaAdega.comprada = bool(dados.get("torneira_de_barril_da_adega", false))
	MoinhoDeVentoSolarDoQuintal.comprada = bool(dados.get("moinho_de_vento_solar_do_quintal", false))
	BandejaDeQuitutesDoPonto.comprada = bool(dados.get("bandeja_de_quitutes_do_ponto", false))
	EscadinhaDeBarDoBar.comprada = bool(dados.get("escadinha_de_bar_do_bar", false))
	PosteDeAvisoDaEsquina.comprada = bool(dados.get("poste_de_aviso_da_esquina", false))
	DiarinhaDeContasDaAdega.comprada = bool(dados.get("diarinha_de_contas_da_adega", false))
	ChuveirinhoDaHortaDoQuintal.comprada = bool(dados.get("chuveirinho_da_horta_do_quintal", false))
	CortaPapelDoPonto.comprada = bool(dados.get("corta_papel_do_ponto", false))
	TampaDeBarrilDoBar.comprada = bool(dados.get("tampa_de_barril_do_bar", false))
	PortaBicicletaDaEsquina.comprada = bool(dados.get("porta_bicicleta_da_esquina", false))
	CortinaDeRetalhosDaAdega.comprada = bool(dados.get("cortina_de_retalhos_da_adega", false))
	SuporteDeMangueiraDoQuintal.comprada = bool(dados.get("suporte_de_mangueira_do_quintal", false))
	CachepoDeCrocheDoPonto.comprada = bool(dados.get("cachepo_de_croche_do_ponto", false))
	QuadroDeClassificaçãoDoBar.comprada = bool(dados.get("quadro_de_classificacao_do_bar", false))
	LixeiraComunitariaDaEsquina.comprada = bool(dados.get("lixeira_comunitaria_da_esquina", false))
	TábuaDeQueijosDaAdega.comprada = bool(dados.get("tabua_de_queijos_da_adega", false))
	CanteiroDeFloresDoQuintal.comprada = bool(dados.get("canteiro_de_flores_do_quintal", false))
	BorrifadorDePlantaDoPonto.comprada = bool(dados.get("borrifador_de_planta_do_ponto", false))
	GeloDeLataDoBar.comprada = bool(dados.get("gelo_de_lata_do_bar", false))
	BicicletarioDaEsquina.comprada = bool(dados.get("bicicletario_da_esquina", false))
	RapaduraDoBalcãoDaAdega.comprada = bool(dados.get("rapadura_do_balcao_da_adega", false))
	VaralDeErvasDoQuintal.comprada = bool(dados.get("varal_de_ervas_do_quintal", false))
	PortaGuardanapoDePanoDoPonto.comprada = bool(dados.get("porta_guardanapo_de_pano_do_ponto", false))
	CaixaDeMusicaDoBar.comprada = bool(dados.get("caixa_de_musica_do_bar", false))
	BocaDeLoboDaEsquina.comprada = bool(dados.get("boca_de_lobo_da_esquina", false))
	CaixinhaDePimentaDaAdega.comprada = bool(dados.get("caixinha_de_pimenta_da_adega", false))
	ChaleiraDeFumacaDoQuintal.comprada = bool(dados.get("chaleira_de_fumaca_do_quintal", false))
	FerrinhoDeUnhaDoPonto.comprada = bool(dados.get("ferrinho_de_unha_do_ponto", false))
	CanecoDeAluminioDoBar.comprada = bool(dados.get("caneco_de_aluminio_do_bar", false))
	LombadaDaEsquina.comprada = bool(dados.get("lombada_da_esquina", false))
	GarrafaDePingaDaAdega.comprada = bool(dados.get("garrafa_de_pinga_da_adega", false))
	CordãoDeVaralDoQuintal.comprada = bool(dados.get("cordao_de_varal_do_quintal", false))
	TorneirinhaDaPiaDoPonto.comprada = bool(dados.get("torneirinha_da_pia_do_ponto", false))
	MuralDeRecadosDoBar.comprada = bool(dados.get("mural_de_recados_do_bar", false))
	PlacaDaRuaDaEsquina.comprada = bool(dados.get("placa_da_rua_da_esquina", false))
	CestinhaDePãoDaAdega.comprada = bool(dados.get("cestinha_de_pao_da_adega", false))
	FogãoALenhaDoQuintal.comprada = bool(dados.get("fogao_a_lenha_do_quintal", false))
	AbreGarrafaDeBalcãoDoPonto.comprada = bool(dados.get("abre_garrafa_de_balcao_do_ponto", false))
	GeladeiraDePortaAbertaDoBar.comprada = bool(dados.get("geladeira_de_porta_aberta_do_bar", false))
	MeioFioPintadoDaEsquina.comprada = bool(dados.get("meio_fio_pintado_da_esquina", false))
	TapeteDePalhaDaAdega.comprada = bool(dados.get("tapete_de_palha_da_adega", false))
	RodaDePneuDoQuintal.comprada = bool(dados.get("roda_de_pneu_do_quintal", false))
	MolduraDoBalcaoDoPonto.comprada = bool(dados.get("moldura_da_balcao_do_ponto", false))
	PortaTrecoDaCozinhaDoBar.comprada = bool(dados.get("porta_treco_da_cozinha_do_bar", false))
	JardineiraDaMuretaDaEsquina.comprada = bool(dados.get("jardineira_da_mureta_da_esquina", false))
	CuscuzDaPanelaDaAdega.comprada = bool(dados.get("cuscuz_da_panela_da_adega", false))
	VaralDePanoDePratoDoQuintal.comprada = bool(dados.get("varal_de_pano_de_prato_do_quintal", false))
	FiltroDeCaféDoBalcãoDoPonto.comprada = bool(dados.get("filtro_de_cafe_do_balcao_do_ponto", false))
	TabuletaDeNeonDoBar.comprada = bool(dados.get("tabuleta_de_neon_do_bar", false))
	LampiãoDaEsquina.comprada = bool(dados.get("lampiao_da_esquina", false))
	PilhaDeLenhaDaAdega.comprada = bool(dados.get("pilha_de_lenha_da_adega", false))
	CasaDePassarinhoDoQuintal.comprada = bool(dados.get("casa_de_passarinho_do_quintal", false))
	CaixaRegistradoraDoPonto.comprada = bool(dados.get("caixa_registradora_do_ponto", false))
	SinoDaPortaDoBar.comprada = bool(dados.get("sino_da_porta_do_bar", false))
	PlacaDeRuaDaEsquina.comprada = bool(dados.get("placa_de_rua_da_esquina", false))
	SuqueiraDaAdega.comprada = bool(dados.get("suqueira_da_adega", false))
	TanqueDeRoupaDoQuintal.comprada = bool(dados.get("tanque_de_roupa_do_quintal", false))
	PortaGuardanapoDoPonto.comprada = bool(dados.get("porta_guardanapo_do_ponto", false))
	CoolerDaCervejaDoBar.comprada = bool(dados.get("cooler_da_cerveja_do_bar", false))
	BancoDePraçaDaEsquina.comprada = bool(dados.get("banco_de_praca_da_esquina", false))
	JambeiroDaAdega.comprada = bool(dados.get("jambeiro_da_adega", false))
	PoleiroDoQuintal.comprada = bool(dados.get("poleiro_do_quintal", false))
	VitrineDeBoloDoPonto.comprada = bool(dados.get("vitrine_de_bolo_do_ponto", false))
	MesaDeSinucaDoBar.comprada = bool(dados.get("mesa_de_sinuca_do_bar", false))
	FlorDaCalçadaDaEsquina.comprada = bool(dados.get("flor_da_calcada_da_esquina", false))
	DoceDeLeiteDaAdega.comprada = bool(dados.get("doce_de_leite_da_adega", false))
	CanteiroDeFlorDoQuintal.comprada = bool(dados.get("canteiro_de_flor_do_quintal", false))
	LivrinhoDeReceitaDoPonto.comprada = bool(dados.get("livrinho_de_receita_do_ponto", false))
	RádioDoBalcãoDoBar.comprada = bool(dados.get("radio_do_balcao_do_bar", false))
	CandeeiroDaEsquina.comprada = bool(dados.get("candeeiro_da_esquina", false))
	TamborDeCachaçaDaAdega.comprada = bool(dados.get("tambor_de_cachaca_da_adega", false))
	HortaDoQuintal.comprada = bool(dados.get("horta_do_quintal", false))
	PrateleiraDePoteDoPonto.comprada = bool(dados.get("prateleira_de_pote_do_ponto", false))
	ToalhaDaMesaDoBar.comprada = bool(dados.get("toalha_da_mesa_do_bar", false))
	QuiosqueDaEsquina.comprada = bool(dados.get("quiosque_da_esquina", false))
	CuscuzeiroDaAdega.comprada = bool(dados.get("cuscuzeiro_da_adega", false))
	ChuchueiraDoQuintal.comprada = bool(dados.get("chuchueira_do_quintal", false))
	CaixaDeBiscoitoDoPonto.comprada = bool(dados.get("caixa_de_biscoito_do_ponto", false))
	CinzeiroDaMesaDoBar.comprada = bool(dados.get("cinzeiro_da_mesa_do_bar", false))
	PosteDeMadeiraDaEsquina.comprada = bool(dados.get("poste_de_madeira_da_esquina", false))
	GamelaDaAdega.comprada = bool(dados.get("gamela_da_adega", false))
	FogueiraDoQuintal.comprada = bool(dados.get("fogueira_do_quintal", false))
	MoedorDeCaféDoPonto.comprada = bool(dados.get("moedor_de_cafe_do_ponto", false))
	CofreDoBar.comprada = bool(dados.get("cofre_do_bar", false))
	BancaDaFeiraDaEsquina.comprada = bool(dados.get("banca_da_feira_da_esquina", false))
	FornoDePãoDaAdega.comprada = bool(dados.get("forno_de_pao_da_adega", false))
	CapoeiraDoQuintal.comprada = bool(dados.get("capoeira_do_quintal", false))
	FiltroDeÁguaDoPonto.comprada = bool(dados.get("filtro_de_agua_do_ponto", false))
	PortaGuardaChuvaDoBar.comprada = bool(dados.get("porta_guarda_chuva_do_bar", false))
	BanquinhoDaCalçadaDaEsquina.comprada = bool(dados.get("banquinho_da_calcada_da_esquina", false))
	GamelaDePedraDaAdega.comprada = bool(dados.get("gamela_de_pedra_da_adega", false))
	TerreiroDoQuintal.comprada = bool(dados.get("terreiro_do_quintal", false))
	CaixaDeFeijãoDoPonto.comprada = bool(dados.get("caixa_de_feijao_do_ponto", false))
	CabideiroDoBar.comprada = bool(dados.get("cabideiro_do_bar", false))
	CanteiroDeCactoDaEsquina.comprada = bool(dados.get("canteiro_de_cacto_da_esquina", false))
	TapeteDeRetalhoDaAdega.comprada = bool(dados.get("tapete_de_retalho_da_adega", false))
	PomarDoQuintal.comprada = bool(dados.get("pomar_do_quintal", false))
	CampainhaDoPonto.comprada = bool(dados.get("campainha_do_ponto", false))
	CaveDoBar.comprada = bool(dados.get("cave_do_bar", false))
	CanteiroDeErvaDaEsquina.comprada = bool(dados.get("canteiro_de_erva_da_esquina", false))
	BalaioDaAdega.comprada = bool(dados.get("balaio_da_adega", false))
	ChiqueirinhoDoQuintal.comprada = bool(dados.get("chiqueirinho_do_quintal", false))
	BalcãoDeMadeiraDoPonto.comprada = bool(dados.get("balcao_de_madeira_do_ponto", false))
	BandejaDoBar.comprada = bool(dados.get("bandeja_do_bar", false))
	PosteDaRuaDaEsquina.comprada = bool(dados.get("poste_da_rua_da_esquina", false))
	AlgibeiraDaAdega.comprada = bool(dados.get("algibeira_da_adega", false))
	CurralDoQuintal.comprada = bool(dados.get("curral_do_quintal", false))
	CadernetaDoFreguêsDoPonto.comprada = bool(dados.get("caderneta_do_fregues_do_ponto", false))
	TachoDoBar.comprada = bool(dados.get("tachao_do_bar", false))
	CanteiroDeHortelãDaEsquina.comprada = bool(dados.get("canteiro_de_hortela_da_esquina", false))
	GamelaDeBarroDaAdega.comprada = bool(dados.get("gamela_de_barro_da_adega", false))
	PéDeLaranjaDoQuintal.comprada = bool(dados.get("pe_de_laranja_do_quintal", false))
	GarrafeiraDoPonto.comprada = bool(dados.get("garrafeira_do_ponto", false))
	TábuaDeFriosDoBar.comprada = bool(dados.get("tabua_de_frios_do_bar", false))
	MuretaDaCalçadaDaEsquina.comprada = bool(dados.get("mureta_da_calcada_da_esquina", false))
	BorboletárioDaAdega.comprada = bool(dados.get("borboletario_da_adega", false))
	ChurrasqueiraDoQuintal.comprada = bool(dados.get("churrasqueira_do_quintal", false))
	NinhoDePássaroDoPonto.comprada = bool(dados.get("ninho_de_passaro_do_ponto", false))
	EsterilizadorDoBar.comprada = bool(dados.get("esterilizador_do_bar", false))
	FloreiraDaJanelaDaEsquina.comprada = bool(dados.get("floreria_da_janela_da_esquina", false))
	TachoDeDoceDaAdega.comprada = bool(dados.get("tacho_de_doce_da_adega", false))
	CanteiroDeGirassolDoQuintal.comprada = bool(dados.get("canteiro_de_girassol_do_quintal", false))
	CaixaDeFósforoDoPonto.comprada = bool(dados.get("caixa_de_fosforo_do_ponto", false))
	ApitoDoBar.comprada = bool(dados.get("apito_do_bar", false))
	LixeiraDaCalçadaDaEsquina.comprada = bool(dados.get("lixeira_da_calcada_da_esquina", false))
	JanelaDeMadeiraDaAdega.comprada = bool(dados.get("janela_de_madeira_da_adega", false))
	CanteiroDeBabosaDoQuintal.comprada = bool(dados.get("canteiro_de_babosa_do_quintal", false))
	PortaVassouraDoPonto.comprada = bool(dados.get("porta_vassoura_do_ponto", false))
	RegistroDoBar.comprada = bool(dados.get("registro_do_bar", false))
	CacimbaDaEsquina.comprada = bool(dados.get("cacimba_da_esquina", false))
	PilãoDaAdega.comprada = bool(dados.get("pilao_da_adega", false))
	GalinheiroNovoDoQuintal.comprada = bool(dados.get("galinheiro_novo_do_quintal", false))
	PesaDeBalançaDoPonto.comprada = bool(dados.get("pesa_de_balanca_do_ponto", false))
	CoadorDoBar.comprada = bool(dados.get("coador_do_bar", false))
	MarcadorDeVagaDaEsquina.comprada = bool(dados.get("marcador_de_vaga_da_esquina", false))
	FumeiroDaAdega.comprada = bool(dados.get("fumeiro_da_adega", false))
	CanteiroDeOrquídeaDoQuintal.comprada = bool(dados.get("canteiro_de_orquidea_do_quintal", false))
	BarricaDeCarvalhoDaAdega.comprada = bool(dados.get("barrica_de_carvalho_da_adega", false))
	CalendárioDeParedeDoPonto.comprada = bool(dados.get("calendario_de_parede_do_ponto", false))
	RolhaDoBar.comprada = bool(dados.get("rolha_do_bar", false))
	CaixaDeGeloDaEsquina.comprada = bool(dados.get("caixa_de_gelo_da_esquina", false))
	ColmeiaDoQuintal.comprada = bool(dados.get("colmeia_do_quintal", false))
	LampiãoDoPonto.comprada = bool(dados.get("lampiao_do_ponto", false))
	CanecaDeEstanhoDoBar.comprada = bool(dados.get("caneca_de_estanho_do_bar", false))
	BilheteDaLoteriaDaEsquina.comprada = bool(dados.get("bilhete_da_loteria_da_esquina", false))
	TarecoDaAdega.comprada = bool(dados.get("tareco_da_adega", false))
	BalaioDoQuintal.comprada = bool(dados.get("balaio_do_quintal", false))
	HidranteDaEsquina.comprada = bool(dados.get("hidrante_da_esquina", false))
	BandejaDeBalcãoDoPonto.comprada = bool(dados.get("bandeja_de_balcao_do_ponto", false))
	VitrolaDoBar.comprada = bool(dados.get("vitrola_do_bar", false))
	TaçaDeCristalDaAdega.comprada = bool(dados.get("taca_de_cristal_da_adega", false))
	MarmeleiroDoQuintal.comprada = bool(dados.get("marmeleiro_do_quintal", false))
	PrateleiraDeVidroDoPonto.comprada = bool(dados.get("prateleira_de_vidro_do_ponto", false))
	TorneiraDeChoppDoBar.comprada = bool(dados.get("torneira_de_chopp_do_bar", false))
	BandeiraDeFeiraDaEsquina.comprada = bool(dados.get("bandeira_de_feira_da_esquina", false))
	FunilDeCobreDaAdega.comprada = bool(dados.get("funil_de_cobre_da_adega", false))
	HortaDeTemperoDoQuintal.comprada = bool(dados.get("horta_de_tempero_do_quintal", false))
	AbajurDeBalcãoDoPonto.comprada = bool(dados.get("abajur_de_balcao_do_ponto", false))
	QuadroDeFotosDoBar.comprada = bool(dados.get("quadro_de_fotos_do_bar", false))
	PontoDeTáxiDaEsquina.comprada = bool(dados.get("ponto_de_taxi_da_esquina", false))
	EspelhoDoBalcãoDaAdega.comprada = bool(dados.get("espelho_do_balcao_da_adega", false))
	BebedouroDePássaroDoQuintal.comprada = bool(dados.get("bebedouro_de_passaro_do_quintal", false))
	MáquinaDeCartãoDoPonto.comprada = bool(dados.get("maquina_de_cartao_do_ponto", false))
	GarrafaTérmicaDoBar.comprada = bool(dados.get("garrafa_termica_do_bar", false))
	BancaDeÁguaDeCocoDaEsquina.comprada = bool(dados.get("banca_de_agua_de_coco_da_esquina", false))
	GarrafãoDeVinhoDaAdega.comprada = bool(dados.get("garrafao_de_vinho_da_adega", false))
	PéDePimentaDoQuintal.comprada = bool(dados.get("pe_de_pimenta_do_quintal", false))
	MáquinaDeCosturaDoPonto.comprada = bool(dados.get("maquina_de_costura_do_ponto", false))
	LousaDoBar.comprada = bool(dados.get("lousa_do_bar", false))
	CaixaDeDoaçãoDaEsquina.comprada = bool(dados.get("caixa_de_doacao_da_esquina", false))
	CaixaDeCharutosDaAdega.comprada = bool(dados.get("caixa_de_charutos_da_adega", false))
	ViveiroDeMudasDoQuintal.comprada = bool(dados.get("viveiro_de_mudas_do_quintal", false))
	CabideDeCasacosDoPonto.comprada = bool(dados.get("cabide_de_casacos_do_ponto", false))
	PaliteiroDoBar.comprada = bool(dados.get("paliteiro_do_bar", false))
	MesaDeFutebolDeBotãoDaEsquina.comprada = bool(dados.get("mesa_de_futebol_de_botao_da_esquina", false))
	DornaDaAdega.comprada = bool(dados.get("dorna_da_adega", false))
	TanqueDePeixeDoQuintal.comprada = bool(dados.get("tanque_de_peixe_do_quintal", false))
	CaixaDePapelDePresenteDoPonto.comprada = bool(dados.get("caixa_de_papel_de_presente_do_ponto", false))
	CofreDoTrocoDoBar.comprada = bool(dados.get("cofre_do_troco_do_bar", false))
	BarracaDePastelDaEsquina.comprada = bool(dados.get("barraca_de_pastel_da_esquina", false))
	PrateleiraDeConservaDaAdega.comprada = bool(dados.get("prateleira_de_conserva_da_adega", false))
	BancadaDeVasosDoQuintal.comprada = bool(dados.get("bancada_de_vasos_do_quintal", false))
	LivroDeCaixaDoPonto.comprada = bool(dados.get("livro_de_caixa_do_ponto", false))
	SuporteDeGuardanapoDoBar.comprada = bool(dados.get("suporte_de_guardanapo_do_bar", false))
	GirassolDaEsquina.comprada = bool(dados.get("girassol_da_esquina", false))
	EscaninhoDeDoceDaAdega.comprada = bool(dados.get("escaninho_de_doce_da_adega", false))
	CasinhaDeCachorroDoQuintal.comprada = bool(dados.get("casinha_de_cachorro_do_quintal", false))
	EspelhoDeProvadorDoPonto.comprada = bool(dados.get("espelho_de_provador_do_ponto", false))
	BaldeDeGeloDoBar.comprada = bool(dados.get("balde_de_gelo_do_bar", false))
	PipaDeCometaDaEsquina.comprada = bool(dados.get("pipa_de_cometa_da_esquina", false))
	TamboreteDeBalcãoDaAdega.comprada = bool(dados.get("tamborete_de_balcao_da_adega", false))
	PéDeInhameDoQuintal.comprada = bool(dados.get("pe_de_inhame_do_quintal", false))
	MáquinaDeDatilografiaDoPonto.comprada = bool(dados.get("maquina_de_datilografia_do_ponto", false))
	JarrinhaDeSucoDoBar.comprada = bool(dados.get("jarrinha_de_suco_do_bar", false))
	MesaDeXadrezDaEsquina.comprada = bool(dados.get("mesa_de_xadrez_da_esquina", false))
	PortaOvosDaAdega.comprada = bool(dados.get("porta_ovos_da_adega", false))
	GangorraDoQuintal.comprada = bool(dados.get("gangorra_do_quintal", false))
	EstanteDeSapatoDoPonto.comprada = bool(dados.get("estante_de_sapato_do_ponto", false))
	TripéDeViolãoDoBar.comprada = bool(dados.get("tripe_de_violao_do_bar", false))
	BicicletaDeSorveteDaEsquina.comprada = bool(dados.get("bicicleta_de_sorvete_da_esquina", false))
	RolhaDeCeraDaAdega.comprada = bool(dados.get("rolha_de_cera_da_adega", false))
	BalançoDePneuDoQuintal.comprada = bool(dados.get("balanco_de_pneu_do_quintal", false))
	TabelaDePreçosDoPonto.comprada = bool(dados.get("tabela_de_precos_do_ponto", false))
	PipoqueiraDoBar.comprada = bool(dados.get("pipoqueira_do_bar", false))
	BanquinhoDeConversaDaEsquina.comprada = bool(dados.get("banquinho_de_conversa_da_esquina", false))
	ChaleiraDeAlumínioDaAdega.comprada = bool(dados.get("chaleira_de_aluminio_da_adega", false))
	PupunheiraDoQuintal.comprada = bool(dados.get("pupunheira_do_quintal", false))
	GavetaDeTrocoDoPonto.comprada = bool(dados.get("gaveta_de_troco_do_ponto", false))
	CopoAmericanoDoBar.comprada = bool(dados.get("copo_americano_do_bar", false))
	CarroçaDeFeiraDaEsquina.comprada = bool(dados.get("carroca_de_feira_da_esquina", false))
	EstanteDeGarrafaDaAdega.comprada = bool(dados.get("estante_de_garrafa_da_adega", false))
	PéDeGraviolaDoQuintal.comprada = bool(dados.get("pe_de_graviola_do_quintal", false))
	CestaDeComprasDoPonto.comprada = bool(dados.get("cesta_de_compras_do_ponto", false))
	SuporteDeChavesDoBar.comprada = bool(dados.get("suporte_de_chaves_do_bar", false))
	CarrinhoDePipocaDaEsquina.comprada = bool(dados.get("carrinho_de_pipoca_da_esquina", false))
	PegadorDeGarrafaDaAdega.comprada = bool(dados.get("pegador_de_garrafa_da_adega", false))
	PisoDeTijoloDoQuintal.comprada = bool(dados.get("piso_de_tijolo_do_quintal", false))
	BalançaDeFeiraDoPonto.comprada = bool(dados.get("balanca_de_feira_do_ponto", false))
	AventalDoBar.comprada = bool(dados.get("avental_do_bar", false))
	FonteDeAguaDaEsquina.comprada = bool(dados.get("fonte_de_agua_da_esquina", false))
	DoseiroDaAdega.comprada = bool(dados.get("doseiro_da_adega", false))
	CanteiroDeTemperoDoQuintal.comprada = bool(dados.get("canteiro_de_tempero_do_quintal", false))
	GeladeiraDeBebidaDoPonto.comprada = bool(dados.get("geladeira_de_bebida_do_ponto", false))
	QuadroDeRecadosDoBar.comprada = bool(dados.get("quadro_de_recados_do_bar", false))
	LataDeLixoDaEsquina.comprada = bool(dados.get("lata_de_lixo_da_esquina", false))
	FunilDaAdega.comprada = bool(dados.get("funil_da_adega", false))
	VarandaDoQuintal.comprada = bool(dados.get("varanda_do_quintal", false))
	CadernetaDoPonto.comprada = bool(dados.get("caderneta_do_ponto", false))
	ToalhaDeMesaDoBar.comprada = bool(dados.get("toalha_de_mesa_do_bar", false))
	BancaDeFrutaDaEsquina.comprada = bool(dados.get("banca_de_fruta_da_esquina", false))
	BandejaDaAdega.comprada = bool(dados.get("bandeja_da_adega", false))
	CordaDeRoupaDoQuintal.comprada = bool(dados.get("corda_de_roupa_do_quintal", false))
	CaixaDeIsoporDoPonto.comprada = bool(dados.get("caixa_de_isopor_do_ponto", false))
	SinetaDoBar.comprada = bool(dados.get("sineta_do_bar", false))
	MesaDeDamaDaEsquina.comprada = bool(dados.get("mesa_de_dama_da_esquina", false))
	CoadorDaAdega.comprada = bool(dados.get("coador_da_adega", false))
	BalançoDoQuintal.comprada = bool(dados.get("balanco_do_quintal", false))
	VassouraDoPonto.comprada = bool(dados.get("vassoura_do_ponto", false))
	PortaCopoDoBar.comprada = bool(dados.get("porta_copo_do_bar", false))
	JornalDaEsquina.comprada = bool(dados.get("jornal_da_esquina", false))
	GarrafãoDaAdega.comprada = bool(dados.get("garrafao_da_adega", false))
	FornoDeBarroDoQuintal.comprada = bool(dados.get("forno_de_barro_do_quintal", false))
	SacaDeArrozDoPonto.comprada = bool(dados.get("saca_de_arroz_do_ponto", false))
	FósforoDoBar.comprada = bool(dados.get("fosforo_do_bar", false))
	BandeirinhaDaEsquina.comprada = bool(dados.get("bandeirinha_da_esquina", false))
	CanecaDaAdega.comprada = bool(dados.get("caneca_da_adega", false))
	PoçoDoQuintal.comprada = bool(dados.get("poco_do_quintal", false))
	EsteiraDoPonto.comprada = bool(dados.get("esteira_do_ponto", false))
	BandejaDeAmendoimDoBar.comprada = bool(dados.get("bandeja_de_amendoim_do_bar", false))
	PosteDaEsquina.comprada = bool(dados.get("poste_da_esquina", false))
	EngradadoDaAdega.comprada = bool(dados.get("engradado_da_adega", false))
	BicaDoQuintal.comprada = bool(dados.get("bica_do_quintal", false))
	BalcãoDeFriosDoPonto.comprada = bool(dados.get("balcao_de_frios_do_ponto", false))
	AbajurDoBar.comprada = bool(dados.get("abajur_do_bar", false))
	CoretoDaEsquina.comprada = bool(dados.get("coreto_da_esquina", false))
	GarrafinhaDaAdega.comprada = bool(dados.get("garrafinha_da_adega", false))
	EscorregadorDoQuintal.comprada = bool(dados.get("escorregador_do_quintal", false))
	EtiquetaDoPonto.comprada = bool(dados.get("etiqueta_do_ponto", false))
	GuardanapoDePanoDoBar.comprada = bool(dados.get("guardanapo_de_pano_do_bar", false))
	MuretaDaEsquina.comprada = bool(dados.get("mureta_da_esquina", false))
	GeladeiraDaAdega.comprada = bool(dados.get("geladeira_da_adega", false))
	CapimDoQuintal.comprada = bool(dados.get("capim_do_quintal", false))
	FardoDoPonto.comprada = bool(dados.get("fardo_do_ponto", false))
	PalhinhaDoBar.comprada = bool(dados.get("palhinha_do_bar", false))
	SemáforoDaEsquina.comprada = bool(dados.get("semaforo_da_esquina", false))
	LimãoDaAdega.comprada = bool(dados.get("limao_da_adega", false))
	CerquinhaDoQuintal.comprada = bool(dados.get("cerquinha_do_quintal", false))
	EspelhoDoPonto.comprada = bool(dados.get("espelho_do_ponto", false))
	PrateleiraDoBar.comprada = bool(dados.get("prateleira_do_bar", false))
	CruzaMastroDaEsquina.comprada = bool(dados.get("cruza_mastro_da_esquina", false))
	BocaDaAdega.comprada = bool(dados.get("boca_da_adega", false))
	PéDeJacaDoQuintal.comprada = bool(dados.get("pe_de_jaca_do_quintal", false))
	VidroDeDoceDoPonto.comprada = bool(dados.get("vidro_de_doce_do_ponto", false))
	AbridorDeGarrafaDoBar.comprada = bool(dados.get("abridor_de_garrafa_do_bar", false))
	ParadaDeÔnibusDaEsquina.comprada = bool(dados.get("parada_de_onibus_da_esquina", false))
	BaralhoDaAdega.comprada = bool(dados.get("baralho_da_adega", false))
	LampiãoDoQuintal.comprada = bool(dados.get("lampiao_do_quintal", false))
	SacolaDoPonto.comprada = bool(dados.get("sacola_do_ponto", false))
	MesinhaDoBar.comprada = bool(dados.get("mesinha_do_bar", false))
	GuaritaDaEsquina.comprada = bool(dados.get("guarita_da_esquina", false))
	CopoMedidorDaAdega.comprada = bool(dados.get("copo_medidor_da_adega", false))
	PenaDoQuintal.comprada = bool(dados.get("pena_do_quintal", false))
	RevistaDoPonto.comprada = bool(dados.get("revista_do_ponto", false))
	GeloDoBar.comprada = bool(dados.get("gelo_do_bar", false))
	GuardaChuvaDaEsquina.comprada = bool(dados.get("guarda_chuva_da_esquina", false))
	TampaDaAdega.comprada = bool(dados.get("tampa_da_adega", false))
	CanaletaDoQuintal.comprada = bool(dados.get("canaleta_do_quintal", false))
	ToldoDoPonto.comprada = bool(dados.get("toldo_do_ponto", false))
	AperitivoDoBar.comprada = bool(dados.get("aperitivo_do_bar", false))
	BueiroDaEsquina.comprada = bool(dados.get("bueiro_da_esquina", false))
	BojoDaAdega.comprada = bool(dados.get("bojo_da_adega", false))
	CachimboDoQuintal.comprada = bool(dados.get("cachimbo_do_quintal", false))
	SacolinhaDoPonto.comprada = bool(dados.get("sacolinha_do_ponto", false))
	EscumadeiraDoBar.comprada = bool(dados.get("escumadeira_do_bar", false))
	CanteiroDaEsquina.comprada = bool(dados.get("canteiro_da_esquina", false))
	MoedorDaAdega.comprada = bool(dados.get("moedor_da_adega", false))
	PaleteDoQuintal.comprada = bool(dados.get("palete_do_quintal", false))
	PanoDoPonto.comprada = bool(dados.get("pano_do_ponto", false))
	TremocoDoBar.comprada = bool(dados.get("tremoco_do_bar", false))
	SarjetaDaEsquina.comprada = bool(dados.get("sarjeta_da_esquina", false))
	BicaDaAdega.comprada = bool(dados.get("bica_da_adega", false))
	JabuticabaDoQuintal.comprada = bool(dados.get("jabuticaba_do_quintal", false))
	RoloDoPonto.comprada = bool(dados.get("rolo_do_ponto", false))
	PetiscoDoBar.comprada = bool(dados.get("petisco_do_bar", false))
	ParadaDaEsquina.comprada = bool(dados.get("parada_da_esquina", false))
	CubaDaAdega.comprada = bool(dados.get("cuba_da_adega", false))
	CachoDoQuintal.comprada = bool(dados.get("cacho_do_quintal", false))
	MoedaDoPonto.comprada = bool(dados.get("moeda_do_ponto", false))
	DedoDuroDoBar.comprada = bool(dados.get("dedo_duro_do_bar", false))
	FioDaEsquina.comprada = bool(dados.get("fio_da_esquina", false))
	TalonDaAdega.comprada = bool(dados.get("talon_da_adega", false))
	MoitaDoQuintal.comprada = bool(dados.get("moita_do_quintal", false))
	VitrolaDoPonto.comprada = bool(dados.get("vitrola_do_ponto", false))
	SambaDoBar.comprada = bool(dados.get("samba_do_bar", false))
	CorreioDaEsquina.comprada = bool(dados.get("correio_da_esquina", false))
	DoseDaAdega.comprada = bool(dados.get("dose_da_adega", false))
	MangaDoQuintal.comprada = bool(dados.get("manga_do_quintal", false))
	ToldoDobradoDoPonto.comprada = bool(dados.get("toldo_dobrado_do_ponto", false))
	ChopeDoBar.comprada = bool(dados.get("chope_do_bar", false))
	GiroDaEsquina.comprada = bool(dados.get("giro_da_esquina", false))
	CorticaDaAdega.comprada = bool(dados.get("cortica_da_adega", false))
	CoqueiroDoQuintal.comprada = bool(dados.get("coqueiro_do_quintal", false))
	BilheteDoPonto.comprada = bool(dados.get("bilhete_do_ponto", false))
	CanecaDoBar.comprada = bool(dados.get("caneca_do_bar", false))
	JogoDaEsquina.comprada = bool(dados.get("jogo_da_esquina", false))
	LunetaDaAdega.comprada = bool(dados.get("luneta_da_adega", false))
	CercadoDoQuintal.comprada = bool(dados.get("cercado_do_quintal", false))
	VitrineDoPonto.comprada = bool(dados.get("vitrine_do_ponto", false))
	DadoDoBar.comprada = bool(dados.get("dado_do_bar", false))
	LadeiraDaEsquina.comprada = bool(dados.get("ladeira_da_esquina", false))
	PrateleiraDaAdega.comprada = bool(dados.get("prateleira_da_adega", false))
	AmoreiraDoQuintal.comprada = bool(dados.get("amoreira_do_quintal", false))
	PeseiroDoPonto.comprada = bool(dados.get("peseiro_do_ponto", false))
	FosqueiroDoBar.comprada = bool(dados.get("fosqueiro_do_bar", false))
	MuroDaEsquina.comprada = bool(dados.get("muro_da_esquina", false))
	CaixaDaAdega.comprada = bool(dados.get("caixa_da_adega", false))
	CafucaDoQuintal.comprada = bool(dados.get("cafuca_do_quintal", false))
	ToldoBrancoDoPonto.comprada = bool(dados.get("toldo_branco_do_ponto", false))
	DoseDiaDoBar.comprada = bool(dados.get("dose_dia_do_bar", false))
	CurvaDaEsquina.comprada = bool(dados.get("curva_da_esquina", false))
	AlambiqueNovoDaAdega.comprada = bool(dados.get("alambique_novo_da_adega", false))
	JambeiroDoQuintal.comprada = bool(dados.get("jambeiro_do_quintal", false))
	VitrolaDeMoedaDoPonto.comprada = bool(dados.get("vitrola_de_moeda_do_ponto", false))
	CopoLongoDoBar.comprada = bool(dados.get("copo_longo_do_bar", false))
	PosteDaRodagemDaEsquina.comprada = bool(dados.get("poste_da_rodagem_da_esquina", false))
	RolhaDeArameDaAdega.comprada = bool(dados.get("rolha_de_arame_da_adega", false))
	AbacateiroDoQuintal.comprada = bool(dados.get("abacateiro_do_quintal", false))
	ToldoDeLonaDoPonto.comprada = bool(dados.get("toldo_de_lona_do_ponto", false))
	ChinelinhoDoBar.comprada = bool(dados.get("chinelinho_do_bar", false))
	PosteDaSarjetaDaEsquina.comprada = bool(dados.get("poste_da_sarjeta_da_esquina", false))
	RodoDaAdega.comprada = bool(dados.get("rodo_da_adega", false))
	BanquinhoDaVarandaDoQuintal.comprada = bool(dados.get("banquinho_da_varanda_do_quintal", false))
	JornalDoPonto.comprada = bool(dados.get("jornal_do_ponto", false))
	GuardaSolDoBar.comprada = bool(dados.get("guarda_sol_do_bar", false))
	ChafarizDaEsquina.comprada = bool(dados.get("chafariz_da_esquina", false))
	TampaDeLataDaAdega.comprada = bool(dados.get("tampa_de_lata_da_adega", false))
	LenhaDoQuintal.comprada = bool(dados.get("lenha_do_quintal", false))
	CalendarioDoPonto.comprada = bool(dados.get("calendario_do_ponto", false))
	FosforinhoDoBar.comprada = bool(dados.get("fosforinho_do_bar", false))
	TaxiDaEsquina.comprada = bool(dados.get("taxi_da_esquina", false))
	TorneiraNovaDaAdega.comprada = bool(dados.get("torneira_nova_da_adega", false))
	GaiolaDoQuintal.comprada = bool(dados.get("gaiola_do_quintal", false))
	EstanteDoPonto.comprada = bool(dados.get("estante_do_ponto", false))
	AzulejoDoBar.comprada = bool(dados.get("azulejo_do_bar", false))
	PedraDaEsquina.comprada = bool(dados.get("pedra_da_esquina", false))
	BicoDaAdega.comprada = bool(dados.get("bico_da_adega", false))
	GalinhaDoQuintal.comprada = bool(dados.get("galinha_do_quintal", false))
	RelogioDoPonto.comprada = bool(dados.get("relogio_do_ponto", false))
	ComandaDoBar.comprada = bool(dados.get("comanda_do_bar", false))
	TotemDaEsquina.comprada = bool(dados.get("totem_da_esquina", false))
	PingadeiraDaAdega.comprada = bool(dados.get("pingadeira_da_adega", false))
	CacimbaDoQuintal.comprada = bool(dados.get("cacimba_do_quintal", false))
	VentiladorDoPonto.comprada = bool(dados.get("ventilador_do_ponto", false))
	CervejeiraDoBar.comprada = bool(dados.get("cervejeira_do_bar", false))
	BalancoDaEsquina.comprada = bool(dados.get("balanco_da_esquina", false))
	PetiscoDaAdega.comprada = bool(dados.get("petisco_da_adega", false))
	RedeDoQuintal.comprada = bool(dados.get("rede_do_quintal", false))
	CortinaDoPonto.comprada = bool(dados.get("cortina_do_ponto", false))
	CoqueteleiraDoBar.comprada = bool(dados.get("coqueteleira_do_bar", false))
	BasqueteDaEsquina.comprada = bool(dados.get("basquete_da_esquina", false))
	PoraoDaAdega.comprada = bool(dados.get("porao_da_adega", false))
	ComposteiraDoQuintal.comprada = bool(dados.get("composteira_do_quintal", false))
	CapachoDoPonto.comprada = bool(dados.get("capacho_do_ponto", false))
	ChoppeiraDoBar.comprada = bool(dados.get("choppeira_do_bar", false))
	PipocaDaEsquina.comprada = bool(dados.get("pipoca_da_esquina", false))
	QueijoDaAdega.comprada = bool(dados.get("queijo_da_adega", false))
	GatoDoQuintal.comprada = bool(dados.get("gato_do_quintal", false))
	BrindeDoPonto.comprada = bool(dados.get("brinde_do_ponto", false))
	AcarajeDoBar.comprada = bool(dados.get("acaraje_do_bar", false))
	DominoDaEsquina.comprada = bool(dados.get("domino_da_esquina", false))
	BarricaDaAdega.comprada = bool(dados.get("barrica_da_adega", false))
	SamambaiaDoQuintal.comprada = bool(dados.get("samambaia_do_quintal", false))
	FitaDoPonto.comprada = bool(dados.get("fita_do_ponto", false))
	LuminariaDoBar.comprada = bool(dados.get("luminaria_do_bar", false))
	BolaDaEsquina.comprada = bool(dados.get("bola_da_esquina", false))
	AzeitonaDaAdega.comprada = bool(dados.get("azeitona_da_adega", false))
	VasoDoQuintal.comprada = bool(dados.get("vaso_do_quintal", false))
	EmbalagemDoPonto.comprada = bool(dados.get("embalagem_do_ponto", false))
	PastelDoBar.comprada = bool(dados.get("pastel_do_bar", false))
	PapagaioDaEsquina.comprada = bool(dados.get("papagaio_da_esquina", false))
	RapaduraDaAdega.comprada = bool(dados.get("rapadura_da_adega", false))
	BanquinhoDoQuintal.comprada = bool(dados.get("banquinho_do_quintal", false))
	PortinhaDoPonto.comprada = bool(dados.get("portinha_do_ponto", false))
	CanudoDoBar.comprada = bool(dados.get("canudo_do_bar", false))
	CordaDaEsquina.comprada = bool(dados.get("corda_da_esquina", false))
	SardinhaDaAdega.comprada = bool(dados.get("sardinha_da_adega", false))
	PinguelaDoQuintal.comprada = bool(dados.get("pinguela_do_quintal", false))
	MapaDoPonto.comprada = bool(dados.get("mapa_do_ponto", false))
	BatataDoBar.comprada = bool(dados.get("batata_do_bar", false))
	PiaoDaEsquina.comprada = bool(dados.get("piao_da_esquina", false))
	LinguicaDaAdega.comprada = bool(dados.get("linguica_da_adega", false))
	MelanciaDoQuintal.comprada = bool(dados.get("melancia_do_quintal", false))
	CabideDoPonto.comprada = bool(dados.get("cabide_do_ponto", false))
	GuaranaDoBar.comprada = bool(dados.get("guarana_do_bar", false))
	BalaoDaEsquina.comprada = bool(dados.get("balao_da_esquina", false))
	FarofaDaAdega.comprada = bool(dados.get("farofa_da_adega", false))
	CanteiroDoQuintal.comprada = bool(dados.get("canteiro_do_quintal", false))
	MostruarioDoPonto.comprada = bool(dados.get("mostruario_do_ponto", false))
	IscaDoBar.comprada = bool(dados.get("isca_do_bar", false))
	PipaDaEsquina.comprada = bool(dados.get("pipa_da_esquina", false))
	PresuntoDaAdega.comprada = bool(dados.get("presunto_da_adega", false))
	PaineiraDoQuintal.comprada = bool(dados.get("paineira_do_quintal", false))
	BalcaoDoPonto.comprada = bool(dados.get("balcao_do_ponto", false))
	PorcaoDoBar.comprada = bool(dados.get("porcao_do_bar", false))
	CocoDaEsquina.comprada = bool(dados.get("coco_da_esquina", false))
	GoiabadaDaAdega.comprada = bool(dados.get("goiabada_da_adega", false))
	FornoDoQuintal.comprada = bool(dados.get("forno_do_quintal", false))
	CaixaDoPonto.comprada = bool(dados.get("caixa_do_ponto", false))
	SucoDoBar.comprada = bool(dados.get("suco_do_bar", false))
	GudeDaEsquina.comprada = bool(dados.get("gude_da_esquina", false))
	CastanhaDaAdega.comprada = bool(dados.get("castanha_da_adega", false))
	MaracujaDoQuintal.comprada = bool(dados.get("maracuja_do_quintal", false))
	ManequimDoPonto.comprada = bool(dados.get("manequim_do_ponto", false))
	RefriDoBar.comprada = bool(dados.get("refri_do_bar", false))
	BandeiraDaEsquina.comprada = bool(dados.get("bandeira_da_esquina", false))
	CanjicaDaAdega.comprada = bool(dados.get("canjica_da_adega", false))
	JabutiDoQuintal.comprada = bool(dados.get("jabuti_do_quintal", false))
	AdesivoDoPonto.comprada = bool(dados.get("adesivo_do_ponto", false))
	EscondidinhoDoBar.comprada = bool(dados.get("escondidinho_do_bar", false))
	DiqueDaEsquina.comprada = bool(dados.get("dique_da_esquina", false))
	MandiocaDaAdega.comprada = bool(dados.get("mandioca_da_adega", false))
	BromeliaDoQuintal.comprada = bool(dados.get("bromelia_do_quintal", false))
	AraraDoPonto.comprada = bool(dados.get("arara_do_ponto", false))
	CaldoDoBar.comprada = bool(dados.get("caldo_do_bar", false))
	CordaoDaEsquina.comprada = bool(dados.get("cordao_da_esquina", false))
	CafezinhoDaAdega.comprada = bool(dados.get("cafezinho_da_adega", false))
	ParreiraDoQuintal.comprada = bool(dados.get("parreira_do_quintal", false))
	MontraDoPonto.comprada = bool(dados.get("montra_do_ponto", false))
	MilhoDoBar.comprada = bool(dados.get("milho_do_bar", false))
	MalhaDaEsquina.comprada = bool(dados.get("malha_da_esquina", false))
	ProvoloneDaAdega.comprada = bool(dados.get("provolone_da_adega", false))
	ChaleDoQuintal.comprada = bool(dados.get("chale_do_quintal", false))
	AventalDoPonto.comprada = bool(dados.get("avental_do_ponto", false))
	TiraGostoDoBar.comprada = bool(dados.get("tira_gosto_do_bar", false))
	MoedaDaEsquina.comprada = bool(dados.get("moeda_da_esquina", false))
	CocadaDaAdega.comprada = bool(dados.get("cocada_da_adega", false))
	PitangaDoQuintal.comprada = bool(dados.get("pitanga_do_quintal", false))
	SacoleDoPonto.comprada = bool(dados.get("sacole_do_ponto", false))
	CuscuzDoBar.comprada = bool(dados.get("cuscuz_do_bar", false))
	BecoDaEsquina.comprada = bool(dados.get("beco_da_esquina", false))
	PolentaDaAdega.comprada = bool(dados.get("polenta_da_adega", false))
	JasmimDoQuintal.comprada = bool(dados.get("jasmim_do_quintal", false))
	CartazDoPonto.comprada = bool(dados.get("cartaz_do_ponto", false))
	PetiscadaDoBar.comprada = bool(dados.get("petiscada_do_bar", false))
	CarrocaDaEsquina.comprada = bool(dados.get("carroca_da_esquina", false))
	CaipirinhaDaAdega.comprada = bool(dados.get("caipirinha_da_adega", false))
	SabiaDoQuintal.comprada = bool(dados.get("sabia_do_quintal", false))
	FileteDoPonto.comprada = bool(dados.get("filete_do_ponto", false))
	SucoDaFarinhaDoBar.comprada = bool(dados.get("suco_da_farinha_do_bar", false))
	BueiroLisoDaEsquina.comprada = bool(dados.get("bueiro_liso_da_esquina", false))
	BroaDaAdega.comprada = bool(dados.get("broa_da_adega", false))
	PitangueiraDoQuintal.comprada = bool(dados.get("pitangueira_do_quintal", false))
	EtiquetaPrecoDoPonto.comprada = bool(dados.get("etiqueta_preco_do_ponto", false))
	SorveteDoBar.comprada = bool(dados.get("sorvete_do_bar", false))
	BueiroNovoDaEsquina.comprada = bool(dados.get("bueiro_novo_da_esquina", false))
	QueijoProvoloneDaAdega.comprada = bool(dados.get("queijo_provolone_da_adega", false))
	CajuzinhoDoQuintal.comprada = bool(dados.get("cajuzinho_do_quintal", false))
	CorrenteDaPortaDoPonto.comprada = bool(dados.get("corrente_da_porta_do_ponto", false))
	ChinelaoDoBar.comprada = bool(dados.get("chinelao_do_bar", false))
	PicoleDaEsquina.comprada = bool(dados.get("picole_da_esquina", false))
	GarrafaDeCristalDaAdega.comprada = bool(dados.get("garrafa_de_cristal_da_adega", false))
	VarandaDeFlorDoQuintal.comprada = bool(dados.get("varanda_de_flor_do_quintal", false))
	TampeDoBarroDoPonto.comprada = bool(dados.get("tampe_do_barro_do_ponto", false))
	CadernoDeDebitoDoBar.comprada = bool(dados.get("caderno_de_debito_do_bar", false))
	CiscoDaEsquina.comprada = bool(dados.get("cisco_da_esquina", false))
	MatulaDaAdega.comprada = bool(dados.get("matula_da_adega", false))
	VassouraDeCipoDoQuintal.comprada = bool(dados.get("vassoura_de_cipo_do_quintal", false))
	VelaDoPonto.comprada = bool(dados.get("vela_do_ponto", false))
	AguaDeCocoDoBar.comprada = bool(dados.get("agua_de_coco_do_bar", false))
	RachaDaEsquina.comprada = bool(dados.get("racha_da_esquina", false))
	CodornaDaAdega.comprada = bool(dados.get("codorna_da_adega", false))
	HortelaDoQuintal.comprada = bool(dados.get("hortela_do_quintal", false))
	BalcaoDeMadeiraPintadoDoPonto.comprada = bool(dados.get("balcao_de_madeira_pintado_do_ponto", false))
	TorresmoDoBar.comprada = bool(dados.get("torresmo_do_bar", false))
	PlacaDaCasaDaEsquina.comprada = bool(dados.get("placa_da_casa_da_esquina", false))
	ChinaDaAdega.comprada = bool(dados.get("china_da_adega", false))
	LagoaDoQuintal.comprada = bool(dados.get("lagoa_do_quintal", false))
	EspelhoRedondoDoPonto.comprada = bool(dados.get("espelho_redondo_do_ponto", false))
	CafeCoadoDoBar.comprada = bool(dados.get("cafe_coado_do_bar", false))
	VelaDaMesadaDaEsquina.comprada = bool(dados.get("vela_da_mesada_da_esquina", false))
	BroaDeMilhoDaAdega.comprada = bool(dados.get("broa_de_milho_da_adega", false))
	CascaDeLaranjaDoQuintal.comprada = bool(dados.get("casca_de_laranja_do_quintal", false))
	GavetaDoMovelDoPonto.comprada = bool(dados.get("gaveta_do_movel_do_ponto", false))
	CaldoDeCanaDoBar.comprada = bool(dados.get("caldo_de_cana_do_bar", false))
	PosteTortoDaEsquina.comprada = bool(dados.get("poste_torto_da_esquina", false))
	DoceDeAboboraDaAdega.comprada = bool(dados.get("doce_de_abobora_da_adega", false))
	BebedouroDeGalinhaDoQuintal.comprada = bool(dados.get("bebedouro_de_galinha_do_quintal", false))
	RelogioDeParedeDoPonto.comprada = bool(dados.get("relogio_de_parede_do_ponto", false))
	PastelDeFeiraDoBar.comprada = bool(dados.get("pastel_de_feira_do_bar", false))
	TapeteDaPortaDaEsquina.comprada = bool(dados.get("tapete_da_porta_da_esquina", false))
	QueijoMinasDaAdega.comprada = bool(dados.get("queijo_minas_da_adega", false))
	VaralDoQuintalDoLado.comprada = bool(dados.get("varal_do_quintal_do_lado", false))
	QuintalDaFrenteDoPonto.comprada = bool(dados.get("quintal_da_frente_do_ponto", false))
	FogaoDoBar.comprada = bool(dados.get("fogao_do_bar", false))
	PiabaDaEsquina.comprada = bool(dados.get("piaba_da_esquina", false))
	VidroDeLicorDaAdega.comprada = bool(dados.get("vidro_de_licor_da_adega", false))
	PocoNovoDoQuintal.comprada = bool(dados.get("poco_novo_do_quintal", false))
	RedeDeDescansoDoFundoDoPonto.comprada = bool(dados.get("rede_de_descanso_do_fundo_do_ponto", false))
	XerezDaCasaDoBar.comprada = bool(dados.get("xerez_da_casa_do_bar", false))
	GatoPintadoDaEsquina.comprada = bool(dados.get("gato_pintado_da_esquina", false))
	LaranjaBaiaDaAdega.comprada = bool(dados.get("laranja_baia_da_adega", false))
	SolDaManhaDoQuintal.comprada = bool(dados.get("sol_da_manha_do_quintal", false))
	PrateleiraDeEspeciariasDoPonto.comprada = bool(dados.get("prateleira_de_especiarias_do_ponto", false))
	TorradaDoBar.comprada = bool(dados.get("torrada_do_bar", false))
	CanteiroDePimentaDaEsquina.comprada = bool(dados.get("canteiro_de_pimenta_da_esquina", false))
	FigoDaAdega.comprada = bool(dados.get("figo_da_adega", false))
	SiriDoQuintal.comprada = bool(dados.get("siri_do_quintal", false))
	BicicletaDoEntregadorDoPonto.comprada = bool(dados.get("bicicleta_do_entregador_do_ponto", false))
	ChucaDeTrelicaDoBar.comprada = bool(dados.get("chuca_de_trelica_do_bar", false))
	PomboGordoDaEsquina.comprada = bool(dados.get("pombo_gordo_da_esquina", false))
	RolhaDeCorticaDaAdega.comprada = bool(dados.get("rolha_de_cortica_da_adega", false))
	VaralDeToalhaDoQuintal.comprada = bool(dados.get("varal_de_toalha_do_quintal", false))
	BalaDeMentaDoPonto.comprada = bool(dados.get("bala_de_menta_do_ponto", false))
	PaoNaChapaDoBar.comprada = bool(dados.get("pao_na_chapa_do_bar", false))
	SinoDaBicicletaDaEsquina.comprada = bool(dados.get("sino_da_bicicleta_da_esquina", false))
	TacaDeDegustacaoDaAdega.comprada = bool(dados.get("taca_de_degustacao_da_adega", false))
	MangueiraDoFundoDoQuintal.comprada = bool(dados.get("mangueira_do_fundo_do_quintal", false))
	LampiaoDaPortaDoPonto.comprada = bool(dados.get("lampiao_da_porta_do_ponto", false))
	SaquinhoDeAlgodaoDoBar.comprada = bool(dados.get("saquinho_de_algodao_do_bar", false))
	PipaPresaDaEsquina.comprada = bool(dados.get("pipa_presa_da_esquina", false))
	GavetaDeCharutosDaAdega.comprada = bool(dados.get("gaveta_de_charutos_da_adega", false))
	BanquinhoDeEscadaDoQuintal.comprada = bool(dados.get("banquinho_de_escada_do_quintal", false))
	VitaminaDeAbacateDoPonto.comprada = bool(dados.get("vitamina_de_abacate_do_ponto", false))
	CasquinhaDeSiriDoBar.comprada = bool(dados.get("casquinha_de_siri_do_bar", false))
	BalsaDePapelDaEsquina.comprada = bool(dados.get("balsa_de_papel_da_esquina", false))
	AlambiqueDeMesaDaAdega.comprada = bool(dados.get("alambique_de_mesa_da_adega", false))
	ChuveirinhoDoBanhoDoQuintal.comprada = bool(dados.get("chuveirinho_do_banho_do_quintal", false))
	CaixaDeFricasseDoPonto.comprada = bool(dados.get("caixa_de_fricasse_do_ponto", false))
	TacaDeSucoDoBar.comprada = bool(dados.get("taca_de_suco_do_bar", false))
	BicicletaDoSorveteiroDaEsquina.comprada = bool(dados.get("bicicleta_do_sorveteiro_da_esquina", false))
	FunilDeAzeiteDaAdega.comprada = bool(dados.get("funil_de_azeite_da_adega", false))
	TrelaDoCachorroDoQuintal.comprada = bool(dados.get("trela_do_cachorro_do_quintal", false))
	FichaDoCaixaDoPonto.comprada = bool(dados.get("ficha_do_caixa_do_ponto", false))
	ColherDePauDoBar.comprada = bool(dados.get("colher_de_pau_do_bar", false))
	CordaDaRodaDaEsquina.comprada = bool(dados.get("corda_da_roda_da_esquina", false))
	CaixaDeRolhasDaAdega.comprada = bool(dados.get("caixa_de_rolhas_da_adega", false))
	TomadaDaLavaRoupaDoQuintal.comprada = bool(dados.get("tomada_da_lava_roupa_do_quintal", false))
	VendedorDeGeloDoPonto.comprada = bool(dados.get("vendedor_de_gelo_do_ponto", false))
	EspelhoDaPortaDoBar.comprada = bool(dados.get("espelho_da_porta_do_bar", false))
	AmarelinhaDoMeioFioDaEsquina.comprada = bool(dados.get("amarelinha_do_meio_fio_da_esquina", false))
	BicaDeAguaDaAdega.comprada = bool(dados.get("bica_de_agua_da_adega", false))
	CaixaDeAreiaDoQuintal.comprada = bool(dados.get("caixa_de_areia_do_quintal", false))
	SacolaDeComprasDoPonto.comprada = bool(dados.get("sacola_de_compras_do_ponto", false))
	AbridorDoBolsoDoBar.comprada = bool(dados.get("abridor_do_bolso_do_bar", false))
	EstilingueDaMolecadaDaEsquina.comprada = bool(dados.get("estilingue_da_molecada_da_esquina", false))
	TacaDeCafeDaAdega.comprada = bool(dados.get("taca_de_cafe_da_adega", false))
	CamaDeVaralDoQuintal.comprada = bool(dados.get("cama_de_varal_do_quintal", false))
	JornalDaManhaDoPonto.comprada = bool(dados.get("jornal_da_manha_do_ponto", false))
	CinzeiroDeLataDoBar.comprada = bool(dados.get("cinzeiro_de_lata_do_bar", false))
	FlautaDaBandaDaEsquina.comprada = bool(dados.get("flauta_da_banda_da_esquina", false))
	PrateleiraDeErvasDaAdega.comprada = bool(dados.get("prateleira_de_ervas_da_adega", false))
	GalinhaDosOvosDoQuintal.comprada = bool(dados.get("galinha_dos_ovos_do_quintal", false))
	CalculadoraDoCaixaDoPonto.comprada = bool(dados.get("calculadora_do_caixa_do_ponto", false))
	ToalhaDePanoDoBar.comprada = bool(dados.get("toalha_de_pano_do_bar", false))
	PipaDeFestaDaEsquina.comprada = bool(dados.get("pipa_de_festa_da_esquina", false))
	BarrilDeTintaDaAdega.comprada = bool(dados.get("barril_de_tinta_da_adega", false))
	RaloDoTanqueDoQuintal.comprada = bool(dados.get("ralo_do_tanque_do_quintal", false))
	BandejaDeMoedasDoPonto.comprada = bool(dados.get("bandeja_de_moedas_do_ponto", false))
	PortaTrecoDoBar.comprada = bool(dados.get("porta_treco_do_bar", false))
	PiaoDeMadeiraDaEsquina.comprada = bool(dados.get("piao_de_madeira_da_esquina", false))
	CaixaDeLaranjaDaAdega.comprada = bool(dados.get("caixa_de_laranja_da_adega", false))
	VaralDePregadoresDoQuintal.comprada = bool(dados.get("varal_de_pregadores_do_quintal", false))
	ClipeDeBilheteDoPonto.comprada = bool(dados.get("clipe_de_bilhete_do_ponto", false))
	LampadaDoBalcaoDoBar.comprada = bool(dados.get("lampada_do_balcao_do_bar", false))
	BandejaDeAmendoimDaEsquina.comprada = bool(dados.get("bandeja_de_amendoim_da_esquina", false))
	CadernoDeVendasDaAdega.comprada = bool(dados.get("caderno_de_vendas_da_adega", false))
	CisternaDeBarroDoQuintal.comprada = bool(dados.get("cisterna_de_barro_do_quintal", false))
	BalcaoDeMarmoreDoPonto.comprada = bool(dados.get("balcao_de_marmore_do_ponto", false))
	PrensaDeAlfaceDoBar.comprada = bool(dados.get("prensa_de_alface_do_bar", false))
	CordaDePularDaEsquina.comprada = bool(dados.get("corda_de_pular_da_esquina", false))
	BalancaDePratosDaAdega.comprada = bool(dados.get("balanca_de_pratos_da_adega", false))
	BaciaDeCeramicaDoQuintal.comprada = bool(dados.get("bacia_de_ceramica_do_quintal", false))
	LuminariaDoCaixaDoPonto.comprada = bool(dados.get("luminaria_do_caixa_do_ponto", false))
	BiomboDoBar.comprada = bool(dados.get("biombo_do_bar", false))
	CarrinhoDeCocoDaEsquina.comprada = bool(dados.get("carrinho_de_coco_da_esquina", false))
	BarricaDoFundoDaAdega.comprada = bool(dados.get("barrica_do_fundo_da_adega", false))
	VarandaDoFundoDoQuintal.comprada = bool(dados.get("varanda_do_fundo_do_quintal", false))
	TorneiraDaBancadaDoPonto.comprada = bool(dados.get("torneira_da_bancada_do_ponto", false))
	JogoDeCoposDoBar.comprada = bool(dados.get("jogo_de_copos_do_bar", false))
	CataVentoDaEsquina.comprada = bool(dados.get("cata_vento_da_esquina", false))
	PrateleiraDeTemperoDaAdega.comprada = bool(dados.get("prateleira_de_tempero_da_adega", false))
	EscadinhaDeMadeiraDoQuintal.comprada = bool(dados.get("escadinha_de_madeira_do_quintal", false))
	CadeiraDePalhaDoPonto.comprada = bool(dados.get("cadeira_de_palha_do_ponto", false))
	PilaoDoBar.comprada = bool(dados.get("pilao_do_bar", false))
	TabuletaDaEsquina.comprada = bool(dados.get("tabuleta_da_esquina", false))
	BarrilDeAzeiteDaAdega.comprada = bool(dados.get("barril_de_azeite_da_adega", false))
	JarraDeAguaDoQuintal.comprada = bool(dados.get("jarra_de_agua_do_quintal", false))
	LixeiraDoCorredorDoPonto.comprada = bool(dados.get("lixeira_do_corredor_do_ponto", false))
	TampeDeBaralhoDoBar.comprada = bool(dados.get("tampe_de_baralho_do_bar", false))
	BonecaDePanoDaEsquina.comprada = bool(dados.get("boneca_de_pano_da_esquina", false))
	CabacaDaAdega.comprada = bool(dados.get("cabaca_da_adega", false))
	FoiceDoPeDoQuintal.comprada = bool(dados.get("foice_do_pe_do_quintal", false))
	PortaChavesDoPonto.comprada = bool(dados.get("porta_chaves_do_ponto", false))
	GeladeiraDeCervejaDoBar.comprada = bool(dados.get("geladeira_de_cerveja_do_bar", false))
	BoleadorDaEsquina.comprada = bool(dados.get("boleador_da_esquina", false))
	FardoDePalhaDaAdega.comprada = bool(dados.get("fardo_de_palha_da_adega", false))
	CurralDasGalinhasDoQuintal.comprada = bool(dados.get("curral_das_galinhas_do_quintal", false))
	CampainhaDaPortaDoPonto.comprada = bool(dados.get("campainha_da_porta_do_ponto", false))
	ToalhaDeRetalhoDoBar.comprada = bool(dados.get("toalha_de_retalho_do_bar", false))
	CascalhoDaEsquina.comprada = bool(dados.get("cascalho_da_esquina", false))
	EngradadoDeCervejaVaziaDaAdega.comprada = bool(dados.get("engradado_de_cerveja_vazia_da_adega", false))
	XiqueXiqueDoVasoDoQuintal.comprada = bool(dados.get("xique_xique_do_vaso_do_quintal", false))
	CalendarioDaParedeDoPonto.comprada = bool(dados.get("calendario_da_parede_do_ponto", false))
	BandejaDeDomingoDoBar.comprada = bool(dados.get("bandeja_de_domingo_do_bar", false))
	EstilingueDaEsquina.comprada = bool(dados.get("estilingue_da_esquina", false))
	BaldeDeGeloDaAdega.comprada = bool(dados.get("balde_de_gelo_da_adega", false))
	GamelaDeFarinhaDoQuintal.comprada = bool(dados.get("gamela_de_farinha_do_quintal", false))
	CabideDoFundoDoPonto.comprada = bool(dados.get("cabide_do_fundo_do_ponto", false))
	CoadorDePanoDoBar.comprada = bool(dados.get("coador_de_pano_do_bar", false))
	CurvaDaLadeiraDaEsquina.comprada = bool(dados.get("curva_da_ladeira_da_esquina", false))
	CaixaDeFosforoDaAdega.comprada = bool(dados.get("caixa_de_fosforo_da_adega", false))
	CipoDoVaralDoQuintal.comprada = bool(dados.get("cipo_do_varal_do_quintal", false))
	ArmarioDeFundoDoPonto.comprada = bool(dados.get("armario_de_fundo_do_ponto", false))
	CinzeiroDeChaoDoBar.comprada = bool(dados.get("cinzeiro_de_chao_do_bar", false))
	PoeiraDaEsquina.comprada = bool(dados.get("poeira_da_esquina", false))
	RolhaDeVidroDaAdega.comprada = bool(dados.get("rolha_de_vidro_da_adega", false))
	CercaDeEstacaDoQuintal.comprada = bool(dados.get("cerca_de_estaca_do_quintal", false))
	PrateleiraDeEspeciasDoPonto.comprada = bool(dados.get("prateleira_de_especias_do_ponto", false))
	CardapioAMaoDoBar.comprada = bool(dados.get("cardapio_a_mao_do_bar", false))
	MuroPintadoDaEsquina.comprada = bool(dados.get("muro_pintado_da_esquina", false))
	PipaDeVinhoDaAdega.comprada = bool(dados.get("pipa_de_vinho_da_adega", false))
	GangorraDeTabelaDoQuintal.comprada = bool(dados.get("gangorra_de_tabela_do_quintal", false))
	SinetaDoBalcaoDoPonto.comprada = bool(dados.get("sineta_do_balcao_do_ponto", false))
	PetiscoDePalitoDoBar.comprada = bool(dados.get("petisco_de_palito_do_bar", false))
	BancoDePedraDaEsquina.comprada = bool(dados.get("banco_de_pedra_da_esquina", false))
	AlambiqueDeVoDaAdega.comprada = bool(dados.get("alambique_de_vo_da_adega", false))
	ChiqueiroDeMadeiraDoQuintal.comprada = bool(dados.get("chiqueiro_de_madeira_do_quintal", false))
	QuadroDeAniversarioDoPonto.comprada = bool(dados.get("quadro_de_aniversario_do_ponto", false))
	BilharDeTampoDoBar.comprada = bool(dados.get("bilhar_de_tampo_do_bar", false))
	BolaDeFutebolDaEsquina.comprada = bool(dados.get("bola_de_futebol_da_esquina", false))
	GarrafaTermicaDaAdega.comprada = bool(dados.get("garrafa_termica_da_adega", false))
	LixeiraGiratoriaDaEsquina.comprada = bool(dados.get("lixeira_giratoria_da_esquina", false))
	CumbucaDaBancadaDoPonto.comprada = bool(dados.get("cumbuca_da_bancada_do_ponto", false))
	LancheDeTrabalhoDoBar.comprada = bool(dados.get("lanche_de_trabalho_do_bar", false))
	CochoDosGalinheirosDoQuintal.comprada = bool(dados.get("cocho_dos_galinheiros_do_quintal", false))
	VinhoDePanelaDaAdega.comprada = bool(dados.get("vinho_de_panela_da_adega", false))
	CaixaDaguaDoQuintal.comprada = bool(dados.get("caixa_dagua_do_quintal", false))
	GanchoDeDuasDoPonto.comprada = bool(dados.get("gancho_de_duas_do_ponto", false))
	TabuaDeFrios2DoBar.comprada = bool(dados.get("tabua_de_frios2_do_bar", false))
	LampiaoDePosteDaEsquina.comprada = bool(dados.get("lampiao_de_poste_da_esquina", false))
	BalsaDePedraDaAdega.comprada = bool(dados.get("balsa_de_pedra_da_adega", false))
	NinhoDaAndorinhaDoQuintal.comprada = bool(dados.get("ninho_da_andorinha_do_quintal", false))
	LampiaoDaVarandaDoPonto.comprada = bool(dados.get("lampiao_da_varanda_do_ponto", false))
	CoifaDaFogaoDoBar.comprada = bool(dados.get("coifa_da_fogao_do_bar", false))
	TorcidaDeBandeiraDaEsquina.comprada = bool(dados.get("torcida_de_bandeira_da_esquina", false))
	PipaDeCachacaDaAdega.comprada = bool(dados.get("pipa_de_cachaca_da_adega", false))
	PoleiroDosPintassilgosDoQuintal.comprada = bool(dados.get("poleiro_dos_pintassilgos_do_quintal", false))
	TotemDoCabideDoPonto.comprada = bool(dados.get("totem_do_cabide_do_ponto", false))
	CaldeiraoDoDiaDoBar.comprada = bool(dados.get("caldeirao_do_dia_do_bar", false))
	PosteDeOndaDaEsquina.comprada = bool(dados.get("poste_de_onda_da_esquina", false))
	PipaDoDestiladoDaAdega.comprada = bool(dados.get("pipa_do_destilado_da_adega", false))
	MamadeiraDosPintinhosDoQuintal.comprada = bool(dados.get("mamadeira_dos_pintinhos_do_quintal", false))
	ChaleiraDaVarandaDoPonto.comprada = bool(dados.get("chaleira_da_varanda_do_ponto", false))
	JanelaDeVitrineDoBar.comprada = bool(dados.get("janela_de_vitrine_do_bar", false))
	PedraDoMeioDaEsquina.comprada = bool(dados.get("pedra_do_meio_da_esquina", false))
	CascoDoBarrilDaAdega.comprada = bool(dados.get("casco_do_barril_da_adega", false))
	ViveiroDeSabiaDoQuintal.comprada = bool(dados.get("viveiro_de_sabia_do_quintal", false))
	EstatuaDoTrovadorDoPonto.comprada = bool(dados.get("estatua_do_trovador_do_ponto", false))
	CaixaDeIsoporDoBar.comprada = bool(dados.get("caixa_de_isopor_do_bar", false))
	CavaDoBolaDaEsquina.comprada = bool(dados.get("cava_do_bola_da_esquina", false))
	ToneuDeMadeiraDaAdega.comprada = bool(dados.get("toneu_de_madeira_da_adega", false))
	AbrigoDosFilhotesDoQuintal.comprada = bool(dados.get("abrigo_dos_filhotes_do_quintal", false))
	GrampeadorDoCadernoDoPonto.comprada = bool(dados.get("grampeador_do_caderno_do_ponto", false))
	CampainhaDeCordaDoBar.comprada = bool(dados.get("campainha_de_corda_do_bar", false))
	ArvoreDaSombraDaEsquina.comprada = bool(dados.get("arvore_da_sombra_da_esquina", false))
	PrateleiraDeSafraDaAdega.comprada = bool(dados.get("prateleira_de_safra_da_adega", false))
	CercadoDasGalinhasDoQuintal.comprada = bool(dados.get("cercado_das_galinhas_do_quintal", false))
	PipaAmarradaNoQuintal.comprada = bool(dados.get("pipa_amarrada_no_quintal", false))
	CartazDeFestaDoPonto.comprada = bool(dados.get("cartaz_de_festa_do_ponto", false))
	DadoDeOssoDoBar.comprada = bool(dados.get("dado_de_osso_do_bar", false))
	CachepoDeFlorDaEsquina.comprada = bool(dados.get("cachepo_de_flor_da_esquina", false))
	VelaDoPoraoDaAdega.comprada = bool(dados.get("vela_do_porao_da_adega", false))
	TanqueDePedraDoQuintal.comprada = bool(dados.get("tanque_de_pedra_do_quintal", false))
	LataDeLeiteDoPonto.comprada = bool(dados.get("lata_de_leite_do_ponto", false))
	PratoDePetiscoDoBar.comprada = bool(dados.get("prato_de_petisco_do_bar", false))
	CaixaDeFosforoDaEsquina.comprada = bool(dados.get("caixa_de_fosforo_da_esquina", false))
	RoloDeCordaDaAdega.comprada = bool(dados.get("rolo_de_corda_da_adega", false))
	GangorraDeTabuaDoQuintal.comprada = bool(dados.get("gangorra_de_tabua_do_quintal", false))
	ColcheteDeDossieDoPonto.comprada = bool(dados.get("colchete_de_dossie_do_ponto", false))
	CoadorDeCafeDoBar.comprada = bool(dados.get("coador_de_cafe_do_bar", false))
	OmbreiraDePortaDaEsquina.comprada = bool(dados.get("ombreira_de_porta_da_esquina", false))
	FunilDeVinhoDaAdega.comprada = bool(dados.get("funil_de_vinho_da_adega", false))
	CanteiroDeErvasDoQuintal.comprada = bool(dados.get("canteiro_de_ervas_do_quintal", false))
	BilheteDeEncomendaDoPonto.comprada = bool(dados.get("bilhete_de_encomenda_do_ponto", false))
	AbridorDeTampaDoBar.comprada = bool(dados.get("abridor_de_tampa_do_bar", false))
	ChapaDeBocaDeLoboDaEsquina.comprada = bool(dados.get("chapa_de_boca_de_lobo_da_esquina", false))
	BauDeFreteDaAdega.comprada = bool(dados.get("bau_de_frete_da_adega", false))
	CisternaDaChuvaDoQuintal.comprada = bool(dados.get("cisterna_da_chuva_do_quintal", false))
	EnvelopeDeRecadoDoPonto.comprada = bool(dados.get("envelope_de_recado_do_ponto", false))
	PeneiraDeFarinhaDoBar.comprada = bool(dados.get("peneira_de_farinha_do_bar", false))
	GradeDeJanelaDaEsquina.comprada = bool(dados.get("grade_de_janela_da_esquina", false))
	CaixaDePassasDaAdega.comprada = bool(dados.get("caixa_de_passas_da_adega", false))
	VasoDeBarroDoQuintal.comprada = bool(dados.get("vaso_de_barro_do_quintal", false))
	EtiquetaDePrecoDoPonto.comprada = bool(dados.get("etiqueta_de_preco_do_ponto", false))
	GuardanapoDePapelDoBar.comprada = bool(dados.get("guardanapo_de_papel_do_bar", false))
	PisoDeMosaicoDaEsquina.comprada = bool(dados.get("piso_de_mosaico_da_esquina", false))
	CaixaDeUvaDaAdega.comprada = bool(dados.get("caixa_de_uva_da_adega", false))
	RegadorDeChuvaDoQuintal.comprada = bool(dados.get("regador_de_chuva_do_quintal", false))
	FitaDeEmbrulhoDoPonto.comprada = bool(dados.get("fita_de_embrulho_do_ponto", false))
	CanudoDeRefriDoBar.comprada = bool(dados.get("canudo_de_refri_do_bar", false))
	CortaVentoDaEsquina.comprada = bool(dados.get("corta_vento_da_esquina", false))
	TachoDeGoiabadaDaAdega.comprada = bool(dados.get("tacho_de_goiabada_da_adega", false))
	BanquinhoDePipaDoQuintal.comprada = bool(dados.get("banquinho_de_pipa_do_quintal", false))
	SacolaDePanoDoPonto.comprada = bool(dados.get("sacola_de_pano_do_ponto", false))
	SaleiroDeMesaDoBar.comprada = bool(dados.get("saleiro_de_mesa_do_bar", false))
	LampiaoDeNaquimDaEsquina.comprada = bool(dados.get("lampiao_de_naquim_da_esquina", false))
	EngradadoDeVidroDaAdega.comprada = bool(dados.get("engradado_de_vidro_da_adega", false))
	PedraDeSalDoQuintal.comprada = bool(dados.get("pedra_de_sal_do_quintal", false))
	TesouraDeFitaDoPonto.comprada = bool(dados.get("tesoura_de_fita_do_ponto", false))
	GamelaDeGeloDoBar.comprada = bool(dados.get("gamela_de_gelo_do_bar", false))
	TabuletaDeSaldoDaEsquina.comprada = bool(dados.get("tabuleta_de_saldo_da_esquina", false))
	CilindroDeGasDaAdega.comprada = bool(dados.get("cilindro_de_gas_da_adega", false))
	BaldeDeLimaoDoQuintal.comprada = bool(dados.get("balde_de_limao_do_quintal", false))
	PacotinhoDeBalaDoPonto.comprada = bool(dados.get("pacotinho_de_bala_do_ponto", false))
	PalheiroDeCoquetelDoBar.comprada = bool(dados.get("palheiro_de_coquetel_do_bar", false))
	MarquiseDaEsquina.comprada = bool(dados.get("marquise_da_esquina", false))
	CaixaDeAlhoDaAdega.comprada = bool(dados.get("caixa_de_alho_da_adega", false))
	RodaDeCarrocaDoQuintal.comprada = bool(dados.get("roda_de_carroca_do_quintal", false))
	PapelDeSedaDoPonto.comprada = bool(dados.get("papel_de_seda_do_ponto", false))
	EscorredorDeGeloDoBar.comprada = bool(dados.get("escorredor_de_gelo_do_bar", false))
	MeioFioDaEsquina.comprada = bool(dados.get("meio_fio_da_esquina", false))
	CochoDeAzeitonaDaAdega.comprada = bool(dados.get("cocho_de_azeitona_da_adega", false))
	MangueiraDeRegarDoQuintal.comprada = bool(dados.get("mangueira_de_regar_do_quintal", false))
	FitaMetricaDoPonto.comprada = bool(dados.get("fita_metrica_do_ponto", false))
	SifaoDeSodaDoBar.comprada = bool(dados.get("sifao_de_soda_do_bar", false))
	PlacaDePareDaEsquina.comprada = bool(dados.get("placa_de_pare_da_esquina", false))
	CaixaDeCebolaDaAdega.comprada = bool(dados.get("caixa_de_cebola_da_adega", false))
	ComedouroDePassarinhoDoQuintal.comprada = bool(dados.get("comedouro_de_passarinho_do_quintal", false))
	RolinhoDePapelDoPonto.comprada = bool(dados.get("rolinho_de_papel_do_ponto", false))
	PassaCopoDoBar.comprada = bool(dados.get("passa_copo_do_bar", false))
	PosteDeAvenidaDaEsquina.comprada = bool(dados.get("poste_de_avenida_da_esquina", false))
	TonelDeVinhoDaAdega.comprada = bool(dados.get("tonel_de_vinho_da_adega", false))
	VasoDeErvaDoQuintal.comprada = bool(dados.get("vaso_de_erva_do_quintal", false))
	TocaDiscoDoPonto.comprada = bool(dados.get("toca_disco_do_ponto", false))
	GarrafaoDeAguaDoBar.comprada = bool(dados.get("garrafao_de_agua_do_bar", false))
	PlacaDeEstacionarDaEsquina.comprada = bool(dados.get("placa_de_estacionar_da_esquina", false))
	PipaDeQueijoDaAdega.comprada = bool(dados.get("pipa_de_queijo_da_adega", false))
	CanteiroDeHortaDoQuintal.comprada = bool(dados.get("canteiro_de_horta_do_quintal", false))
	PalitoDeDenteDoPonto.comprada = bool(dados.get("palito_de_dente_do_ponto", false))
	PipeDeCachacaDoBar.comprada = bool(dados.get("pipe_de_cachaca_do_bar", false))
	BancaDeFlorDaEsquina.comprada = bool(dados.get("banca_de_flor_da_esquina", false))
	BarrilDeCervejaDaAdega.comprada = bool(dados.get("barril_de_cerveja_da_adega", false))
	EspetoDeCarneDoQuintal.comprada = bool(dados.get("espeto_de_carne_do_quintal", false))
	PenteDeCabeloDoPonto.comprada = bool(dados.get("pente_de_cabelo_do_ponto", false))
	LataDeOleoDoBar.comprada = bool(dados.get("lata_de_oleo_do_bar", false))
	CanteiroCentralDaEsquina.comprada = bool(dados.get("canteiro_central_da_esquina", false))
	TinaDeQueijoDaAdega.comprada = bool(dados.get("tina_de_queijo_da_adega", false))
	EstufaDeMudasDoQuintal.comprada = bool(dados.get("estufa_de_mudas_do_quintal", false))
	LupaDoPonto.comprada = bool(dados.get("lupa_do_ponto", false))
	CinzeiroDeBarroDoBar.comprada = bool(dados.get("cinzeiro_de_barro_do_bar", false))
	OmbreiraDaGaleriaDaEsquina.comprada = bool(dados.get("ombreira_da_galeria_da_esquina", false))
	CordaDePresuntoDaAdega.comprada = bool(dados.get("corda_de_presunto_da_adega", false))
	BancoDeBalancoDoQuintal.comprada = bool(dados.get("banco_de_balanco_do_quintal", false))
	ApitoDoPonto.comprada = bool(dados.get("apito_do_ponto", false))
	BombaDeChoppDoBar.comprada = bool(dados.get("bomba_de_chopp_do_bar", false))
	BueiroDeRaloDaEsquina.comprada = bool(dados.get("bueiro_de_ralo_da_esquina", false))
	PrateleiraDeMolhoDaAdega.comprada = bool(dados.get("prateleira_de_molho_da_adega", false))
	RodapeDeEntradaDoQuintal.comprada = bool(dados.get("rodape_de_entrada_do_quintal", false))
	MochilaDoPonto.comprada = bool(dados.get("mochila_do_ponto", false))
	SuporteDeToalhaDoBar.comprada = bool(dados.get("suporte_de_toalha_do_bar", false))
	MeioPosteDaEsquina.comprada = bool(dados.get("meio_poste_da_esquina", false))
	DornaDeCachacaDaAdega.comprada = bool(dados.get("dorna_de_cachaca_da_adega", false))
	PortaoDoQuintal.comprada = bool(dados.get("portao_do_quintal", false))
	SacolaDeCompraDoPonto.comprada = bool(dados.get("sacola_de_compra_do_ponto", false))
	TampaDePanelaDoBar.comprada = bool(dados.get("tampa_de_panela_do_bar", false))
	PlacaDeZonaEscolarDaEsquina.comprada = bool(dados.get("placa_de_zona_escolar_da_esquina", false))
	PrateleiraDeGarrafaDaAdega.comprada = bool(dados.get("prateleira_de_garrafa_da_adega", false))
	ForroDeTelhaDoQuintal.comprada = bool(dados.get("forro_de_telha_do_quintal", false))
	CofreDeMadeiraDoPonto.comprada = bool(dados.get("cofre_de_madeira_do_ponto", false))
	BandejaDeLanchesDoBar.comprada = bool(dados.get("bandeja_de_lanches_do_bar", false))
	JardineiraDaEsquina.comprada = bool(dados.get("jardineira_da_esquina", false))
	LampiaoDaAdega.comprada = bool(dados.get("lampiao_da_adega", false))
	BrinquedoDeCordaDoQuintal.comprada = bool(dados.get("brinquedo_de_corda_do_quintal", false))
	PortaDosFundosDoPonto.comprada = bool(dados.get("porta_dos_fundos_do_ponto", false))
	LousaDeCardapioDoBar.comprada = bool(dados.get("lousa_de_cardapio_do_bar", false))
	CordinhaDaEsquina.comprada = bool(dados.get("cordinha_da_esquina", false))
	TampaDoTonelDaAdega.comprada = bool(dados.get("tampa_do_tonel_da_adega", false))
	JanelaDaSalaDoQuintal.comprada = bool(dados.get("janela_da_sala_do_quintal", false))
	SinetaDoPonto.comprada = bool(dados.get("sineta_do_ponto", false))
	TabuaDeCortarDoBar.comprada = bool(dados.get("tabua_de_cortar_do_bar", false))
	EspelhoDeTrafeDaEsquina.comprada = bool(dados.get("espelho_de_trafe_da_esquina", false))
	BalaioDeFeiraDaAdega.comprada = bool(dados.get("balaio_de_feira_da_adega", false))
	BanquetaDoQuintal.comprada = bool(dados.get("banqueta_do_quintal", false))
	RegistroDeClientesDoPonto.comprada = bool(dados.get("registro_de_clientes_do_ponto", false))
	PrateleiraDeCachacaDoBar.comprada = bool(dados.get("prateleira_de_cachaca_do_bar", false))
	ParadaDeTaxiDaEsquina.comprada = bool(dados.get("parada_de_taxi_da_esquina", false))
	CadeiraDePalhaDaAdega.comprada = bool(dados.get("cadeira_de_palha_da_adega", false))
	PipaDoQuintal.comprada = bool(dados.get("pipa_do_quintal", false))
	PranchetaDoPonto.comprada = bool(dados.get("prancheta_do_ponto", false))
	PortaDoFornoDoBar.comprada = bool(dados.get("porta_do_forno_do_bar", false))
	CaixaDaVendedoraDaEsquina.comprada = bool(dados.get("caixa_da_vendedora_da_esquina", false))
	PrateleiraDeCoposDaAdega.comprada = bool(dados.get("prateleira_de_copos_da_adega", false))
	GardemDoQuintal.comprada = bool(dados.get("gardem_do_quintal", false))
	ToalhaDaPortaDoPonto.comprada = bool(dados.get("toalha_da_porta_do_ponto", false))
	CinzeiroDoBar.comprada = bool(dados.get("cinzeiro_do_bar", false))
	BarracaDeLancheDaEsquina.comprada = bool(dados.get("barraca_de_lanche_da_esquina", false))
	MesaDeFeiraDaAdega.comprada = bool(dados.get("mesa_de_feira_da_adega", false))
	CestoDeRoupaDoQuintal.comprada = bool(dados.get("cesto_de_roupa_do_quintal", false))
	CadeadoDaGavetaDoPonto.comprada = bool(dados.get("cadeado_da_gaveta_do_ponto", false))
	TapeteDoBar.comprada = bool(dados.get("tapete_do_bar", false))
	LixeiraSeletivaDaEsquina.comprada = bool(dados.get("lixeira_seletiva_da_esquina", false))
	CaixaDeMadeiraDaAdega.comprada = bool(dados.get("caixa_de_madeira_da_adega", false))
	TelaDaJanelaDoQuintal.comprada = bool(dados.get("tela_da_janela_do_quintal", false))
	CadernoDeContaDoPonto.comprada = bool(dados.get("caderno_de_conta_do_ponto", false))
	PisaoDoBar.comprada = bool(dados.get("pisao_do_bar", false))
	EspiralDeSabaoDaEsquina.comprada = bool(dados.get("espiral_de_sabao_da_esquina", false))
	SacolaDeFeiraDaAdega.comprada = bool(dados.get("sacola_de_feira_da_adega", false))
	ChuvaDeVeraoDoQuintal.comprada = bool(dados.get("chuva_de_verao_do_quintal", false))
	CopoDeRequeijaoDoPonto.comprada = bool(dados.get("copo_de_requeijao_do_ponto", false))
	LegumeDaCestaDoBar.comprada = bool(dados.get("legume_da_cesta_do_bar", false))
	OmbreloneDaEsquina.comprada = bool(dados.get("ombrelone_da_esquina", false))
	CorticaDaGarrafaDaAdega.comprada = bool(dados.get("cortica_da_garrafa_da_adega", false))
	BamboleDoQuintal.comprada = bool(dados.get("bambole_do_quintal", false))
	GeladeiraDeCervejaDoPonto.comprada = bool(dados.get("geladeira_de_cerveja_do_ponto", false))
	MuretaDoBar.comprada = bool(dados.get("mureta_do_bar", false))
	BaldeDasTrocasDaEsquina.comprada = bool(dados.get("balde_das_trocas_da_esquina", false))
	ColchaoDaAdega.comprada = bool(dados.get("colchao_da_adega", false))
	RedinhaDePescarDoQuintal.comprada = bool(dados.get("redinha_de_pescar_do_quintal", false))
	CanudoDeRefriDoPonto.comprada = bool(dados.get("canudo_de_refri_do_ponto", false))
	PiaDoBar.comprada = bool(dados.get("pia_do_bar", false))
	PedraDaCalcadaDaEsquina.comprada = bool(dados.get("pedra_da_calcada_da_esquina", false))
	CaixoteDaAdega.comprada = bool(dados.get("caixote_da_adega", false))
	TravesseiroDaRedeDoQuintal.comprada = bool(dados.get("travesseiro_da_rede_do_quintal", false))
	OfertaDoDiaDoPonto.comprada = bool(dados.get("oferta_do_dia_do_ponto", false))
	CanecaDaCasaDoBar.comprada = bool(dados.get("caneca_da_casa_do_bar", false))
	PosteDaCalcadaDaEsquina.comprada = bool(dados.get("poste_da_calcada_da_esquina", false))
	MesaDeBarrisDaAdega.comprada = bool(dados.get("mesa_de_barris_da_adega", false))
	GloboDoQuintal.comprada = bool(dados.get("globo_do_quintal", false))
	RadioDePilhaDoPonto.comprada = bool(dados.get("radio_de_pilha_do_ponto", false))
	CortadorDeGeloDoBar.comprada = bool(dados.get("cortador_de_gelo_do_bar", false))
	BancoDeRuaDaEsquina.comprada = bool(dados.get("banco_de_rua_da_esquina", false))
	CanecoDaAdega.comprada = bool(dados.get("caneco_da_adega", false))
	EsteiraDoQuintal.comprada = bool(dados.get("esteira_do_quintal", false))
	PesoDePortaDoPonto.comprada = bool(dados.get("peso_de_porta_do_ponto", false))
	JogoDeBolaoDoBar.comprada = bool(dados.get("jogo_de_bolao_do_bar", false))
	FlorDaEsquina.comprada = bool(dados.get("flor_da_esquina", false))
	EspelhoDePoraoDaAdega.comprada = bool(dados.get("espelho_de_porao_da_adega", false))
	VasoDeFlorDoQuintal.comprada = bool(dados.get("vaso_de_flor_do_quintal", false))
	SinoDaPortaDoPonto.comprada = bool(dados.get("sino_da_porta_do_ponto", false))
	GarrafaoDoBar.comprada = bool(dados.get("garrafao_do_bar", false))
	ItinerarioDeOnibusDaEsquina.comprada = bool(dados.get("itinerario_de_onibus_da_esquina", false))
	GavetaDaAdega.comprada = bool(dados.get("gaveta_da_adega", false))
	CasinhaDoCachorroDoQuintal.comprada = bool(dados.get("casinha_do_cachorro_do_quintal", false))
	MastroDaBandeiraDoPonto.comprada = bool(dados.get("mastro_da_bandeira_do_ponto", false))
	CochoDeGeloDoBar.comprada = bool(dados.get("cocho_de_gelo_do_bar", false))
	FaixaDeOfertaDaEsquina.comprada = bool(dados.get("faixa_de_oferta_da_esquina", false))
	BarrilDeCabecaDaAdega.comprada = bool(dados.get("barril_de_cabeca_da_adega", false))
	BancoDeJardimDoQuintal.comprada = bool(dados.get("banco_de_jardim_do_quintal", false))
	CadeiraDaEsperaDoPonto.comprada = bool(dados.get("cadeira_da_espera_do_ponto", false))
	AguadeiraDoBar.comprada = bool(dados.get("aguadeira_do_bar", false))
	CabineTelefonicaDaEsquina.comprada = bool(dados.get("cabine_telefonica_da_esquina", false))
	PoteDeManteigaDaAdega.comprada = bool(dados.get("pote_de_manteiga_da_adega", false))
	RedeDeDormirDoQuintal.comprada = bool(dados.get("rede_de_dormir_do_quintal", false))
	AvisoDeFeriadoDoPonto.comprada = bool(dados.get("aviso_de_feriado_do_ponto", false))
	PapeleiraDoBar.comprada = bool(dados.get("papeleira_do_bar", false))
	BanquinhoDaEsquina.comprada = bool(dados.get("banquinho_da_esquina", false))
	CandieiroDaAdega.comprada = bool(dados.get("candieiro_da_adega", false))
	FruteiraDoQuintal.comprada = bool(dados.get("fruteira_do_quintal", false))
	VitrineDeDoceDoPonto.comprada = bool(dados.get("vitrine_de_doce_do_ponto", false))
	CristaleiraDoBar.comprada = bool(dados.get("cristaleira_do_bar", false))
	RelogioDaEsquina.comprada = bool(dados.get("relogio_da_esquina", false))
	CanudoDeAcucarDaAdega.comprada = bool(dados.get("canudo_de_acucar_da_adega", false))
	RodaDeCarroDoQuintal.comprada = bool(dados.get("roda_de_carro_do_quintal", false))
	EspelhoDaPortaDoPonto.comprada = bool(dados.get("espelho_da_porta_do_ponto", false))
	QuadroDoBar.comprada = bool(dados.get("quadro_do_bar", false))
	BilheteDaEsquina.comprada = bool(dados.get("bilhete_da_esquina", false))
	XaleDaAdega.comprada = bool(dados.get("xale_da_adega", false))
	PenduraDePanelaDoQuintal.comprada = bool(dados.get("pendura_de_panela_do_quintal", false))
	SuporteDeGuardaChuvaDoPonto.comprada = bool(dados.get("suporte_de_guarda_chuva_do_ponto", false))
	MoedorDeGeloDoBar.comprada = bool(dados.get("moedor_de_gelo_do_bar", false))
	QuadroDeAvisosDaEsquina.comprada = bool(dados.get("quadro_de_avisos_da_esquina", false))
	TapeteDeBorrachaDaAdega.comprada = bool(dados.get("tapete_de_borracha_da_adega", false))
	TelhaQuebradaDoQuintal.comprada = bool(dados.get("telha_quebrada_do_quintal", false))
	CaixaDeLatasDoPonto.comprada = bool(dados.get("caixa_de_latas_do_ponto", false))
	MorsaDeBancadaDoBar.comprada = bool(dados.get("morsa_de_bancada_do_bar", false))
	ConeDeTransitoDaEsquina.comprada = bool(dados.get("cone_de_transito_da_esquina", false))
	PeneiraDaAdega.comprada = bool(dados.get("peneira_da_adega", false))
	PrateleiraDeTemperosDoQuintal.comprada = bool(dados.get("prateleira_de_temperos_do_quintal", false))
	PlaquinhaDeHorarioDoPonto.comprada = bool(dados.get("plaquinha_de_horario_do_ponto", false))
	DosadorDoBar.comprada = bool(dados.get("dosador_do_bar", false))
	BancoDeFeiraDaEsquina.comprada = bool(dados.get("banco_de_feira_da_esquina", false))
	IsqueiroDaAdega.comprada = bool(dados.get("isqueiro_da_adega", false))
	CaminhoDeTijoloDoQuintal.comprada = bool(dados.get("caminho_de_tijolo_do_quintal", false))
	CaixaDeDocesDoPonto.comprada = bool(dados.get("caixa_de_doces_do_ponto", false))
	CamisaDoTimeDoBar.comprada = bool(dados.get("camisa_do_time_do_bar", false))
	PlacaDeObrasDaEsquina.comprada = bool(dados.get("placa_de_obras_da_esquina", false))
	BicoDeGasDaAdega.comprada = bool(dados.get("bico_de_gas_da_adega", false))
	PorteiraDoQuintal.comprada = bool(dados.get("porteira_do_quintal", false))
	EmpenadeiraDoPonto.comprada = bool(dados.get("empenadeira_do_ponto", false))
	MilhoCozidoDoBar.comprada = bool(dados.get("milho_cozido_do_bar", false))
	CarambolaDaEsquina.comprada = bool(dados.get("carambola_da_esquina", false))
	LampiaoDeQueroseneDaAdega.comprada = bool(dados.get("lampiao_de_querosene_da_adega", false))
	PortaoDeFerroDoQuintal.comprada = bool(dados.get("portao_de_ferro_do_quintal", false))
	EspelhoDeBarbeariaDoPonto.comprada = bool(dados.get("espelho_de_barbearia_do_ponto", false))
	CepoDeCarneDoBar.comprada = bool(dados.get("cepo_de_carne_do_bar", false))
	LetreiroDeNeonDaEsquina.comprada = bool(dados.get("letreiro_de_neon_da_esquina", false))
	RabinhoDePorcoDaAdega.comprada = bool(dados.get("rabinho_de_porco_da_adega", false))
	EscadaDeMaoDoQuintal.comprada = bool(dados.get("escada_de_mao_do_quintal", false))
	PrensaDeFrutaDoPonto.comprada = bool(dados.get("prensa_de_fruta_do_ponto", false))
	GarrafaDeFumoDoBar.comprada = bool(dados.get("garrafa_de_fumo_do_bar", false))
	LixeiraDeChaoDaEsquina.comprada = bool(dados.get("lixeira_de_chao_da_esquina", false))
	PrensaDeFarinhaDaAdega.comprada = bool(dados.get("prensa_de_farinha_da_adega", false))
	PousoDePassaroDoQuintal.comprada = bool(dados.get("pouso_de_passaro_do_quintal", false))
	BanquetaAltaDoPonto.comprada = bool(dados.get("banqueta_alta_do_ponto", false))
	TachoDeDoceDoBar.comprada = bool(dados.get("tacho_de_doce_do_bar", false))
	ParreiralDaEsquina.comprada = bool(dados.get("parreiral_da_esquina", false))
	CarvaoDaAdega.comprada = bool(dados.get("carvao_da_adega", false))
	CercaDeAramadoDoQuintal.comprada = bool(dados.get("cerca_de_aramado_do_quintal", false))
	LanternaDeMesaDoPonto.comprada = bool(dados.get("lanterna_de_mesa_do_ponto", false))
	PortaCanetaDoBar.comprada = bool(dados.get("porta_caneta_do_bar", false))
	TampaDeBueiroDaEsquina.comprada = bool(dados.get("tampa_de_bueiro_da_esquina", false))
	SacoDeCarvaoDaAdega.comprada = bool(dados.get("saco_de_carvao_da_adega", false))
	VaralDeRoupasDoQuintal.comprada = bool(dados.get("varal_de_roupas_do_quintal", false))
	EnfeiteDeNatalDoPonto.comprada = bool(dados.get("enfeite_de_natal_do_ponto", false))
	BrigadeiroDePanelaDoBar.comprada = bool(dados.get("brigadeiro_de_panela_do_bar", false))
	BaiacuDaEsquina.comprada = bool(dados.get("baiacu_da_esquina", false))
	CasinhaDePassarinhoDaAdega.comprada = bool(dados.get("casinha_de_passarinho_da_adega", false))
	CordaDeVaralDoQuintal.comprada = bool(dados.get("corda_de_varal_do_quintal", false))
	ExtensaoEletricaDoPonto.comprada = bool(dados.get("extensao_eletrica_do_ponto", false))
	SuporteDeCopoDoBar.comprada = bool(dados.get("suporte_de_copo_do_bar", false))
	AroDeRodaDaEsquina.comprada = bool(dados.get("aro_de_roda_da_esquina", false))
	VasoDeManjericaoDaAdega.comprada = bool(dados.get("vaso_de_manjericao_da_adega", false))
	ForroDoQuintal.comprada = bool(dados.get("forro_do_quintal", false))
	PufeDoPonto.comprada = bool(dados.get("pufe_do_ponto", false))
	PipocaDoBar.comprada = bool(dados.get("pipoca_do_bar", false))
	TelhadoDeZincoDaEsquina.comprada = bool(dados.get("telhado_de_zinco_da_esquina", false))
	CortinaDaAdega.comprada = bool(dados.get("cortina_da_adega", false))
	TanqueDeCimentoDoQuintal.comprada = bool(dados.get("tanque_de_cimento_do_quintal", false))
	AbajurDeMesaDoPonto.comprada = bool(dados.get("abajur_de_mesa_do_ponto", false))
	BandejaDePrataDoBar.comprada = bool(dados.get("bandeja_de_prata_do_bar", false))
	CalcadaDaEsquina.comprada = bool(dados.get("calcada_da_esquina", false))
	ColchaDaAdega.comprada = bool(dados.get("colcha_da_adega", false))
	RedeDePescarDoQuintal.comprada = bool(dados.get("rede_de_pescar_do_quintal", false))
	ChaveiroDoPonto.comprada = bool(dados.get("chaveiro_do_ponto", false))
	CoadorDeBarroDoBar.comprada = bool(dados.get("coador_de_barro_do_bar", false))
	FarolDaEsquina.comprada = bool(dados.get("farol_da_esquina", false))
	GavetaDeEspeciariasDaAdega.comprada = bool(dados.get("gaveta_de_especiarias_da_adega", false))
	CercadoDosBichosDoQuintal.comprada = bool(dados.get("cercado_dos_bichos_do_quintal", false))
	GuardaChuvaDoPonto.comprada = bool(dados.get("guarda_chuva_do_ponto", false))
	PetisqueiraDoBar.comprada = bool(dados.get("petisqueira_do_bar", false))
	PombaDaEsquina.comprada = bool(dados.get("pomba_da_esquina", false))
	CdVelhoDaAdega.comprada = bool(dados.get("cd_velho_da_adega", false))
	CarrocaDeLenhaDoQuintal.comprada = bool(dados.get("carroca_de_lenha_do_quintal", false))
	IsqueiroDeMesaDoPonto.comprada = bool(dados.get("isqueiro_de_mesa_do_ponto", false))
	ToalhaDePapelDoBar.comprada = bool(dados.get("toalha_de_papel_do_bar", false))
	BuzinaDaEsquina.comprada = bool(dados.get("buzina_da_esquina", false))
	PrateleiraDeFerramentaDaAdega.comprada = bool(dados.get("prateleira_de_ferramenta_da_adega", false))
	JogoDeBocaDoQuintal.comprada = bool(dados.get("jogo_de_boca_do_quintal", false))
	GreloDoPonto.comprada = bool(dados.get("grelo_do_ponto", false))
	VentiladorDeTetoDoBar.comprada = bool(dados.get("ventilador_de_teto_do_bar", false))
	PredioDaEsquina.comprada = bool(dados.get("predio_da_esquina", false))
	RegadorDeLataDaAdega.comprada = bool(dados.get("regador_de_lata_da_adega", false))
	CacimbaoDoQuintal.comprada = bool(dados.get("cacimbao_do_quintal", false))
	MoedaDaSorteDoPonto.comprada = bool(dados.get("moeda_da_sorte_do_ponto", false))
	CopoAmedidaDoBar.comprada = bool(dados.get("copo_amedida_do_bar", false))
	RadarDaEsquina.comprada = bool(dados.get("radar_da_esquina", false))
	EsperaDaAdega.comprada = bool(dados.get("espera_da_adega", false))
	PorteirinhaDoQuintal.comprada = bool(dados.get("porteirinha_do_quintal", false))
	QuadroDeFamiliaDoPonto.comprada = bool(dados.get("quadro_de_familia_do_ponto", false))
	TabuaDePassarDoBar.comprada = bool(dados.get("tabua_de_passar_do_bar", false))
	BandeiraDeFestaDaEsquina.comprada = bool(dados.get("bandeira_de_festa_da_esquina", false))
	BaudeDaAdega.comprada = bool(dados.get("baude_da_adega", false))
	PinicoDoQuintal.comprada = bool(dados.get("pinico_do_quintal", false))
	CaixaDeCosturaDoPonto.comprada = bool(dados.get("caixa_de_costura_do_ponto", false))
	SaleiroDoBar.comprada = bool(dados.get("saleiro_do_bar", false))
	CorrimaoDaEsquina.comprada = bool(dados.get("corrimao_da_esquina", false))
	LatinhaDaAdega.comprada = bool(dados.get("latinha_da_adega", false))
	TanquinhoDoQuintal.comprada = bool(dados.get("tanquinho_do_quintal", false))
	EspelhoDeMaoDoPonto.comprada = bool(dados.get("espelho_de_mao_do_ponto", false))
	GarfoDeServirDoBar.comprada = bool(dados.get("garfo_de_servir_do_bar", false))
	JacarandaDaEsquina.comprada = bool(dados.get("jacaranda_da_esquina", false))
	MoringaDaAdega.comprada = bool(dados.get("moringa_da_adega", false))
	CandeeiroDoQuintal.comprada = bool(dados.get("candeeiro_do_quintal", false))
	CarteiraDeCouroDoPonto.comprada = bool(dados.get("carteira_de_couro_do_ponto", false))
	BilhaDoBar.comprada = bool(dados.get("bilha_do_bar", false))
	SinalDeNeutraDaEsquina.comprada = bool(dados.get("sinal_de_neutra_da_esquina", false))
	ColmeiaDaAdega.comprada = bool(dados.get("colmeia_da_adega", false))
	VarandaDeTijoloDoQuintal.comprada = bool(dados.get("varanda_de_tijolo_do_quintal", false))
	GrampeadorDoPonto.comprada = bool(dados.get("grampeador_do_ponto", false))
	TamboreteDoBar.comprada = bool(dados.get("tamborete_do_bar", false))
	EspelhoDeEsquina.comprada = bool(dados.get("espelho_de_esquina", false))
	SamovarDaAdega.comprada = bool(dados.get("samovar_da_adega", false))
	RodoDoQuintal.comprada = bool(dados.get("rodo_do_quintal", false))
	TelevisaoDeTuboDoPonto.comprada = bool(dados.get("televisao_de_tubo_do_ponto", false))
	GarrafaDeTermicaDoBar.comprada = bool(dados.get("garrafa_de_termica_do_bar", false))
	BocaDoMetroDaEsquina.comprada = bool(dados.get("boca_do_metro_da_esquina", false))
	CaixaDeSabaoDaAdega.comprada = bool(dados.get("caixa_de_sabao_da_adega", false))
	ChaleDeBarroDoQuintal.comprada = bool(dados.get("chale_de_barro_do_quintal", false))
	FitaCasseteDoPonto.comprada = bool(dados.get("fita_cassete_do_ponto", false))
	CanudoDePapelDoBar.comprada = bool(dados.get("canudo_de_papel_do_bar", false))
	CavaleteDaEsquina.comprada = bool(dados.get("cavalete_da_esquina", false))
	DedalDaAdega.comprada = bool(dados.get("dedal_da_adega", false))
	PeneiraDoQuintal.comprada = bool(dados.get("peneira_do_quintal", false))
	CopoTermicoDoPonto.comprada = bool(dados.get("copo_termico_do_ponto", false))
	PuxadorDeGeladeiraDoBar.comprada = bool(dados.get("puxador_de_geladeira_do_bar", false))
	CavaDaEsquina.comprada = bool(dados.get("cava_da_esquina", false))
	BalaDeCobreDaAdega.comprada = bool(dados.get("bala_de_cobre_da_adega", false))
	ChacaraKubitschekDoQuintal.comprada = bool(dados.get("chacara_kubitschek_do_quintal", false))
	BerimbauDoPonto.comprada = bool(dados.get("berimbau_do_ponto", false))
	CinzeiroDeMesaDoBar.comprada = bool(dados.get("cinzeiro_de_mesa_do_bar", false))
	RelogioDePontoDaEsquina.comprada = bool(dados.get("relogio_de_ponto_da_esquina", false))
	CachepoDaAdega.comprada = bool(dados.get("cachepo_da_adega", false))
	ViveiroDePassarinhoDoQuintal.comprada = bool(dados.get("viveiro_de_passarinho_do_quintal", false))
	TostadeiraDoPonto.comprada = bool(dados.get("tostadeira_do_ponto", false))
	GarrafeiraDoBar.comprada = bool(dados.get("garrafeira_do_bar", false))
	PonteDePescadorDaEsquina.comprada = bool(dados.get("ponte_de_pescador_da_esquina", false))
	CestaDeVimeDaAdega.comprada = bool(dados.get("cesta_de_vime_da_adega", false))
	CercadoDosPintinhosDoQuintal.comprada = bool(dados.get("cercado_dos_pintinhos_do_quintal", false))
	CumbucaDoPonto.comprada = bool(dados.get("cumbuca_do_ponto", false))
	CoxinhoDoBar.comprada = bool(dados.get("coxinho_do_bar", false))
	GradilDaEsquina.comprada = bool(dados.get("gradil_da_esquina", false))
	RasteloDaAdega.comprada = bool(dados.get("rastelo_da_adega", false))
	BombaDaguaManualDoQuintal.comprada = bool(dados.get("bomba_dagua_manual_do_quintal", false))
	PortaAbridorDoPonto.comprada = bool(dados.get("porta_abridor_do_ponto", false))
	PrateleiraDeDoseDoBar.comprada = bool(dados.get("prateleira_de_dose_do_bar", false))
	CaramanchaoDaEsquina.comprada = bool(dados.get("caramanchao_da_esquina", false))
	TampaDeBarricaDaAdega.comprada = bool(dados.get("tampa_de_barrica_da_adega", false))
	ReservatorioDeAguaDoQuintal.comprada = bool(dados.get("reservatorio_de_agua_do_quintal", false))
	CaixaDeFerradoDoPonto.comprada = bool(dados.get("caixa_de_ferrado_do_ponto", false))
	GeladeiraCervejeiraDoBar.comprada = bool(dados.get("geladeira_cervejeira_do_bar", false))
	LuminariaDeNeonDaEsquina.comprada = bool(dados.get("luminaria_de_neon_da_esquina", false))
	PortaGarrafaDaAdega.comprada = bool(dados.get("porta_garrafa_da_adega", false))
	EstufaDeBonsaiDoQuintal.comprada = bool(dados.get("estufa_de_bonsai_do_quintal", false))
	CaixaDeCigarroDoPonto.comprada = bool(dados.get("caixa_de_cigarro_do_ponto", false))
	GavetaDeDoseDoBar.comprada = bool(dados.get("gaveta_de_dose_do_bar", false))
	PlacaDeObraDaEsquina.comprada = bool(dados.get("placa_de_obra_da_esquina", false))
	EngradadoDeRetornoDaAdega.comprada = bool(dados.get("engradado_de_retorno_da_adega", false))
	PortaDeRedeDoQuintal.comprada = bool(dados.get("porta_de_rede_do_quintal", false))
	MesaDeSinucaDoPonto.comprada = bool(dados.get("mesa_de_sinuca_do_ponto", false))
	PranchaDeChurrascoDoBar.comprada = bool(dados.get("prancha_de_churrasco_do_bar", false))
	SireneDaEsquina.comprada = bool(dados.get("sirene_da_esquina", false))
	CascoDeBarrilDaAdega.comprada = bool(dados.get("casco_de_barril_da_adega", false))
	GalpaoDeLenhaDoQuintal.comprada = bool(dados.get("galpao_de_lenha_do_quintal", false))
	CaixaDoFumoDoPonto.comprada = bool(dados.get("caixa_do_fumo_do_ponto", false))
	MaquinaDeTrancaDoBar.comprada = bool(dados.get("maquina_de_tranca_do_bar", false))
	CanteiroDeFloresDaEsquina.comprada = bool(dados.get("canteiro_de_flores_da_esquina", false))
	BalcaoDeVinhoDaAdega.comprada = bool(dados.get("balcao_de_vinho_da_adega", false))
	ChuveirinhoDoQuintal.comprada = bool(dados.get("chuveirinho_do_quintal", false))
	QuadroDeSantosDoPonto.comprada = bool(dados.get("quadro_de_santos_do_ponto", false))
	MesinhaDeDoseDoBar.comprada = bool(dados.get("mesinha_de_dose_do_bar", false))
	CavaleteDeAvisoDaEsquina.comprada = bool(dados.get("cavalete_de_aviso_da_esquina", false))
	BicoDeLataDaAdega.comprada = bool(dados.get("bico_de_lata_da_adega", false))
	PombalDoQuintal.comprada = bool(dados.get("pombal_do_quintal", false))
	LampiaoDeQueroseneDoPonto.comprada = bool(dados.get("lampiao_de_querosene_do_ponto", false))
	GarrafaDeCachacaDoBar.comprada = bool(dados.get("garrafa_de_cachaca_do_bar", false))
	BancoDePegaDaEsquina.comprada = bool(dados.get("banco_de_pega_da_esquina", false))
	FunilDeOleoDaAdega.comprada = bool(dados.get("funil_de_oleo_da_adega", false))
	GalinhaDangolaDoQuintal.comprada = bool(dados.get("galinha_dangola_do_quintal", false))
	GamelaDeMadeiraDoPonto.comprada = bool(dados.get("gamela_de_madeira_do_ponto", false))
	CofreDeFerrolhoDoBar.comprada = bool(dados.get("cofre_de_ferrolho_do_bar", false))
	PlacaPublicitariaDaEsquina.comprada = bool(dados.get("placa_publicitaria_da_esquina", false))
	CaixaDeIsoporDaAdega.comprada = bool(dados.get("caixa_de_isopor_da_adega", false))
	CapoeiraDasGalinhasDoQuintal.comprada = bool(dados.get("capoeira_das_galinhas_do_quintal", false))
	TabuleiroDeDamasDoPonto.comprada = bool(dados.get("tabuleiro_de_damas_do_ponto", false))
	BandejaDeCopoDoBar.comprada = bool(dados.get("bandeja_de_copo_do_bar", false))
	TraveDeFutebolDaEsquina.comprada = bool(dados.get("trave_de_futebol_da_esquina", false))
	ContaGotasDaAdega.comprada = bool(dados.get("conta_gotas_da_adega", false))
	RodeiroDeCarroDeBoiDoQuintal.comprada = bool(dados.get("rodeiro_de_carro_de_boi_do_quintal", false))
	MoringaDeBarroDoPonto.comprada = bool(dados.get("moringa_de_barro_do_ponto", false))
	PiaDeLoucaDoBar.comprada = bool(dados.get("pia_de_louca_do_bar", false))
	PlacaDeZebrasDaEsquina.comprada = bool(dados.get("placa_de_zebras_da_esquina", false))
	CestoDeRoupaDaAdega.comprada = bool(dados.get("cesto_de_roupa_da_adega", false))
	CiscoDeLenhaDoQuintal.comprada = bool(dados.get("cisco_de_lenha_do_quintal", false))
	BolaDeGudeDoPonto.comprada = bool(dados.get("bola_de_gude_do_ponto", false))
	EspelhoDeBarbeiroDoBar.comprada = bool(dados.get("espelho_de_barbeiro_do_bar", false))
	PedraDaQuinaDaEsquina.comprada = bool(dados.get("pedra_da_quina_da_esquina", false))
	BombaDeSifaoDaAdega.comprada = bool(dados.get("bomba_de_sifao_da_adega", false))
	TapeteDeRetalhosDoQuintal.comprada = bool(dados.get("tapete_de_retalhos_do_quintal", false))
	BandejaDeMoedaDoPonto.comprada = bool(dados.get("bandeja_de_moeda_do_ponto", false))
	IsqueiroDeMesaDoBar.comprada = bool(dados.get("isqueiro_de_mesa_do_bar", false))
	ParquinhoDeAreiaDaEsquina.comprada = bool(dados.get("parquinho_de_areia_da_esquina", false))
	CanecoDeAluminioDaAdega.comprada = bool(dados.get("caneco_de_aluminio_da_adega", false))
	GangorraDeMadeiraDoQuintal.comprada = bool(dados.get("gangorra_de_madeira_do_quintal", false))
	CestaDeFrutaDoPonto.comprada = bool(dados.get("cesta_de_fruta_do_ponto", false))
	MaletaDeMedicoDoBar.comprada = bool(dados.get("maleta_de_medico_do_bar", false))
	BancaDePeixeDaEsquina.comprada = bool(dados.get("banca_de_peixe_da_esquina", false))
	DoseiraDeCafeDaAdega.comprada = bool(dados.get("doseira_de_cafe_da_adega", false))
	CuiaDeAmendoimDoQuintal.comprada = bool(dados.get("cuia_de_amendoim_do_quintal", false))
	TermometroDeParedeDoPonto.comprada = bool(dados.get("termometro_de_parede_do_ponto", false))
	CopoDeConhaqueDoBar.comprada = bool(dados.get("copo_de_conhaque_do_bar", false))
	VagaDeEstacionamentoDaEsquina.comprada = bool(dados.get("vaga_de_estacionamento_da_esquina", false))
	BalancaDeFiarDaAdega.comprada = bool(dados.get("balanca_de_fiar_da_adega", false))
	BemTeViDoQuintal.comprada = bool(dados.get("bem_te_vi_do_quintal", false))
	AlmanaqueDoPonto.comprada = bool(dados.get("almanaque_do_ponto", false))
	CadeiraDeVimeDoBar.comprada = bool(dados.get("cadeira_de_vime_do_bar", false))
	MolduraDeJanelaDaEsquina.comprada = bool(dados.get("moldura_de_janela_da_esquina", false))
	CoadorDeChaDaAdega.comprada = bool(dados.get("coador_de_cha_da_adega", false))
	CalhaDeZincoDoQuintal.comprada = bool(dados.get("calha_de_zinco_do_quintal", false))
	BilheteDeLotariaDoPonto.comprada = bool(dados.get("bilhete_de_lotaria_do_ponto", false))
	QuadroDeCobrancaDoBar.comprada = bool(dados.get("quadro_de_cobranca_do_bar", false))
	BaldeDeCalDaEsquina.comprada = bool(dados.get("balde_de_cal_da_esquina", false))
	FruteiraDeVidroDaAdega.comprada = bool(dados.get("fruteira_de_vidro_da_adega", false))
	PoltronaDeVarandaDoQuintal.comprada = bool(dados.get("poltrona_de_varanda_do_quintal", false))
	VaraDePescarDoPonto.comprada = bool(dados.get("vara_de_pescar_do_ponto", false))
	PortaDosFundosDoBar.comprada = bool(dados.get("porta_dos_fundos_do_bar", false))
	BuzinaDeCarroDaEsquina.comprada = bool(dados.get("buzina_de_carro_da_esquina", false))
	PrateleiraDeDocesDaAdega.comprada = bool(dados.get("prateleira_de_doces_da_adega", false))
	VaralDeArameDoQuintal.comprada = bool(dados.get("varal_de_arame_do_quintal", false))
	ChineloDeDedoDoPonto.comprada = bool(dados.get("chinelo_de_dedo_do_ponto", false))
	ToalhaDeCoposDoBar.comprada = bool(dados.get("toalha_de_copos_do_bar", false))
	ParachoqueDaEsquina.comprada = bool(dados.get("parachoque_da_esquina", false))
	TamborDeOleoDaAdega.comprada = bool(dados.get("tambor_de_oleo_da_adega", false))
	ChaleDeFundoDoQuintal.comprada = bool(dados.get("chale_de_fundo_do_quintal", false))
	PoteDeManteigaDoPonto.comprada = bool(dados.get("pote_de_manteiga_do_ponto", false))
	PortachavesDoBar.comprada = bool(dados.get("portachaves_do_bar", false))
	BanquinhoDeFrenteDaEsquina.comprada = bool(dados.get("banquinho_de_frente_da_esquina", false))
	CaixaDeCigarroDaAdega.comprada = bool(dados.get("caixa_de_cigarro_da_adega", false))
	MesaDeDomingoDoQuintal.comprada = bool(dados.get("mesa_de_domingo_do_quintal", false))
	ColchaDeRetalhoDoPonto.comprada = bool(dados.get("colcha_de_retalho_do_ponto", false))
	BalcaoDeMarmoreDoBar.comprada = bool(dados.get("balcao_de_marmore_do_bar", false))
	LatinhaDaEsquina.comprada = bool(dados.get("latinha_da_esquina", false))
	BalancaDePratoDaAdega.comprada = bool(dados.get("balanca_de_prato_da_adega", false))
	GarrafaoDeAguaDoQuintal.comprada = bool(dados.get("garrafao_de_agua_do_quintal", false))
	CaixinhaDeMusicaDoPonto.comprada = bool(dados.get("caixinha_de_musica_do_ponto", false))
	QuadroDeTimesDoBar.comprada = bool(dados.get("quadro_de_times_do_bar", false))
	CaixaDeCaboDaEsquina.comprada = bool(dados.get("caixa_de_cabo_da_esquina", false))
	CaixaDeDuziaDaAdega.comprada = bool(dados.get("caixa_de_duzia_da_adega", false))
	PeneiraDeCafeDoQuintal.comprada = bool(dados.get("peneira_de_cafe_do_quintal", false))
	VentiladorDeMesaDoPonto.comprada = bool(dados.get("ventilador_de_mesa_do_ponto", false))
	GuardaChuvaDoBar.comprada = bool(dados.get("guarda_chuva_do_bar", false))
	CasinhaDePomboDaEsquina.comprada = bool(dados.get("casinha_de_pombo_da_esquina", false))
	BaldeDeChaoDaAdega.comprada = bool(dados.get("balde_de_chao_da_adega", false))
	HortaDeCanteiroDoQuintal.comprada = bool(dados.get("horta_de_canteiro_do_quintal", false))
	VitrineDeBiscoitoDoPonto.comprada = bool(dados.get("vitrine_de_biscoito_do_ponto", false))
	TincoDeAguaDoBar.comprada = bool(dados.get("tinco_de_agua_do_bar", false))
	ManilhaDaEsquina.comprada = bool(dados.get("manilha_da_esquina", false))
	BicoDeGaloDaAdega.comprada = bool(dados.get("bico_de_galo_da_adega", false))
	CriadeiraDeGalinhaDoQuintal.comprada = bool(dados.get("criadeira_de_galinha_do_quintal", false))
	CaixaDeSabaoDoPonto.comprada = bool(dados.get("caixa_de_sabao_do_ponto", false))
	ChaveiroDeParedeDoBar.comprada = bool(dados.get("chaveiro_de_parede_do_bar", false))
	PortaoDeCancelaDaEsquina.comprada = bool(dados.get("portao_de_cancela_da_esquina", false))
	LataDeCortarDaAdega.comprada = bool(dados.get("lata_de_cortar_da_adega", false))
	FioDePiacavaDoQuintal.comprada = bool(dados.get("fio_de_piacava_do_quintal", false))
	EstanteDeDiscosDoPonto.comprada = bool(dados.get("estante_de_discos_do_ponto", false))
	EspelhoDoFundoDoBar.comprada = bool(dados.get("espelho_do_fundo_do_bar", false))
	PlacaDeMaoDaEsquina.comprada = bool(dados.get("placa_de_mao_da_esquina", false))
	FunilDeLataDaAdega.comprada = bool(dados.get("funil_de_lata_da_adega", false))
	TesouraDePodarDoQuintal.comprada = bool(dados.get("tesoura_de_podar_do_quintal", false))
	CabideDePortaDoPonto.comprada = bool(dados.get("cabide_de_porta_do_ponto", false))
	JogoDeVelhaDoBar.comprada = bool(dados.get("jogo_de_velha_do_bar", false))
	BicaDeAguaDaEsquina.comprada = bool(dados.get("bica_de_agua_da_esquina", false))
	MosquiteiroDaAdega.comprada = bool(dados.get("mosquiteiro_da_adega", false))
	MolhadorDeVasoDoQuintal.comprada = bool(dados.get("molhador_de_vaso_do_quintal", false))
	CigarreiraDeLataDoPonto.comprada = bool(dados.get("cigarreira_de_lata_do_ponto", false))
	AbreLatasDoBar.comprada = bool(dados.get("abre_latas_do_bar", false))
	TampaoDeBueiroDaEsquina.comprada = bool(dados.get("tampao_de_bueiro_da_esquina", false))
	BarrilDeChopeDaAdega.comprada = bool(dados.get("barril_de_chope_da_adega", false))
	CarretelDeFioDoQuintal.comprada = bool(dados.get("carretel_de_fio_do_quintal", false))
	PortaRetratoDoPonto.comprada = bool(dados.get("porta_retrato_do_ponto", false))
	CopoDouradoDoBar.comprada = bool(dados.get("copo_dourado_do_bar", false))
	FitaDeCebrinhaDaEsquina.comprada = bool(dados.get("fita_de_cebrinha_da_esquina", false))
	CandeeiroDaAdega.comprada = bool(dados.get("candeeiro_da_adega", false))
	CaixaDeMudaDoQuintal.comprada = bool(dados.get("caixa_de_muda_do_quintal", false))
	CaixaDeChicleteDoPonto.comprada = bool(dados.get("caixa_de_chiclete_do_ponto", false))
	CadernoDeContaDoBar.comprada = bool(dados.get("caderno_de_conta_do_bar", false))
	CavaletaDaEsquina.comprada = bool(dados.get("cavaleta_da_esquina", false))
	BocaDoFornoDaAdega.comprada = bool(dados.get("boca_do_forno_da_adega", false))
	FloreiraDePneuDoQuintal.comprada = bool(dados.get("floreira_de_pneu_do_quintal", false))
	CalendarioDeMercadoDoPonto.comprada = bool(dados.get("calendario_de_mercado_do_ponto", false))
	AbreGarrafaDoBar.comprada = bool(dados.get("abre_garrafa_do_bar", false))
	ParalelepipedoDaEsquina.comprada = bool(dados.get("paralelepipedo_da_esquina", false))
	TampaDeBarrilDaAdega.comprada = bool(dados.get("tampa_de_barril_da_adega", false))
	CascalhoDoQuintal.comprada = bool(dados.get("cascalho_do_quintal", false))
	BolsaDeCrocheDoPonto.comprada = bool(dados.get("bolsa_de_croche_do_ponto", false))
	CadeiraDePlasticoDoBar.comprada = bool(dados.get("cadeira_de_plastico_do_bar", false))
	ArvoreDaQuinaDaEsquina.comprada = bool(dados.get("arvore_da_quina_da_esquina", false))
	TabuleiroDaAdega.comprada = bool(dados.get("tabuleiro_da_adega", false))
	IsqueiroDoQuintal.comprada = bool(dados.get("isqueiro_do_quintal", false))
	MoedeiroDoPonto.comprada = bool(dados.get("moedeiro_do_ponto", false))
	BandejaDeEspumaDoBar.comprada = bool(dados.get("bandeja_de_espuma_do_bar", false))
	CachorroDaEsquina.comprada = bool(dados.get("cachorro_da_esquina", false))
	ComadreDaAdega.comprada = bool(dados.get("comadre_da_adega", false))
	CachepoDoQuintal.comprada = bool(dados.get("cachepo_do_quintal", false))
	PaliteiroDoPonto.comprada = bool(dados.get("paliteiro_do_ponto", false))
	TabuaDeCorteDoBar.comprada = bool(dados.get("tabua_de_corte_do_bar", false))
	CaixaDeLataDaEsquina.comprada = bool(dados.get("caixa_de_lata_da_esquina", false))
	QuengaDaAdega.comprada = bool(dados.get("quenga_da_adega", false))
	TamboreteDeCouroDoQuintal.comprada = bool(dados.get("tamborete_de_couro_do_quintal", false))
	PeneiraDeMacarraoDoPonto.comprada = bool(dados.get("peneira_de_macarrao_do_ponto", false))
	LixeiraDeCaraDoBar.comprada = bool(dados.get("lixeira_de_cara_do_bar", false))
	LajotaDaEsquina.comprada = bool(dados.get("lajota_da_esquina", false))
	CuiasDaAdega.comprada = bool(dados.get("cuias_da_adega", false))
	CacimbaNovaDoQuintal.comprada = bool(dados.get("cacimba_nova_do_quintal", false))
	VasoDeBreuDoPonto.comprada = bool(dados.get("vaso_de_breu_do_ponto", false))
	CampainhaDeTocaDoBar.comprada = bool(dados.get("campainha_de_toca_do_bar", false))
	AbrigoDeBusaoDaEsquina.comprada = bool(dados.get("abrigo_de_busao_da_esquina", false))
	PeneiraDeFarinhaDaAdega.comprada = bool(dados.get("peneira_de_farinha_da_adega", false))
	CinzaDaFogueiraDoQuintal.comprada = bool(dados.get("cinza_da_fogueira_do_quintal", false))
	CachepoDeJanelaDoPonto.comprada = bool(dados.get("cachepo_de_janela_do_ponto", false))
	PoteDeFumoDoBar.comprada = bool(dados.get("pote_de_fumo_do_bar", false))
	BocaDeLoboNovaDaEsquina.comprada = bool(dados.get("boca_de_lobo_nova_da_esquina", false))
	JarraoDeBarroDaAdega.comprada = bool(dados.get("jarrao_de_barro_da_adega", false))
	ComedouroDePassaroDoQuintal.comprada = bool(dados.get("comedouro_de_passaro_do_quintal", false))
	TamborDeAguaDoPonto.comprada = bool(dados.get("tambor_de_agua_do_ponto", false))
	PortaTrecosDoBar.comprada = bool(dados.get("porta_trecos_do_bar", false))
	MuretaDaCurvaDaEsquina.comprada = bool(dados.get("mureta_da_curva_da_esquina", false))
	ColherDePauDaAdega.comprada = bool(dados.get("colher_de_pau_da_adega", false))
	VaralDeToalhinhaDoQuintal.comprada = bool(dados.get("varal_de_toalhinha_do_quintal", false))
	GavetaDeFundoDoPonto.comprada = bool(dados.get("gaveta_de_fundo_do_ponto", false))
	CinzeiroDoPeDoBar.comprada = bool(dados.get("cinzeiro_do_pe_do_bar", false))
	PlacaDeUmViaDaEsquina.comprada = bool(dados.get("placa_de_um_via_da_esquina", false))
	CuiasDeCaldoDaAdega.comprada = bool(dados.get("cuias_de_caldo_da_adega", false))
	CampainhaDoPortaoDoQuintal.comprada = bool(dados.get("campainha_do_portao_do_quintal", false))
	PrateleiraDeRemadioDoPonto.comprada = bool(dados.get("prateleira_de_remadio_do_ponto", false))
	TomadaDaCozinhaDoBar.comprada = bool(dados.get("tomada_da_cozinha_do_bar", false))
	TampaDoBueiroNovaDaEsquina.comprada = bool(dados.get("tampa_do_bueiro_nova_da_esquina", false))
	GamelaDeTirarCascaDaAdega.comprada = bool(dados.get("gamela_de_tirar_casca_da_adega", false))
	PegadorDeRoupaDoQuintal.comprada = bool(dados.get("pegador_de_roupa_do_quintal", false))
	LupaDeContaDoPonto.comprada = bool(dados.get("lupa_de_conta_do_ponto", false))
	TampaDaPanelaDoBar.comprada = bool(dados.get("tampa_da_panela_do_bar", false))
	CandelabroDaEsquina.comprada = bool(dados.get("candelabro_da_esquina", false))
	PrateleiraDePimentaDaAdega.comprada = bool(dados.get("prateleira_de_pimenta_da_adega", false))
	MesaDePiqueniqueDoQuintal.comprada = bool(dados.get("mesa_de_piquenique_do_quintal", false))
	PortaGuardachuvaDoPonto.comprada = bool(dados.get("porta_guardachuva_do_ponto", false))
	EspremedorDeAlhoDoBar.comprada = bool(dados.get("espremedor_de_alho_do_bar", false))
	ParquimetroDaEsquina.comprada = bool(dados.get("parquimetro_da_esquina", false))
	ManometroDaAdega.comprada = bool(dados.get("manometro_da_adega", false))
	PedraDeAmolarDoQuintal.comprada = bool(dados.get("pedra_de_amolar_do_quintal", false))
	VasoDePlantaDoPonto.comprada = bool(dados.get("vaso_de_planta_do_ponto", false))
	PortaDetergenteDoBar.comprada = bool(dados.get("porta_detergente_do_bar", false))
	MuroDeGrafiteDaEsquina.comprada = bool(dados.get("muro_de_grafite_da_esquina", false))
	BarrilDePingaDaAdega.comprada = bool(dados.get("barril_de_pinga_da_adega", false))
	VaralNovoDoQuintal.comprada = bool(dados.get("varal_novo_do_quintal", false))
	AbajurDoPonto.comprada = bool(dados.get("abajur_do_ponto", false))
	QuadroDeAvisoDoBar.comprada = bool(dados.get("quadro_de_aviso_do_bar", false))
	GeradorDaEsquina.comprada = bool(dados.get("gerador_da_esquina", false))
	TabelaDePrecoDaAdega.comprada = bool(dados.get("tabela_de_preco_da_adega", false))
	MouraoDoQuintal.comprada = bool(dados.get("mourao_do_quintal", false))
	MolduraDeFotoDoPonto.comprada = bool(dados.get("moldura_de_foto_do_ponto", false))
	PrateleiraDeCopoDoBar.comprada = bool(dados.get("prateleira_de_copo_do_bar", false))
	ArvoreDaEsquina.comprada = bool(dados.get("arvore_da_esquina", false))
	CanoDeGasDaAdega.comprada = bool(dados.get("cano_de_gas_da_adega", false))
	ToldoDoQuintal.comprada = bool(dados.get("toldo_do_quintal", false))
	CadeiraDeEsperaDoPonto.comprada = bool(dados.get("cadeira_de_espera_do_ponto", false))
	GeladeiraExpositoraDoBar.comprada = bool(dados.get("geladeira_expositora_do_bar", false))
	CanteiroDeFlorDaEsquina.comprada = bool(dados.get("canteiro_de_flor_da_esquina", false))
	BarricaNovaDaAdega.comprada = bool(dados.get("barrica_nova_da_adega", false))
	CaixaDeFerramentaDoQuintal.comprada = bool(dados.get("caixa_de_ferramenta_do_quintal", false))
	QuadroDeHorarioDoPonto.comprada = bool(dados.get("quadro_de_horario_do_ponto", false))
	PaninhoDePiaDoBar.comprada = bool(dados.get("paninho_de_pia_do_bar", false))
	TampaoDaEsquina.comprada = bool(dados.get("tampao_da_esquina", false))
	ChaleiraDaAdega.comprada = bool(dados.get("chaleira_da_adega", false))
	SerroteDoQuintal.comprada = bool(dados.get("serrote_do_quintal", false))
	MaquinaDeCafeDoPonto.comprada = bool(dados.get("maquina_de_cafe_do_ponto", false))
	TorneiraDoBar.comprada = bool(dados.get("torneira_do_bar", false))
	TamborDaBandaDaEsquina.comprada = bool(dados.get("tambor_da_banda_da_esquina", false))
	PrateleiraDoFundoDaAdega.comprada = bool(dados.get("prateleira_do_fundo_da_adega", false))
	BancoDeToraDoQuintal.comprada = bool(dados.get("banco_de_tora_do_quintal", false))
	VeladorDoPonto.comprada = bool(dados.get("velador_do_ponto", false))
	CanecaDeAluminioDoBar.comprada = bool(dados.get("caneca_de_aluminio_do_bar", false))
	BueiroVelhoDaEsquina.comprada = bool(dados.get("bueiro_velho_da_esquina", false))
	CofreDaAdega.comprada = bool(dados.get("cofre_da_adega", false))
	MachadoDoQuintal.comprada = bool(dados.get("machado_do_quintal", false))
	BilhetePremiadoDoPonto.comprada = bool(dados.get("bilhete_premiado_do_ponto", false))
	EscorredorDoBar.comprada = bool(dados.get("escorredor_do_bar", false))
	CabineDaEsquina.comprada = bool(dados.get("cabine_da_esquina", false))
	SifaoDaAdega.comprada = bool(dados.get("sifao_da_adega", false))
	FormigueiroDoQuintal.comprada = bool(dados.get("formigueiro_do_quintal", false))
	MesaDeCabeceiraDoPonto.comprada = bool(dados.get("mesa_de_cabeceira_do_ponto", false))
	CestoDePaoDoBar.comprada = bool(dados.get("cesto_de_pao_do_bar", false))
	PredioBaixoDaEsquina.comprada = bool(dados.get("predio_baixo_da_esquina", false))
	BalcaoVelhoDaAdega.comprada = bool(dados.get("balcao_velho_da_adega", false))
	CumbucaDoQuintal.comprada = bool(dados.get("cumbuca_do_quintal", false))
	TamboreteDoPonto.comprada = bool(dados.get("tamborete_do_ponto", false))
	PalitoDeDenteDoBar.comprada = bool(dados.get("palito_de_dente_do_bar", false))
	GarrafaDeLeiteDaEsquina.comprada = bool(dados.get("garrafa_de_leite_da_esquina", false))
	TrempedeDaAdega.comprada = bool(dados.get("trempede_da_adega", false))
	EstilingueDoQuintal.comprada = bool(dados.get("estilingue_do_quintal", false))
	MoedaDaSortDoPonto.comprada = bool(dados.get("moeda_da_sort_do_ponto", false))
	ToalhaDePraiaDoBar.comprada = bool(dados.get("toalha_de_praia_do_bar", false))
	JanelaDaEsquina.comprada = bool(dados.get("janela_da_esquina", false))
	EixoDeBarrilDaAdega.comprada = bool(dados.get("eixo_de_barril_da_adega", false))
	VaraDePeixeDoQuintal.comprada = bool(dados.get("vara_de_peixe_do_quintal", false))
	BonecaDoPonto.comprada = bool(dados.get("boneca_do_ponto", false))
	BolachaDoBar.comprada = bool(dados.get("bolacha_do_bar", false))
	BancaDaEsquina.comprada = bool(dados.get("banca_da_esquina", false))
	PrumoDaAdega.comprada = bool(dados.get("prumo_da_adega", false))
	PeneiraDePauDoQuintal.comprada = bool(dados.get("peneira_de_pau_do_quintal", false))
	TorradaDoPonto.comprada = bool(dados.get("torrada_do_ponto", false))
	PaninhoDeMesaDoBar.comprada = bool(dados.get("paninho_de_mesa_do_bar", false))
	VisorDaEsquina.comprada = bool(dados.get("visor_da_esquina", false))
	RodaDeQueijoDaAdega.comprada = bool(dados.get("roda_de_queijo_da_adega", false))
	CantilDoQuintal.comprada = bool(dados.get("cantil_do_quintal", false))
	RadinhoDoPonto.comprada = bool(dados.get("radinho_do_ponto", false))
	CopoDeRequeijaoDoBar.comprada = bool(dados.get("copo_de_requeijao_do_bar", false))
	PortaoDaEsquina.comprada = bool(dados.get("portao_da_esquina", false))
	RaloDaAdega.comprada = bool(dados.get("ralo_da_adega", false))
	GamelaDoQuintal.comprada = bool(dados.get("gamela_do_quintal", false))
	BandejaDoPonto.comprada = bool(dados.get("bandeja_do_ponto", false))
	VentiladorDoBar.comprada = bool(dados.get("ventilador_do_bar", false))
	PapelaoDaEsquina.comprada = bool(dados.get("papelao_da_esquina", false))
	ToneleDaAdega.comprada = bool(dados.get("tonele_da_adega", false))
	CarrinhoDeMaoDoQuintal.comprada = bool(dados.get("carrinho_de_mao_do_quintal", false))
	PandeiroDoPonto.comprada = bool(dados.get("pandeiro_do_ponto", false))
	LampadaDoBar.comprada = bool(dados.get("lampada_do_bar", false))
	TampoDaEsquina.comprada = bool(dados.get("tampo_da_esquina", false))
	PneuDaAdega.comprada = bool(dados.get("pneu_da_adega", false))
	RasteloDoQuintal.comprada = bool(dados.get("rastelo_do_quintal", false))
	CaixaDeLivrosDoPonto.comprada = bool(dados.get("caixa_de_livros_do_ponto", false))
	ChopeiraDoBar.comprada = bool(dados.get("chopeira_do_bar", false))
	BancaDeCocoDaEsquina.comprada = bool(dados.get("banca_de_coco_da_esquina", false))
	JarrinhaDoAdego.comprada = bool(dados.get("jarrinha_do_adego", false))
	CovaDaGalinhaDoQuintal.comprada = bool(dados.get("cova_da_galinha_do_quintal", false))
	EscadinhaDoPonto.comprada = bool(dados.get("escadinha_do_ponto", false))
	BandejaDeGeloDoBar.comprada = bool(dados.get("bandeja_de_gelo_do_bar", false))
	BancaDeAmendoimDaEsquina.comprada = bool(dados.get("banca_de_amendoim_da_esquina", false))
	PrensaDaAdega.comprada = bool(dados.get("prensa_da_adega", false))
	GamelaoDoQuintal.comprada = bool(dados.get("gamelao_do_quintal", false))
	BaldeDoPonto.comprada = bool(dados.get("balde_do_ponto", false))
	CestinhaDoBar.comprada = bool(dados.get("cestinha_do_bar", false))
	BancaDeBalaDaEsquina.comprada = bool(dados.get("banca_de_bala_da_esquina", false))
	AlambiqueDoAdego.comprada = bool(dados.get("alambique_do_adego", false))
	CestoDeLaranjaDoQuintal.comprada = bool(dados.get("cesto_de_laranja_do_quintal", false))
	BanquinhoDoPonto.comprada = bool(dados.get("banquinho_do_ponto", false))
	GarrafaDeVinhoDoBar.comprada = bool(dados.get("garrafa_de_vinho_do_bar", false))
	BancaDeVerduraDaEsquina.comprada = bool(dados.get("banca_de_verdura_da_esquina", false))
	MoitaoDaAdega.comprada = bool(dados.get("moitao_da_adega", false))
	BaldeDaLavaDoQuintal.comprada = bool(dados.get("balde_da_lava_do_quintal", false))
	JornaleiroDoPonto.comprada = bool(dados.get("jornaleiro_do_ponto", false))
	MartelinhoDoBar.comprada = bool(dados.get("martelinho_do_bar", false))
	BancaDePeixeFrescoDaEsquina.comprada = bool(dados.get("banca_de_peixe_fresco_da_esquina", false))
	BarbanteDaAdega.comprada = bool(dados.get("barbante_da_adega", false))
	CanteirinhoDoQuintal.comprada = bool(dados.get("canteirinho_do_quintal", false))
	CinzeiroDeParedeDoPonto.comprada = bool(dados.get("cinzeiro_de_parede_do_ponto", false))
	PortaGuardachuvaDoBar.comprada = bool(dados.get("porta_guardachuva_do_bar", false))
	HidrometroDaEsquina.comprada = bool(dados.get("hidrometro_da_esquina", false))
	TorneiraDaVarandaDoAdego.comprada = bool(dados.get("torneira_da_varanda_do_adego", false))
	CochoDasGalinhasDoQuintal.comprada = bool(dados.get("cocho_das_galinhas_do_quintal", false))
	TapeteDaEntradaDoPonto.comprada = bool(dados.get("tapete_da_entrada_do_ponto", false))
	CardapioDaLousaDoBar.comprada = bool(dados.get("cardapio_da_lousa_do_bar", false))
	ComedouroDosPombosDaEsquina.comprada = bool(dados.get("comedouro_dos_pombos_da_esquina", false))
	PipaDeTrabalhoDaAdega.comprada = bool(dados.get("pipa_de_trabalho_da_adega", false))
	CamaDaGalinhaDoQuintal.comprada = bool(dados.get("cama_da_galinha_do_quintal", false))
	PregoDaEsteiraDoPonto.comprada = bool(dados.get("prego_da_esteira_do_ponto", false))
	PortaToalhaDoBar.comprada = bool(dados.get("porta_toalha_do_bar", false))
	BaldeDeLaranjaDaEsquina.comprada = bool(dados.get("balde_de_laranja_da_esquina", false))
	BaciaDeLavarDoAdego.comprada = bool(dados.get("bacia_de_lavar_do_adego", false))
	GamelaoDeMilhoDoQuintal.comprada = bool(dados.get("gamelao_de_milho_do_quintal", false))
	ChapeuzinhoDoPonto.comprada = bool(dados.get("chapeuzinho_do_ponto", false))
	PaninhoDaBancadaDoBar.comprada = bool(dados.get("paninho_da_bancada_do_bar", false))
	NinhoDoPomboDaEsquina.comprada = bool(dados.get("ninho_do_pombo_da_esquina", false))
	CordaoDaVarandaDoAdego.comprada = bool(dados.get("cordao_da_varanda_do_adego", false))
	EnxadaDeLadoDoQuintal.comprada = bool(dados.get("enxada_de_lado_do_quintal", false))
	BancoDeJanelaDoPonto.comprada = bool(dados.get("banco_de_janela_do_ponto", false))
	PinguimDaCervejaDoBar.comprada = bool(dados.get("pinguim_da_cerveja_do_bar", false))
	BalancaDeMaoDaEsquina.comprada = bool(dados.get("balanca_de_mao_da_esquina", false))
	TampaDeEsmalteDoAdego.comprada = bool(dados.get("tampa_de_esmalte_do_adego", false))
	BrinquedoDeLataDoQuintal.comprada = bool(dados.get("brinquedo_de_lata_do_quintal", false))
	CordaoDePapelDoPonto.comprada = bool(dados.get("cordao_de_papel_do_ponto", false))
	RolhaDaGarrafaDoBar.comprada = bool(dados.get("rolha_da_garrafa_do_bar", false))
	CaixinhaDeFosforoDaEsquina.comprada = bool(dados.get("caixinha_de_fosforo_da_esquina", false))
	PaninhoDaMesaDoAdego.comprada = bool(dados.get("paninho_da_mesa_do_adego", false))
	EnxadinhaDeMaoDoQuintal.comprada = bool(dados.get("enxadinha_de_mao_do_quintal", false))
	PortinholaDoPonto.comprada = bool(dados.get("portinhola_do_ponto", false))
	CasquinhaDeAmendoimDoBar.comprada = bool(dados.get("casquinha_de_amendoim_do_bar", false))
	BaciaDasLaranjasDaEsquina.comprada = bool(dados.get("bacia_das_laranjas_da_esquina", false))
	TampaDoBarrilDoAdego.comprada = bool(dados.get("tampa_do_barril_do_adego", false))
	ColmeiazinhaDoQuintal.comprada = bool(dados.get("colmeiazinha_do_quintal", false))
	CaixinhaDeCorreioDoPonto.comprada = bool(dados.get("caixinha_de_correio_do_ponto", false))
	PetisqueiraDeMadeiraDoBar.comprada = bool(dados.get("petisqueira_de_madeira_do_bar", false))
	BaldeDosPeixesDaEsquina.comprada = bool(dados.get("balde_dos_peixes_da_esquina", false))
	TapetinhoDaPortaDoAdego.comprada = bool(dados.get("tapetinho_da_porta_do_adego", false))
	RegadorDeLataDoQuintal.comprada = bool(dados.get("regador_de_lata_do_quintal", false))
	LampiaoDaBancadaDoPonto.comprada = bool(dados.get("lampiao_da_bancada_do_ponto", false))
	PortaBirutaDoBar.comprada = bool(dados.get("porta_biruta_do_bar", false))
	TremDaBotijaDaEsquina.comprada = bool(dados.get("trem_da_botija_da_esquina", false))
	TapeteDaVarandaDoAdego.comprada = bool(dados.get("tapete_da_varanda_do_adego", false))
	EstacaDoJambeiroDoQuintal.comprada = bool(dados.get("estaca_do_jambeiro_do_quintal", false))
	BandejinhaDeTrocoDoPonto.comprada = bool(dados.get("bandejinha_de_troco_do_ponto", false))
	GarrafaDeCafeDoBar.comprada = bool(dados.get("garrafa_de_cafe_do_bar", false))
	BalcaoDosPeixesDaEsquina.comprada = bool(dados.get("balcao_dos_peixes_da_esquina", false))
	FunilDeLataDoAdego.comprada = bool(dados.get("funil_de_lata_do_adego", false))
	CanteirinhoDeFlorDoQuintal.comprada = bool(dados.get("canteirinho_de_flor_do_quintal", false))
	CampainhaDeCordaDoPonto.comprada = bool(dados.get("campainha_de_corda_do_ponto", false))
	QuadroDeCopaDoBar.comprada = bool(dados.get("quadro_de_copa_do_bar", false))
	PosteDoOnibusDaEsquina.comprada = bool(dados.get("poste_do_onibus_da_esquina", false))
	GarrafaoDoAdego.comprada = bool(dados.get("garrafao_do_adego", false))
	BancoDoVaralDoQuintal.comprada = bool(dados.get("banco_do_varal_do_quintal", false))
	TulipaDoOnibusDoPonto.comprada = bool(dados.get("tulipa_do_onibus_do_ponto", false))
	CestaDePaoDoBar.comprada = bool(dados.get("cesta_de_pao_do_bar", false))
	BancaDaCarrocaDaEsquina.comprada = bool(dados.get("banca_da_carroca_da_esquina", false))
	BarricaDoAdego.comprada = bool(dados.get("barrica_do_adego", false))
	BanquinhoDoJambeiroDoQuintal.comprada = bool(dados.get("banquinho_do_jambeiro_do_quintal", false))
	PlaquinhaDoOnibusDoPonto.comprada = bool(dados.get("plaquinha_do_onibus_do_ponto", false))
	TampaDaCervejaDoBar.comprada = bool(dados.get("tampa_da_cerveja_do_bar", false))
	LonaDaCarrocaDaEsquina.comprada = bool(dados.get("lona_da_carroca_da_esquina", false))
	PipaDeAguaDoAdego.comprada = bool(dados.get("pipa_de_agua_do_adego", false))
	GalhinhoDoJambeiroDoQuintal.comprada = bool(dados.get("galhinho_do_jambeiro_do_quintal", false))
	RabichoDoOnibusDoPonto.comprada = bool(dados.get("rabicho_do_onibus_do_ponto", false))
	CopoDoDoseDoBar.comprada = bool(dados.get("copo_do_dose_do_bar", false))
	AroDaCarrocaDaEsquina.comprada = bool(dados.get("aro_da_carroca_da_esquina", false))
	MoringaDoAdego.comprada = bool(dados.get("moringa_do_adego", false))
	BancoDoJambeiroDoQuintal.comprada = bool(dados.get("banco_do_jambeiro_do_quintal", false))
	BilheteDoOnibusDoPonto.comprada = bool(dados.get("bilhete_do_onibus_do_ponto", false))
	CaniveteDoBolsoDoBar.comprada = bool(dados.get("canivete_do_bolso_do_bar", false))
	ChapeuDePalhaDaEsquina.comprada = bool(dados.get("chapeu_de_palha_da_esquina", false))
	XicaraDePorcelanaDoAdego.comprada = bool(dados.get("xicara_de_porcelana_do_adego", false))
	SementeDaAboboraDoQuintal.comprada = bool(dados.get("semente_da_abobora_do_quintal", false))
	HorarioDaLousaDoPonto.comprada = bool(dados.get("horario_da_lousa_do_ponto", false))
	XaleDoBolsoDoBar.comprada = bool(dados.get("xale_do_bolso_do_bar", false))
	CestaDoFeiranteDaEsquina.comprada = bool(dados.get("cesta_do_feirante_da_esquina", false))
	CaixaDeUvaDoAdego.comprada = bool(dados.get("caixa_de_uva_do_adego", false))
	CarocoDoAbacateDoQuintal.comprada = bool(dados.get("caroco_do_abacate_do_quintal", false))
	BancoDeRuaDoPonto.comprada = bool(dados.get("banco_de_rua_do_ponto", false))
	PalitoDeFosforoDoBar.comprada = bool(dados.get("palito_de_fosforo_do_bar", false))
	PesinhoDaFilaDaEsquina.comprada = bool(dados.get("pesinho_da_fila_da_esquina", false))
	TravesseiroDaRedinhaDoAdego.comprada = bool(dados.get("travesseiro_da_redinha_do_adego", false))
	MudaDaMangaDoQuintal.comprada = bool(dados.get("muda_da_manga_do_quintal", false))
	TrocoDaGuichetaDoPonto.comprada = bool(dados.get("troco_da_guicheta_do_ponto", false))
	LousinhaDoBar.comprada = bool(dados.get("lousinha_do_bar", false))
	CordinhaDaFilaDaEsquina.comprada = bool(dados.get("cordinha_da_fila_da_esquina", false))
	PinguelaDoAdego.comprada = bool(dados.get("pinguela_do_adego", false))
	CovaDaCebolaDoQuintal.comprada = bool(dados.get("cova_da_cebola_do_quintal", false))
	GavetaDoTrocoDoPonto.comprada = bool(dados.get("gaveta_do_troco_do_ponto", false))
	EspetoDeChurrascoDoBar.comprada = bool(dados.get("espeto_de_churrasco_do_bar", false))
	FeiraDaManhaDaEsquina.comprada = bool(dados.get("feira_da_manha_da_esquina", false))
	LampiaoDoAdego.comprada = bool(dados.get("lampiao_do_adego", false))
	HortaDaSalsaDoQuintal.comprada = bool(dados.get("horta_da_salsa_do_quintal", false))
	LousaDoAvisoDoPonto.comprada = bool(dados.get("lousa_do_aviso_do_ponto", false))
	PratoDoDiaDoBar.comprada = bool(dados.get("prato_do_dia_do_bar", false))
	FeiraDoDomingoDaEsquina.comprada = bool(dados.get("feira_do_domingo_da_esquina", false))
	MoringaDeCafeDoAdego.comprada = bool(dados.get("moringa_de_cafe_do_adego", false))
	CovaDaCenouraDoQuintal.comprada = bool(dados.get("cova_da_cenoura_do_quintal", false))
	SinoDaGuichetaDoPonto.comprada = bool(dados.get("sino_da_guicheta_do_ponto", false))
	FrigideiraDoBar.comprada = bool(dados.get("frigideira_do_bar", false))
	BarracaDaFeiraDaEsquina.comprada = bool(dados.get("barraca_da_feira_da_esquina", false))
	BarrilDeAguaDoAdego.comprada = bool(dados.get("barril_de_agua_do_adego", false))
	CovaDaRuculaDoQuintal.comprada = bool(dados.get("cova_da_rucula_do_quintal", false))
	CaixaDoLivroDoPonto.comprada = bool(dados.get("caixa_do_livro_do_ponto", false))
	JarrinhaDeAguaDoBar.comprada = bool(dados.get("jarrinha_de_agua_do_bar", false))
	PesinhoDaFeiraDaEsquina.comprada = bool(dados.get("pesinho_da_feira_da_esquina", false))
	TampaDaMoringaDoAdego.comprada = bool(dados.get("tampa_da_moringa_do_adego", false))
	CovaDaBeterrabaDoQuintal.comprada = bool(dados.get("cova_da_beterraba_do_quintal", false))
	CadernoDaPassagemDoPonto.comprada = bool(dados.get("caderno_da_passagem_do_ponto", false))
	LousaDoPrecoDoBar.comprada = bool(dados.get("lousa_do_preco_do_bar", false))
	PesinhoDaFilaDoOnibusDaEsquina.comprada = bool(dados.get("pesinho_da_fila_do_onibus_da_esquina", false))
	TalhaDoAdego.comprada = bool(dados.get("talha_do_adego", false))
	CovaDoCoentroDoQuintal.comprada = bool(dados.get("cova_do_coentro_do_quintal", false))
	GavetaDaGuichetaDoPonto.comprada = bool(dados.get("gaveta_da_guicheta_do_ponto", false))
	PanoDePratoDoBar.comprada = bool(dados.get("pano_de_prato_do_bar", false))
	GamelaDasLaranjasDaEsquina.comprada = bool(dados.get("gamela_das_laranjas_da_esquina", false))
	BaldeDoGeloDoBar.comprada = bool(dados.get("balde_do_gelo_do_bar", false))
	CovaDoPimentaoDoQuintal.comprada = bool(dados.get("cova_do_pimentao_do_quintal", false))
	PlaquinhaDaLinhaDoPonto.comprada = bool(dados.get("plaquinha_da_linha_do_ponto", false))
	CanecoDoBar.comprada = bool(dados.get("caneco_do_bar", false))
	TampaDaGamelaDaEsquina.comprada = bool(dados.get("tampa_da_gamela_da_esquina", false))
	RodoDoPisoDoAdego.comprada = bool(dados.get("rodo_do_piso_do_adego", false))
	CovaDoAlfaceDoQuintal.comprada = bool(dados.get("cova_do_alface_do_quintal", false))
	BanquinhoDaGuichetaDoPonto.comprada = bool(dados.get("banquinho_da_guicheta_do_ponto", false))
	PaninhoDoBalcaoDoBar.comprada = bool(dados.get("paninho_do_balcao_do_bar", false))
	SacolaDaFeiraDaEsquina.comprada = bool(dados.get("sacola_da_feira_da_esquina", false))
	VaralzinhoDoAdego.comprada = bool(dados.get("varalzinho_do_adego", false))
	EstacaDoTomateDoQuintal.comprada = bool(dados.get("estaca_do_tomate_do_quintal", false))
	ToalhaDaMesaDoPonto.comprada = bool(dados.get("toalha_da_mesa_do_ponto", false))
	AventalDoBalcaoDoBar.comprada = bool(dados.get("avental_do_balcao_do_bar", false))
	BalancaDaBananaDaEsquina.comprada = bool(dados.get("balanca_da_banana_da_esquina", false))
	GarrafaTermicaNovaDoAdego.comprada = bool(dados.get("garrafa_termica_nova_do_adego", false))
	CovaDaCouveDoQuintal.comprada = bool(dados.get("cova_da_couve_do_quintal", false))
	CestinhaDaGuichetaDoPonto.comprada = bool(dados.get("cestinha_da_guicheta_do_ponto", false))
	CanecoDeEstanhoDoBar.comprada = bool(dados.get("caneco_de_estanho_do_bar", false))
	PratoDeBordaDaEsquina.comprada = bool(dados.get("prato_de_borda_da_esquina", false))
	TampaDaTermicaDoAdego.comprada = bool(dados.get("tampa_da_termica_do_adego", false))
	CovaDaCebolinhaDoQuintal.comprada = bool(dados.get("cova_da_cebolinha_do_quintal", false))
	CadernoDaViagemDoPonto.comprada = bool(dados.get("caderno_da_viagem_do_ponto", false))
	ConchaDoCaldoDoBar.comprada = bool(dados.get("concha_do_caldo_do_bar", false))
	BalancaDoQueijoDaEsquina.comprada = bool(dados.get("balanca_do_queijo_da_esquina", false))
	TampaDaTalhaDoAdego.comprada = bool(dados.get("tampa_da_talha_do_adego", false))
	CovaDaMastrucaDoQuintal.comprada = bool(dados.get("cova_da_mastruca_do_quintal", false))
	GavetaDaPortaDoPonto.comprada = bool(dados.get("gaveta_da_porta_do_ponto", false))
	XicaraDeCafeDoBar.comprada = bool(dados.get("xicara_de_cafe_do_bar", false))
	CestinhaDaFeiraDaEsquina.comprada = bool(dados.get("cestinha_da_feira_da_esquina", false))
	TampaDoBarrilDeAguaDoAdego.comprada = bool(dados.get("tampa_do_barril_de_agua_do_adego", false))
	CovaDaSalsinhaDoQuintal.comprada = bool(dados.get("cova_da_salsinha_do_quintal", false))
	BilheteDaLinhaDoPonto.comprada = bool(dados.get("bilhete_da_linha_do_ponto", false))
	PanelaDoFeijaoDoBar.comprada = bool(dados.get("panela_do_feijao_do_bar", false))
	TapeteDaBancaDaEsquina.comprada = bool(dados.get("tapete_da_banca_da_esquina", false))
	CuiaDoBarrilDoAdego.comprada = bool(dados.get("cuia_do_barril_do_adego", false))
	CovaDaAlmeiraoDoQuintal.comprada = bool(dados.get("cova_da_almeirao_do_quintal", false))
	LousinhaDoAvisoDoBar.comprada = bool(dados.get("lousinha_do_aviso_do_bar", false))
	BalancaDoMilhoDaEsquina.comprada = bool(dados.get("balanca_do_milho_da_esquina", false))
	TampaDaCuiaDoAdego.comprada = bool(dados.get("tampa_da_cuia_do_adego", false))
	CovaDaCebolaBrancaDoQuintal.comprada = bool(dados.get("cova_da_cebola_branca_do_quintal", false))
	CovaDaCouveFlorDoQuintal.comprada = bool(dados.get("cova_da_couve_flor_do_quintal", false))
	MoedaDaPassagemDoPonto.comprada = bool(dados.get("moeda_da_passagem_do_ponto", false))
	PalhinhaDaGeladaDoBar.comprada = bool(dados.get("palhinha_da_gelada_do_bar", false))
	BancadaDaFeiraDaEsquina.comprada = bool(dados.get("bancada_da_feira_da_esquina", false))
	PedraDoFiltroDoAdego.comprada = bool(dados.get("pedra_do_filtro_do_adego", false))
	CovaDaAboboraDoQuintal.comprada = bool(dados.get("cova_da_abobora_do_quintal", false))
	MochilaDaEsperaDoPonto.comprada = bool(dados.get("mochila_da_espera_do_ponto", false))
	PortaPalitoDoBar.comprada = bool(dados.get("porta_palito_do_bar", false))
	CestinhaDaBancaDaEsquina.comprada = bool(dados.get("cestinha_da_banca_da_esquina", false))
	TapeteDaPortaDoAdego.comprada = bool(dados.get("tapete_da_porta_do_adego", false))
	CovaDaRabaneteDoQuintal.comprada = bool(dados.get("cova_da_rabanete_do_quintal", false))
	EstanteDaRevistaDoPonto.comprada = bool(dados.get("estante_da_revista_do_ponto", false))
	BandejinhaDeAmendoimDoBar.comprada = bool(dados.get("bandejinha_de_amendoim_do_bar", false))
	CanoaDasFrutasDaEsquina.comprada = bool(dados.get("canoa_das_frutas_da_esquina", false))
	PaninhoDoFiltroDoAdego.comprada = bool(dados.get("paninho_do_filtro_do_adego", false))
	CovaDaErvilhaDoQuintal.comprada = bool(dados.get("cova_da_ervilha_do_quintal", false))
	MoedaDaDespedidaDoPonto.comprada = bool(dados.get("moeda_da_despedida_do_ponto", false))
	CasquinhaDeCajuDoBar.comprada = bool(dados.get("casquinha_de_caju_do_bar", false))
	RelogioDaFilaDaEsquina.comprada = bool(dados.get("relogio_da_fila_da_esquina", false))
	XicaraDoFiltroDoAdego.comprada = bool(dados.get("xicara_do_filtro_do_adego", false))
	CovaDaMostardaDoQuintal.comprada = bool(dados.get("cova_da_mostarda_do_quintal", false))
	BancoDaEsperaDoPonto.comprada = bool(dados.get("banco_da_espera_do_ponto", false))
	CopoDosDedosDoBar.comprada = bool(dados.get("copo_dos_dedos_do_bar", false))
	GamelaDasFrutasDaEsquina.comprada = bool(dados.get("gamela_das_frutas_da_esquina", false))
	TampaDoCoadorDoAdego.comprada = bool(dados.get("tampa_do_coador_do_adego", false))
	CovaDoChuchuDoQuintal.comprada = bool(dados.get("cova_do_chuchu_do_quintal", false))
	FolhetoDaLinhaDoPonto.comprada = bool(dados.get("folheto_da_linha_do_ponto", false))
	PortaDoseDoBar.comprada = bool(dados.get("porta_dose_do_bar", false))
	PregoDaBancaDaEsquina.comprada = bool(dados.get("prego_da_banca_da_esquina", false))
	JarraDoLeiteDoAdego.comprada = bool(dados.get("jarra_do_leite_do_adego", false))
	CovaDaPimentaDoQuintal.comprada = bool(dados.get("cova_da_pimenta_do_quintal", false))
	TapeteDaLinhaDoPonto.comprada = bool(dados.get("tapete_da_linha_do_ponto", false))
	CasquinhaDoBoloDoBar.comprada = bool(dados.get("casquinha_do_bolo_do_bar", false))
	BalcaoDaFrutaDaEsquina.comprada = bool(dados.get("balcao_da_fruta_da_esquina", false))
	PanoDaTalhaDoAdego.comprada = bool(dados.get("pano_da_talha_do_adego", false))
	CovaDaCanaDoQuintal.comprada = bool(dados.get("cova_da_cana_do_quintal", false))
	HorarioDaPortaDoPonto.comprada = bool(dados.get("horario_da_porta_do_ponto", false))
	PrateleiraDoDoseDoBar.comprada = bool(dados.get("prateleira_do_dose_do_bar", false))
	PaneiroDaEsquina.comprada = bool(dados.get("paneiro_da_esquina", false))
	FunilDoLeiteDoAdego.comprada = bool(dados.get("funil_do_leite_do_adego", false))
	CovaDaFavaDoQuintal.comprada = bool(dados.get("cova_da_fava_do_quintal", false))
	MapaDaLinhaDoPonto.comprada = bool(dados.get("mapa_da_linha_do_ponto", false))
	CumbucaDoCaldoDoBar.comprada = bool(dados.get("cumbuca_do_caldo_do_bar", false))
	TabuaDoQueijoDaEsquina.comprada = bool(dados.get("tabua_do_queijo_da_esquina", false))
	TapecariaDoBancoDoAdego.comprada = bool(dados.get("tapecaria_do_banco_do_adego", false))
	CovaDaBatataDoceDoQuintal.comprada = bool(dados.get("cova_da_batata_doce_do_quintal", false))
	TrocoDaVanDoPonto.comprada = bool(dados.get("troco_da_van_do_ponto", false))
	JarraDaGeladaDoBar.comprada = bool(dados.get("jarra_da_gelada_do_bar", false))
	CordinhaDaBancaDaEsquina.comprada = bool(dados.get("cordinha_da_banca_da_esquina", false))
	BaldeDaAguaDoAdego.comprada = bool(dados.get("balde_da_agua_do_adego", false))
	CovaDoTaiobaDoQuintal.comprada = bool(dados.get("cova_do_taioba_do_quintal", false))
	CadeiraDaMarcaDoPonto.comprada = bool(dados.get("cadeira_da_marca_do_ponto", false))
	PratinhoDoTiraGostoDoBar.comprada = bool(dados.get("pratinho_do_tira_gosto_do_bar", false))
	FeiraDaTardeDaEsquina.comprada = bool(dados.get("feira_da_tarde_da_esquina", false))
	TampaDoBaldeDoAdego.comprada = bool(dados.get("tampa_do_balde_do_adego", false))
	CovaDaSalsaDoQuintal.comprada = bool(dados.get("cova_da_salsa_do_quintal", false))
	LonaDaJanelaDoPonto.comprada = bool(dados.get("lona_da_janela_do_ponto", false))
	LataDoGeloDoBar.comprada = bool(dados.get("lata_do_gelo_do_bar", false))
	CaixinhaDaMoedaDaEsquina.comprada = bool(dados.get("caixinha_da_moeda_da_esquina", false))
	PaninhoDoBaldeDoAdego.comprada = bool(dados.get("paninho_do_balde_do_adego", false))
	CovaDaChicoriaDoQuintal.comprada = bool(dados.get("cova_da_chicoria_do_quintal", false))
	TamboreteDaMarcaDoPonto.comprada = bool(dados.get("tamborete_da_marca_do_ponto", false))
	TigelaDaSopaDoBar.comprada = bool(dados.get("tigela_da_sopa_do_bar", false))
	BarracaDaSobraDaEsquina.comprada = bool(dados.get("barraca_da_sobra_da_esquina", false))
	ColchaDoBancoDoAdego.comprada = bool(dados.get("colcha_do_banco_do_adego", false))
	CovaDaHortelaDoQuintal.comprada = bool(dados.get("cova_da_hortela_do_quintal", false))
	EsteiraDoAssentoDoPonto.comprada = bool(dados.get("esteira_do_assento_do_ponto", false))
	TampaDoCaldoDoBar.comprada = bool(dados.get("tampa_do_caldo_do_bar", false))
	JornalDaBancaDaEsquina.comprada = bool(dados.get("jornal_da_banca_da_esquina", false))
	CortinaDaPortaDoAdego.comprada = bool(dados.get("cortina_da_porta_do_adego", false))
	CovaDoBertalhaDoQuintal.comprada = bool(dados.get("cova_do_bertalha_do_quintal", false))
	ApitoDaLinhaDoPonto.comprada = bool(dados.get("apito_da_linha_do_ponto", false))
	ColherDoCaldoDoBar.comprada = bool(dados.get("colher_do_caldo_do_bar", false))
	ToldoDaFeiraDaEsquina.comprada = bool(dados.get("toldo_da_feira_da_esquina", false))
	ToalhaDoBancoDoAdego.comprada = bool(dados.get("toalha_do_banco_do_adego", false))
	CovaDaCouveManteigaDoQuintal.comprada = bool(dados.get("cova_da_couve_manteiga_do_quintal", false))
	LencolDoAssentoDoPonto.comprada = bool(dados.get("lencol_do_assento_do_ponto", false))
	GuardanapoDoCaldoDoBar.comprada = bool(dados.get("guardanapo_do_caldo_do_bar", false))
	CaixaDoJornalDaEsquina.comprada = bool(dados.get("caixa_do_jornal_da_esquina", false))
	PedraDaPortaDoAdego.comprada = bool(dados.get("pedra_da_porta_do_adego", false))
	CovaDaMandiocaDoQuintal.comprada = bool(dados.get("cova_da_mandioca_do_quintal", false))
	SacolinhaDoMarmitexDoPonto.comprada = bool(dados.get("sacolinha_do_marmitex_do_ponto", false))
	PiresDoPaoDeQueijoDoBar.comprada = bool(dados.get("pires_do_pao_de_queijo_do_bar", false))
	TabuaDaFrutaDaEsquina.comprada = bool(dados.get("tabua_da_fruta_da_esquina", false))
	EsteiraDoBancoDoAdego.comprada = bool(dados.get("esteira_do_banco_do_adego", false))
	CovaDaBatataBaroaDoQuintal.comprada = bool(dados.get("cova_da_batata_baroa_do_quintal", false))
	ListaDoRecadoDoPonto.comprada = bool(dados.get("lista_do_recado_do_ponto", false))
	CestoDoPaoDoBar.comprada = bool(dados.get("cesto_do_pao_do_bar", false))
	CordinhaDoToldoDaEsquina.comprada = bool(dados.get("cordinha_do_toldo_da_esquina", false))
	CortinaDaJanelaDoAdego.comprada = bool(dados.get("cortina_da_janela_do_adego", false))
	CovaDoMilhoVerdeDoQuintal.comprada = bool(dados.get("cova_do_milho_verde_do_quintal", false))
	BilheteDaSorteDoPonto.comprada = bool(dados.get("bilhete_da_sorte_do_ponto", false))
	TalherDoPaoDeQueijoDoBar.comprada = bool(dados.get("talher_do_pao_de_queijo_do_bar", false))
	BalancaDaFrutaDaEsquina.comprada = bool(dados.get("balanca_da_fruta_da_esquina", false))
	TapeteDoBancoDoAdego.comprada = bool(dados.get("tapete_do_banco_do_adego", false))
	CovaDaAboboraCabacaDoQuintal.comprada = bool(dados.get("cova_da_abobora_cabaca_do_quintal", false))
	LancheDaMetadeDoPonto.comprada = bool(dados.get("lanche_da_metade_do_ponto", false))
	PortaTalherDoBar.comprada = bool(dados.get("porta_talher_do_bar", false))
	LonaDaBarracaDaEsquina.comprada = bool(dados.get("lona_da_barraca_da_esquina", false))
	ToalhaDaVarandaDoAdego.comprada = bool(dados.get("toalha_da_varanda_do_adego", false))
	CovaDoFeijaoVerdeDoQuintal.comprada = bool(dados.get("cova_do_feijao_verde_do_quintal", false))
	GarrafaDaAguaDoPonto.comprada = bool(dados.get("garrafa_da_agua_do_ponto", false))
	PeneiraDoPaoDeQueijoDoBar.comprada = bool(dados.get("peneira_do_pao_de_queijo_do_bar", false))
	SacolaDaFrutaDaEsquina.comprada = bool(dados.get("sacola_da_fruta_da_esquina", false))
	CortinaDaVarandaDoAdego.comprada = bool(dados.get("cortina_da_varanda_do_adego", false))
	CovaDaCebolaRoxaDoQuintal.comprada = bool(dados.get("cova_da_cebola_roxa_do_quintal", false))
	GarrafinhaDoColegaDoPonto.comprada = bool(dados.get("garrafinha_do_colega_do_ponto", false))
	GarrafaDoLeiteDoBar.comprada = bool(dados.get("garrafa_do_leite_do_bar", false))
	CordaDaBarracaDaEsquina.comprada = bool(dados.get("corda_da_barraca_da_esquina", false))
	FunilDaAguaDoAdego.comprada = bool(dados.get("funil_da_agua_do_adego", false))
	CovaDaBatataNovaDoQuintal.comprada = bool(dados.get("cova_da_batata_nova_do_quintal", false))
	BoneDoCobradorDoPonto.comprada = bool(dados.get("bone_do_cobrador_do_ponto", false))
	CumbucaDoArrozDoBar.comprada = bool(dados.get("cumbuca_do_arroz_do_bar", false))
	CestoDaLaranjaDaEsquina.comprada = bool(dados.get("cesto_da_laranja_da_esquina", false))
	PortaDaTalhaDoAdego.comprada = bool(dados.get("porta_da_talha_do_adego", false))
	CovaDaCenouraRoxaDoQuintal.comprada = bool(dados.get("cova_da_cenoura_roxa_do_quintal", false))
	ChaveDaVanDoPonto.comprada = bool(dados.get("chave_da_van_do_ponto", false))
	AssadeiraDoBoloDoBar.comprada = bool(dados.get("assadeira_do_bolo_do_bar", false))
	LousaDaMangaDaEsquina.comprada = bool(dados.get("lousa_da_manga_da_esquina", false))
	ColchaDaCadeiraDoAdego.comprada = bool(dados.get("colcha_da_cadeira_do_adego", false))
	CovaDaRuculaRasteiraDoQuintal.comprada = bool(dados.get("cova_da_rucula_rasteira_do_quintal", false))
	MochilaDoLancheDoPonto.comprada = bool(dados.get("mochila_do_lanche_do_ponto", false))
	TabuaDoArrozDoBar.comprada = bool(dados.get("tabua_do_arroz_do_bar", false))
	GamelaDaLaranjaDaEsquina.comprada = bool(dados.get("gamela_da_laranja_da_esquina", false))
	ToalhaDaTalhaDoAdego.comprada = bool(dados.get("toalha_da_talha_do_adego", false))
	CovaDaErvilhaNovaDoQuintal.comprada = bool(dados.get("cova_da_ervilha_nova_do_quintal", false))
	CintoDaTrocaDoPonto.comprada = bool(dados.get("cinto_da_troca_do_ponto", false))
	PratinhoDoBoloDoBar.comprada = bool(dados.get("pratinho_do_bolo_do_bar", false))
	CordaDaMangaDaEsquina.comprada = bool(dados.get("corda_da_manga_da_esquina", false))
	TapeteDaCadeiraDoAdego.comprada = bool(dados.get("tapete_da_cadeira_do_adego", false))
	CovaDaSerralhaNovaDoQuintal.comprada = bool(dados.get("cova_da_serralha_nova_do_quintal", false))
	GarrafaDoSucoDoPonto.comprada = bool(dados.get("garrafa_do_suco_do_ponto", false))
	ColherDoArrozDoBar.comprada = bool(dados.get("colher_do_arroz_do_bar", false))
	JarraDaLaranjaDaEsquina.comprada = bool(dados.get("jarra_da_laranja_da_esquina", false))
	TapeteDaTalhaDoAdego.comprada = bool(dados.get("tapete_da_talha_do_adego", false))
	CovaDaChicoriaNovaDoQuintal.comprada = bool(dados.get("cova_da_chicoria_nova_do_quintal", false))
	LancheDaMaeDoPonto.comprada = bool(dados.get("lanche_da_mae_do_ponto", false))
	TampaDaTabuaDoBar.comprada = bool(dados.get("tampa_da_tabua_do_bar", false))
	PapelDaMangaDaEsquina.comprada = bool(dados.get("papel_da_manga_da_esquina", false))
	CortinaDaCadeiraDoAdego.comprada = bool(dados.get("cortina_da_cadeira_do_adego", false))
	CovaDaAlfaceNovaDoQuintal.comprada = bool(dados.get("cova_da_alface_nova_do_quintal", false))
	SacolaDaCompraDoPonto.comprada = bool(dados.get("sacola_da_compra_do_ponto", false))
	TigelaDoArrozDoBar.comprada = bool(dados.get("tigela_do_arroz_do_bar", false))
	CaixoteDaLaranjaDaEsquina.comprada = bool(dados.get("caixote_da_laranja_da_esquina", false))
	BandejaDoDoseDoAdego.comprada = bool(dados.get("bandeja_do_dose_do_adego", false))
	CovaDaAcelgaDoQuintal.comprada = bool(dados.get("cova_da_acelga_do_quintal", false))
	CartazDaLinhaDoPonto.comprada = bool(dados.get("cartaz_da_linha_do_ponto", false))
	TampaDaGeladaDoBar.comprada = bool(dados.get("tampa_da_gelada_do_bar", false))
	PencadaDaBananaDaEsquina.comprada = bool(dados.get("pencada_da_banana_da_esquina", false))
	CopoDoDoseDoAdego.comprada = bool(dados.get("copo_do_dose_do_adego", false))
	CovaDaBeterrabaNovaDoQuintal.comprada = bool(dados.get("cova_da_beterraba_nova_do_quintal", false))
	CarteiraDoPassageiroDoPonto.comprada = bool(dados.get("carteira_do_passageiro_do_ponto", false))
	TigelaDoFeijaoDoBar.comprada = bool(dados.get("tigela_do_feijao_do_bar", false))
	CaixoteDaMacaDaEsquina.comprada = bool(dados.get("caixote_da_maca_da_esquina", false))
	ToalhaDoDoseDoAdego.comprada = bool(dados.get("toalha_do_dose_do_adego", false))
	CovaDaRabaneteNovaDoQuintal.comprada = bool(dados.get("cova_da_rabanete_nova_do_quintal", false))
	TrocoDaPassagemDoPonto.comprada = bool(dados.get("troco_da_passagem_do_ponto", false))
	ColherDoFeijaoDoBar.comprada = bool(dados.get("colher_do_feijao_do_bar", false))
	PesoDaBalancaDaEsquina.comprada = bool(dados.get("peso_da_balanca_da_esquina", false))
	RolhaDaTalhaDoAdego.comprada = bool(dados.get("rolha_da_talha_do_adego", false))
	CovaDaCebolaNovaDoQuintal.comprada = bool(dados.get("cova_da_cebola_nova_do_quintal", false))
	ChapeuDaFilaDoPonto.comprada = bool(dados.get("chapeu_da_fila_do_ponto", false))
	TampaDoFeijaoDoBar.comprada = bool(dados.get("tampa_do_feijao_do_bar", false))
	CaixoteDaUvaDaEsquina.comprada = bool(dados.get("caixote_da_uva_da_esquina", false))
	PaninhoDaTalhaDoAdego.comprada = bool(dados.get("paninho_da_talha_do_adego", false))
	CovaDaCenouraNovaDoQuintal.comprada = bool(dados.get("cova_da_cenoura_nova_do_quintal", false))
	BotaoDaPassagemDoPonto.comprada = bool(dados.get("botao_da_passagem_do_ponto", false))
	GuardanapoDoArrozDoBar.comprada = bool(dados.get("guardanapo_do_arroz_do_bar", false))
	PrateleiraDaFrutaDaEsquina.comprada = bool(dados.get("prateleira_da_fruta_da_esquina", false))
	CordinhaDoDoseDoAdego.comprada = bool(dados.get("cordinha_do_dose_do_adego", false))
	CovaDaCouveNovaDoQuintal.comprada = bool(dados.get("cova_da_couve_nova_do_quintal", false))
	LuvaDoCobradorDoPonto.comprada = bool(dados.get("luva_do_cobrador_do_ponto", false))
	EspetinhoDoCaldoDoBar.comprada = bool(dados.get("espetinho_do_caldo_do_bar", false))
	CaixoteDaMangaDaEsquina.comprada = bool(dados.get("caixote_da_manga_da_esquina", false))
	FunilDaTalhaDoAdego.comprada = bool(dados.get("funil_da_talha_do_adego", false))
	CovaDaSalsinhaNovaDoQuintal.comprada = bool(dados.get("cova_da_salsinha_nova_do_quintal", false))
	ApitoDoMotoristaDoPonto.comprada = bool(dados.get("apito_do_motorista_do_ponto", false))
	PortinhaDoDoseDoBar.comprada = bool(dados.get("portinha_do_dose_do_bar", false))
	CestaDaUvaDaEsquina.comprada = bool(dados.get("cesta_da_uva_da_esquina", false))
	XicaraDaTalhaDoAdego.comprada = bool(dados.get("xicara_da_talha_do_adego", false))
	CovaDoPepinoDoQuintal.comprada = bool(dados.get("cova_do_pepino_do_quintal", false))
	CintoDoPassageiroDoPonto.comprada = bool(dados.get("cinto_do_passageiro_do_ponto", false))
	CumbucaDoFeijaoDoBar.comprada = bool(dados.get("cumbuca_do_feijao_do_bar", false))
	CaixoteDoAbacateDaEsquina.comprada = bool(dados.get("caixote_do_abacate_da_esquina", false))
	PaninhoDoDoseDoAdego.comprada = bool(dados.get("paninho_do_dose_do_adego", false))
	CovaDaMandiocaNovaDoQuintal.comprada = bool(dados.get("cova_da_mandioca_nova_do_quintal", false))
	HorarioDaGuichetaDoPonto.comprada = bool(dados.get("horario_da_guicheta_do_ponto", false))
	TabuaDoCaldoDoBar.comprada = bool(dados.get("tabua_do_caldo_do_bar", false))
	PratoDaBananaDaEsquina.comprada = bool(dados.get("prato_da_banana_da_esquina", false))
	ColchaDoDoseDoAdego.comprada = bool(dados.get("colcha_do_dose_do_adego", false))
	CovaDaAboboraNovaDoQuintal.comprada = bool(dados.get("cova_da_abobora_nova_do_quintal", false))
	ChaveiroDaLinhaDoPonto.comprada = bool(dados.get("chaveiro_da_linha_do_ponto", false))
	TigelaDoPaoDoBar.comprada = bool(dados.get("tigela_do_pao_do_bar", false))
	CaixoteDoMamaoDaEsquina.comprada = bool(dados.get("caixote_do_mamao_da_esquina", false))
	RolhaDoDoseDoAdego.comprada = bool(dados.get("rolha_do_dose_do_adego", false))
	CovaDaPimentaNovaDoQuintal.comprada = bool(dados.get("cova_da_pimenta_nova_do_quintal", false))
	LousaDaGuichetaDoPonto.comprada = bool(dados.get("lousa_da_guicheta_do_ponto", false))
	CopoDoCaldoDoBar.comprada = bool(dados.get("copo_do_caldo_do_bar", false))
	BancadaDaFrutaDaEsquina.comprada = bool(dados.get("bancada_da_fruta_da_esquina", false))
	ToalhaDaCadeiraDoAdego.comprada = bool(dados.get("toalha_da_cadeira_do_adego", false))
	CovaDaFavaNovaDoQuintal.comprada = bool(dados.get("cova_da_fava_nova_do_quintal", false))
	PocheteDoCobradorDoPonto.comprada = bool(dados.get("pochete_do_cobrador_do_ponto", false))
	TigelaDoCaldoDoBar.comprada = bool(dados.get("tigela_do_caldo_do_bar", false))
	CaixoteDaCarambolaDaEsquina.comprada = bool(dados.get("caixote_da_carambola_da_esquina", false))
	CortinaDoDoseDoAdego.comprada = bool(dados.get("cortina_do_dose_do_adego", false))
	CovaDaRuculaNovaDoQuintal.comprada = bool(dados.get("cova_da_rucula_nova_do_quintal", false))
	AssentoDaLinhaDoPonto.comprada = bool(dados.get("assento_da_linha_do_ponto", false))
	GuardanapoDoDoseDoBar.comprada = bool(dados.get("guardanapo_do_dose_do_bar", false))
	PesoDoToldoDaEsquina.comprada = bool(dados.get("peso_do_toldo_da_esquina", false))
	PratinhoDoDoseDoAdego.comprada = bool(dados.get("pratinho_do_dose_do_adego", false))
	CovaDaSerralhaDoQuintal.comprada = bool(dados.get("cova_da_serralha_do_quintal", false))
	BanquetaDaEsperaDoPonto.comprada = bool(dados.get("banqueta_da_espera_do_ponto", false))
	TampaDoArrozDoBar.comprada = bool(dados.get("tampa_do_arroz_do_bar", false))
	CaixoteDaBergamotaDaEsquina.comprada = bool(dados.get("caixote_da_bergamota_da_esquina", false))
	FunilDoDoseDoAdego.comprada = bool(dados.get("funil_do_dose_do_adego", false))
	CovaDaMastrucaNovaDoQuintal.comprada = bool(dados.get("cova_da_mastruca_nova_do_quintal", false))
	MoedaDoCobradorDoPonto.comprada = bool(dados.get("moeda_do_cobrador_do_ponto", false))
	BandejinhaDoTiraGostoDoBar.comprada = bool(dados.get("bandejinha_do_tira_gosto_do_bar", false))
	CestaDoAbacateDaEsquina.comprada = bool(dados.get("cesta_do_abacate_da_esquina", false))
	ToalhaDoBarrilDoAdego.comprada = bool(dados.get("toalha_do_barril_do_adego", false))
	CovaDoCoentroNovoDoQuintal.comprada = bool(dados.get("cova_do_coentro_novo_do_quintal", false))
	TapetinhoDoBancoDoPonto.comprada = bool(dados.get("tapetinho_do_banco_do_ponto", false))
	TigelaDoTiraGostoDoBar.comprada = bool(dados.get("tigela_do_tira_gosto_do_bar", false))
	CaixoteDaJabuticabaDaEsquina.comprada = bool(dados.get("caixote_da_jabuticaba_da_esquina", false))
	PaninhoDoBarrilDoAdego.comprada = bool(dados.get("paninho_do_barril_do_adego", false))
	CovaDaMostardaNovaDoQuintal.comprada = bool(dados.get("cova_da_mostarda_nova_do_quintal", false))
	ChaveDoOnibusDoPonto.comprada = bool(dados.get("chave_do_onibus_do_ponto", false))
	PratoDoCaldoDoBar.comprada = bool(dados.get("prato_do_caldo_do_bar", false))
	BandejinhaDaBananaDaEsquina.comprada = bool(dados.get("bandejinha_da_banana_da_esquina", false))
	CumbucaDoDoseDoAdego.comprada = bool(dados.get("cumbuca_do_dose_do_adego", false))
	CovaDaHortelaNovaDoQuintal.comprada = bool(dados.get("cova_da_hortela_nova_do_quintal", false))
	ClipeDoDinheiroDoPonto.comprada = bool(dados.get("clipe_do_dinheiro_do_ponto", false))
	TampaDoTiraGostoDoBar.comprada = bool(dados.get("tampa_do_tira_gosto_do_bar", false))
	CaixoteDoPessegoDaEsquina.comprada = bool(dados.get("caixote_do_pessego_da_esquina", false))
	TampaDoDoseDoAdego.comprada = bool(dados.get("tampa_do_dose_do_adego", false))
	CovaDaBatataDoceNovaDoQuintal.comprada = bool(dados.get("cova_da_batata_doce_nova_do_quintal", false))
	PedacinhoDoBancoDoPonto.comprada = bool(dados.get("pedacinho_do_banco_do_ponto", false))
	ColherDoTiraGostoDoBar.comprada = bool(dados.get("colher_do_tira_gosto_do_bar", false))
	CestaDaBergamotaDaEsquina.comprada = bool(dados.get("cesta_da_bergamota_da_esquina", false))
	RolhaDoBarrilDoAdego.comprada = bool(dados.get("rolha_do_barril_do_adego", false))
	CovaDoNaboDoQuintal.comprada = bool(dados.get("cova_do_nabo_do_quintal", false))
	GarrafinhaDaSedeDoPonto.comprada = bool(dados.get("garrafinha_da_sede_do_ponto", false))
	CumbucaDoTiraGostoDoBar.comprada = bool(dados.get("cumbuca_do_tira_gosto_do_bar", false))
	CaixoteDaJacaDaEsquina.comprada = bool(dados.get("caixote_da_jaca_da_esquina", false))
	PaninhoDoGarrafaoDoAdego.comprada = bool(dados.get("paninho_do_garrafao_do_adego", false))
	CovaDaAlmeiraoNovaDoQuintal.comprada = bool(dados.get("cova_da_almeirao_nova_do_quintal", false))
	CarrinhoDeLancheDoPonto.comprada = bool(dados.get("carrinho_de_lanche_do_ponto", false))
	PortinhaDoCaldoDoBar.comprada = bool(dados.get("portinha_do_caldo_do_bar", false))
	PratoDaCarambolaDaEsquina.comprada = bool(dados.get("prato_da_carambola_da_esquina", false))
	FunilDoBarrilDoAdego.comprada = bool(dados.get("funil_do_barril_do_adego", false))
	CovaDaAcelgaNovaDoQuintal.comprada = bool(dados.get("cova_da_acelga_nova_do_quintal", false))
	ApitoDaGuichetaDoPonto.comprada = bool(dados.get("apito_da_guicheta_do_ponto", false))
	TigelaDoDiaDoBar.comprada = bool(dados.get("tigela_do_dia_do_bar", false))
	CaixoteDaPeraDaEsquina.comprada = bool(dados.get("caixote_da_pera_da_esquina", false))
	CortinaDaTalhaDoAdego.comprada = bool(dados.get("cortina_da_talha_do_adego", false))
	CovaDoRabaneteRoxoDoQuintal.comprada = bool(dados.get("cova_do_rabanete_roxo_do_quintal", false))
	BanquinhoDaJanelaDoPonto.comprada = bool(dados.get("banquinho_da_janela_do_ponto", false))
	EspetoDoCaldoDoBar.comprada = bool(dados.get("espeto_do_caldo_do_bar", false))
	CestaDaFrutaDaEsquina.comprada = bool(dados.get("cesta_da_fruta_da_esquina", false))
	TampaDoGarrafaoDoAdego.comprada = bool(dados.get("tampa_do_garrafao_do_adego", false))
	CovaDoPimentaoNovoDoQuintal.comprada = bool(dados.get("cova_do_pimentao_novo_do_quintal", false))
	CaixinhaDoBilheteDoPonto.comprada = bool(dados.get("caixinha_do_bilhete_do_ponto", false))
	CumbucaDoDiaDoBar.comprada = bool(dados.get("cumbuca_do_dia_do_bar", false))
	CaixoteDoAbacaxiDaEsquina.comprada = bool(dados.get("caixote_do_abacaxi_da_esquina", false))
	PaninhoDoBarrilNovoDoAdego.comprada = bool(dados.get("paninho_do_barril_novo_do_adego", false))
	CovaDaMandiocaRoxaDoQuintal.comprada = bool(dados.get("cova_da_mandioca_roxa_do_quintal", false))
	MoedaDaGuichetaDoPonto.comprada = bool(dados.get("moeda_da_guicheta_do_ponto", false))
	TampaDoDiaDoBar.comprada = bool(dados.get("tampa_do_dia_do_bar", false))
	BandejinhaDaMangaDaEsquina.comprada = bool(dados.get("bandejinha_da_manga_da_esquina", false))
	RolhaDoGarrafaoDoAdego.comprada = bool(dados.get("rolha_do_garrafao_do_adego", false))
	CovaDaAlfaceRoxaDoQuintal.comprada = bool(dados.get("cova_da_alface_roxa_do_quintal", false))
	GavetaDoBilheteDoPonto.comprada = bool(dados.get("gaveta_do_bilhete_do_ponto", false))
	ColherDoDiaDoBar.comprada = bool(dados.get("colher_do_dia_do_bar", false))
	CaixoteDoFigoDaEsquina.comprada = bool(dados.get("caixote_do_figo_da_esquina", false))
	CortinaDoBarrilDoAdego.comprada = bool(dados.get("cortina_do_barril_do_adego", false))
	CovaDaErvilhaRoxaDoQuintal.comprada = bool(dados.get("cova_da_ervilha_roxa_do_quintal", false))
	BanquetaDaGuichetaDoPonto.comprada = bool(dados.get("banqueta_da_guicheta_do_ponto", false))
	PortinhaDoTiraGostoDoBar.comprada = bool(dados.get("portinha_do_tira_gosto_do_bar", false))
	CestaDaMangaDaEsquina.comprada = bool(dados.get("cesta_da_manga_da_esquina", false))
	FunilDoGarrafaoDoAdego.comprada = bool(dados.get("funil_do_garrafao_do_adego", false))
	CovaDaSerralhaRoxaDoQuintal.comprada = bool(dados.get("cova_da_serralha_roxa_do_quintal", false))
	LixeiraDaGuichetaDoPonto.comprada = bool(dados.get("lixeira_da_guicheta_do_ponto", false))
	PeneiraDoCaldoDoBar.comprada = bool(dados.get("peneira_do_caldo_do_bar", false))
	CestoDoFigoDaEsquina.comprada = bool(dados.get("cesto_do_figo_da_esquina", false))
	BicaDoBarrilDoAdego.comprada = bool(dados.get("bica_do_barril_do_adego", false))
	CovaDaTaiobaDoQuintal.comprada = bool(dados.get("cova_da_taioba_do_quintal", false))
	TravaDaGavetaDoPonto.comprada = bool(dados.get("trava_da_gaveta_do_ponto", false))
	SuporteDoDoseDoBar.comprada = bool(dados.get("suporte_do_dose_do_bar", false))
	PesoDaToalhaDaEsquina.comprada = bool(dados.get("peso_da_toalha_da_esquina", false))
	AlcaDaCuiaDoAdego.comprada = bool(dados.get("alca_da_cuia_do_adego", false))
	CovaDaBeldroegaDoQuintal.comprada = bool(dados.get("cova_da_beldroega_do_quintal", false))
	PortaDaGuichetaDoPonto.comprada = bool(dados.get("porta_da_guicheta_do_ponto", false))
	PoteDoCaldoDoBar.comprada = bool(dados.get("pote_do_caldo_do_bar", false))
	MesaDoFigoDaEsquina.comprada = bool(dados.get("mesa_do_figo_da_esquina", false))
	EtiquetaDoBarrilDoAdego.comprada = bool(dados.get("etiqueta_do_barril_do_adego", false))
	CovaDoMaxixeDoQuintal.comprada = bool(dados.get("cova_do_maxixe_do_quintal", false))
	CopoDaGuichetaDoPonto.comprada = bool(dados.get("copo_da_guicheta_do_ponto", false))
	PiresDoCaldoDoBar.comprada = bool(dados.get("pires_do_caldo_do_bar", false))
	PapelDoFigoDaEsquina.comprada = bool(dados.get("papel_do_figo_da_esquina", false))
	RolinhoDaCuiaDoAdego.comprada = bool(dados.get("rolinho_da_cuia_do_adego", false))
	CovaDaPupunhaDoQuintal.comprada = bool(dados.get("cova_da_pupunha_do_quintal", false))
	AntenaDaGuichetaDoPonto.comprada = bool(dados.get("antena_da_guicheta_do_ponto", false))
	ColherinhoDoCaldoDoBar.comprada = bool(dados.get("colherinho_do_caldo_do_bar", false))
	PratinhoDoFigoDaEsquina.comprada = bool(dados.get("pratinho_do_figo_da_esquina", false))
	BoquilhaDoBarrilDoAdego.comprada = bool(dados.get("boquilha_do_barril_do_adego", false))
	CovaDoTamarindoDoQuintal.comprada = bool(dados.get("cova_do_tamarindo_do_quintal", false))
	EscaninhoDaGuichetaDoPonto.comprada = bool(dados.get("escaninho_da_guicheta_do_ponto", false))
	TigelinhaDoCaldoDoBar.comprada = bool(dados.get("tigelinha_do_caldo_do_bar", false))
	FeirinhaDoFigoDaEsquina.comprada = bool(dados.get("feirinha_do_figo_da_esquina", false))
	AroDoBarrilDoAdego.comprada = bool(dados.get("aro_do_barril_do_adego", false))
	CovaDaJacaNovaDoQuintal.comprada = bool(dados.get("cova_da_jaca_nova_do_quintal", false))
	CoberturaDaGuichetaDoPonto.comprada = bool(dados.get("cobertura_da_guicheta_do_ponto", false))
	CanelinhaDoCaldoDoBar.comprada = bool(dados.get("canelinha_do_caldo_do_bar", false))
	BandejaDoFigoDaEsquina.comprada = bool(dados.get("bandeja_do_figo_da_esquina", false))
	PapelaoDoBarrilDoAdego.comprada = bool(dados.get("papelao_do_barril_do_adego", false))
	CovaDaGraviolaDoQuintal.comprada = bool(dados.get("cova_da_graviola_do_quintal", false))
	AbridorDaGuichetaDoPonto.comprada = bool(dados.get("abridor_da_guicheta_do_ponto", false))
	PanelinhaDoCaldoDoBar.comprada = bool(dados.get("panelinha_do_caldo_do_bar", false))
	GanchoDoFigoDaEsquina.comprada = bool(dados.get("gancho_do_figo_da_esquina", false))
	TorneirinhaDoBarrilDoAdego.comprada = bool(dados.get("torneirinha_do_barril_do_adego", false))
	CovaDoCaquiDoQuintal.comprada = bool(dados.get("cova_do_caqui_do_quintal", false))
	VaraDaGuichetaDoPonto.comprada = bool(dados.get("vara_da_guicheta_do_ponto", false))
	MolhoDoCaldoDoBar.comprada = bool(dados.get("molho_do_caldo_do_bar", false))
	CumbuquinhaDoFigoDaEsquina.comprada = bool(dados.get("cumbuquinha_do_figo_da_esquina", false))
	TampinhaDoBarrilDoAdego.comprada = bool(dados.get("tampinha_do_barril_do_adego", false))
	CovaDaAmeixaDoQuintal.comprada = bool(dados.get("cova_da_ameixa_do_quintal", false))
	MolduraDaGuichetaDoPonto.comprada = bool(dados.get("moldura_da_guicheta_do_ponto", false))
	PratinhoDoCaldoDoBar.comprada = bool(dados.get("pratinho_do_caldo_do_bar", false))
	VaralzinhoDoFigoDaEsquina.comprada = bool(dados.get("varalzinho_do_figo_da_esquina", false))
	MesaDoBarrilDoAdego.comprada = bool(dados.get("mesa_do_barril_do_adego", false))
	CovaDaPitangaDoQuintal.comprada = bool(dados.get("cova_da_pitanga_do_quintal", false))
	JarraDaGuichetaDoPonto.comprada = bool(dados.get("jarra_da_guicheta_do_ponto", false))
	CebolinhaDoCaldoDoBar.comprada = bool(dados.get("cebolinha_do_caldo_do_bar", false))
	CestinhaDoFigoDaEsquina.comprada = bool(dados.get("cestinha_do_figo_da_esquina", false))
	BanquetaDoBarrilDoAdego.comprada = bool(dados.get("banqueta_do_barril_do_adego", false))
	CovaDaGoiabaDoQuintal.comprada = bool(dados.get("cova_da_goiaba_do_quintal", false))
	VentiladorDaGuichetaDoPonto.comprada = bool(dados.get("ventilador_da_guicheta_do_ponto", false))
	PimentinhaDoCaldoDoBar.comprada = bool(dados.get("pimentinha_do_caldo_do_bar", false))
	GamelaDoFigoDaEsquina.comprada = bool(dados.get("gamela_do_figo_da_esquina", false))
	PoncheiraDoBarrilDoAdego.comprada = bool(dados.get("poncheira_do_barril_do_adego", false))
	CovaDaFramboesaDoQuintal.comprada = bool(dados.get("cova_da_framboesa_do_quintal", false))
	RefletorDaGuichetaDoPonto.comprada = bool(dados.get("refletor_da_guicheta_do_ponto", false))
	AlhoDoCaldoDoBar.comprada = bool(dados.get("alho_do_caldo_do_bar", false))
	TabuinhaDoFigoDaEsquina.comprada = bool(dados.get("tabuinha_do_figo_da_esquina", false))
	CubaDoBarrilDoAdego.comprada = bool(dados.get("cuba_do_barril_do_adego", false))
	CovaDaAmoraDoQuintal.comprada = bool(dados.get("cova_da_amora_do_quintal", false))
	QuadradinhoDaGuichetaDoPonto.comprada = bool(dados.get("quadradinho_da_guicheta_do_ponto", false))
	LouroDoCaldoDoBar.comprada = bool(dados.get("louro_do_caldo_do_bar", false))
	ToalhinhaDoFigoDaEsquina.comprada = bool(dados.get("toalhinha_do_figo_da_esquina", false))
	TrempesDoBarrilDoAdego.comprada = bool(dados.get("trempes_do_barril_do_adego", false))
	CovaDaCerejaDoQuintal.comprada = bool(dados.get("cova_da_cereja_do_quintal", false))
	SuporteDaGuichetaDoPonto.comprada = bool(dados.get("suporte_da_guicheta_do_ponto", false))
	SacheDoCaldoDoBar.comprada = bool(dados.get("sache_do_caldo_do_bar", false))
	MedidaDoFigoDaEsquina.comprada = bool(dados.get("medida_do_figo_da_esquina", false))
	AnelDoBarrilDoAdego.comprada = bool(dados.get("anel_do_barril_do_adego", false))
	CovaDoLimaoDoQuintal.comprada = bool(dados.get("cova_do_limao_do_quintal", false))
	PaletaDaGuichetaDoPonto.comprada = bool(dados.get("paleta_da_guicheta_do_ponto", false))
	CoadorDoCaldoDoBar.comprada = bool(dados.get("coador_do_caldo_do_bar", false))
	GavetaDoFigoDaEsquina.comprada = bool(dados.get("gaveta_do_figo_da_esquina", false))
	GrelhaDoBarrilDoAdego.comprada = bool(dados.get("grelha_do_barril_do_adego", false))
	CovaDaPinhaDoQuintal.comprada = bool(dados.get("cova_da_pinha_do_quintal", false))
	TravessaDaGuichetaDoPonto.comprada = bool(dados.get("travessa_da_guicheta_do_ponto", false))
	SalDoCaldoDoBar.comprada = bool(dados.get("sal_do_caldo_do_bar", false))
	EscorredorDoFigoDaEsquina.comprada = bool(dados.get("escorredor_do_figo_da_esquina", false))
	PaletaDoBarrilDoAdego.comprada = bool(dados.get("paleta_do_barril_do_adego", false))
	CovaDaMexericaDoQuintal.comprada = bool(dados.get("cova_da_mexerica_do_quintal", false))
	BrincoDaGuichetaDoPonto.comprada = bool(dados.get("brinco_da_guicheta_do_ponto", false))
	ManteigaDoCaldoDoBar.comprada = bool(dados.get("manteiga_do_caldo_do_bar", false))
	SacoDoFigoDaEsquina.comprada = bool(dados.get("saco_do_figo_da_esquina", false))
	ChapaDoBarrilDoAdego.comprada = bool(dados.get("chapa_do_barril_do_adego", false))
	CovaDoTomateRoxoDoQuintal.comprada = bool(dados.get("cova_do_tomate_roxo_do_quintal", false))
	RetratoDaGuichetaDoPonto.comprada = bool(dados.get("retrato_da_guicheta_do_ponto", false))
	VinagreDoCaldoDoBar.comprada = bool(dados.get("vinagre_do_caldo_do_bar", false))
	PauzinhoDoFigoDaEsquina.comprada = bool(dados.get("pauzinho_do_figo_da_esquina", false))
	MangueiraDoBarrilDoAdego.comprada = bool(dados.get("mangueira_do_barril_do_adego", false))
	CovaDoCacauDoQuintal.comprada = bool(dados.get("cova_do_cacau_do_quintal", false))
	ChineloDaGuichetaDoPonto.comprada = bool(dados.get("chinelo_da_guicheta_do_ponto", false))
	ColorauDoCaldoDoBar.comprada = bool(dados.get("colorau_do_caldo_do_bar", false))
	ForquilhaDoFigoDaEsquina.comprada = bool(dados.get("forquilha_do_figo_da_esquina", false))
	CascoDoBarrilDoAdego.comprada = bool(dados.get("casco_do_barril_do_adego", false))
	CovaDaBananaNanoDoQuintal.comprada = bool(dados.get("cova_da_banana_nano_do_quintal", false))
	FosforoDaGuichetaDoPonto.comprada = bool(dados.get("fosforo_da_guicheta_do_ponto", false))
	PingaDoCaldoDoBar.comprada = bool(dados.get("pinga_do_caldo_do_bar", false))
	ColchaDoFigoDaEsquina.comprada = bool(dados.get("colcha_do_figo_da_esquina", false))
	RolinhoDoBarrilDoAdego.comprada = bool(dados.get("rolinho_do_barril_do_adego", false))
	CovaDaMelanciaDoQuintal.comprada = bool(dados.get("cova_da_melancia_do_quintal", false))
	RedeDaGuichetaDoPonto.comprada = bool(dados.get("rede_da_guicheta_do_ponto", false))
	PimentaDoReinoDoCaldoDoBar.comprada = bool(dados.get("pimenta_do_reino_do_caldo_do_bar", false))
	LonaDoFigoDaEsquina.comprada = bool(dados.get("lona_do_figo_da_esquina", false))
	TampaDaPoncheiraDoAdego.comprada = bool(dados.get("tampa_da_poncheira_do_adego", false))
	CovaDaPimentaVerdeDoQuintal.comprada = bool(dados.get("cova_da_pimenta_verde_do_quintal", false))
	ParafusoDaGuichetaDoPonto.comprada = bool(dados.get("parafuso_da_guicheta_do_ponto", false))
	QueijoDoCaldoDoBar.comprada = bool(dados.get("queijo_do_caldo_do_bar", false))
	EsteiraDoFigoDaEsquina.comprada = bool(dados.get("esteira_do_figo_da_esquina", false))
	BicaDaPoncheiraDoAdego.comprada = bool(dados.get("bica_da_poncheira_do_adego", false))
	CovaDaMelaoDoQuintal.comprada = bool(dados.get("cova_da_melao_do_quintal", false))
	AlavancaDaGuichetaDoPonto.comprada = bool(dados.get("alavanca_da_guicheta_do_ponto", false))
	TorresmoDoCaldoDoBar.comprada = bool(dados.get("torresmo_do_caldo_do_bar", false))
	BalcaoDoFigoDaEsquina.comprada = bool(dados.get("balcao_do_figo_da_esquina", false))
	BicaDoGarrafaoDoAdego.comprada = bool(dados.get("bica_do_garrafao_do_adego", false))
	CovaDaJabuticabaDoQuintal.comprada = bool(dados.get("cova_da_jabuticaba_do_quintal", false))
	DobradicaDaGuichetaDoPonto.comprada = bool(dados.get("dobradica_da_guicheta_do_ponto", false))
	CebolaDoCaldoDoBar.comprada = bool(dados.get("cebola_do_caldo_do_bar", false))
	CaixaDoFigoDaEsquina.comprada = bool(dados.get("caixa_do_figo_da_esquina", false))
	TorneiraDoGarrafaoDoAdego.comprada = bool(dados.get("torneira_do_garrafao_do_adego", false))
	CovaDoPessegoDoQuintal.comprada = bool(dados.get("cova_do_pessego_do_quintal", false))
	MolaDaGuichetaDoPonto.comprada = bool(dados.get("mola_da_guicheta_do_ponto", false))
	CevadaDoCaldoDoBar.comprada = bool(dados.get("cevada_do_caldo_do_bar", false))
	PrateleiraDoFigoDaEsquina.comprada = bool(dados.get("prateleira_do_figo_da_esquina", false))
	AlcaDoGarrafaoDoAdego.comprada = bool(dados.get("alca_do_garrafao_do_adego", false))
	CovaDaAcerolaDoQuintal.comprada = bool(dados.get("cova_da_acerola_do_quintal", false))
	TrincoDaGuichetaDoPonto.comprada = bool(dados.get("trinco_da_guicheta_do_ponto", false))
	AipimDoCaldoDoBar.comprada = bool(dados.get("aipim_do_caldo_do_bar", false))
	CofoDoFigoDaEsquina.comprada = bool(dados.get("cofo_do_figo_da_esquina", false))
	RolhoDoGarrafaoDoAdego.comprada = bool(dados.get("rolho_do_garrafao_do_adego", false))
	CovaDaCarambolaDoQuintal.comprada = bool(dados.get("cova_da_carambola_do_quintal", false))
	TrilhoDaGuichetaDoPonto.comprada = bool(dados.get("trilho_da_guicheta_do_ponto", false))
	BaconDoCaldoDoBar.comprada = bool(dados.get("bacon_do_caldo_do_bar", false))
	AroDoFigoDaEsquina.comprada = bool(dados.get("aro_do_figo_da_esquina", false))
	PezinhoDoGarrafaoDoAdego.comprada = bool(dados.get("pezinho_do_garrafao_do_adego", false))
	CovaDaPitayaDoQuintal.comprada = bool(dados.get("cova_da_pitaya_do_quintal", false))
	FechoDaGuichetaDoPonto.comprada = bool(dados.get("fecho_da_guicheta_do_ponto", false))
	SalsaDoCaldoDoBar.comprada = bool(dados.get("salsa_do_caldo_do_bar", false))
	FundoDoFigoDaEsquina.comprada = bool(dados.get("fundo_do_figo_da_esquina", false))
	BocalDoGarrafaoDoAdego.comprada = bool(dados.get("bocal_do_garrafao_do_adego", false))
	CovaDoDamascoDoQuintal.comprada = bool(dados.get("cova_do_damasco_do_quintal", false))
	AbaDaGuichetaDoPonto.comprada = bool(dados.get("aba_da_guicheta_do_ponto", false))
	AlecrimDoCaldoDoBar.comprada = bool(dados.get("alecrim_do_caldo_do_bar", false))
	GradeDoFigoDaEsquina.comprada = bool(dados.get("grade_do_figo_da_esquina", false))
	CintaDoGarrafaoDoAdego.comprada = bool(dados.get("cinta_do_garrafao_do_adego", false))
	CovaDaNesperaDoQuintal.comprada = bool(dados.get("cova_da_nespera_do_quintal", false))
	ViseiraDaGuichetaDoPonto.comprada = bool(dados.get("viseira_da_guicheta_do_ponto", false))
	HortelaDoCaldoDoBar.comprada = bool(dados.get("hortela_do_caldo_do_bar", false))
	TaleigaDoFigoDaEsquina.comprada = bool(dados.get("taleiga_do_figo_da_esquina", false))
	OmbroDoGarrafaoDoAdego.comprada = bool(dados.get("ombro_do_garrafao_do_adego", false))
	CovaDoLicuriDoQuintal.comprada = bool(dados.get("cova_do_licuri_do_quintal", false))
	AroDaGuichetaDoPonto.comprada = bool(dados.get("aro_da_guicheta_do_ponto", false))
	CanelaDoCaldoDoBar.comprada = bool(dados.get("canela_do_caldo_do_bar", false))
	LastroDoFigoDaEsquina.comprada = bool(dados.get("lastro_do_figo_da_esquina", false))
	PescocoDoGarrafaoDoAdego.comprada = bool(dados.get("pescoco_do_garrafao_do_adego", false))
	CovaDaGuabirobaDoQuintal.comprada = bool(dados.get("cova_da_guabiroba_do_quintal", false))
	PorcaDaGuichetaDoPonto.comprada = bool(dados.get("porca_da_guicheta_do_ponto", false))
	AzeiteDoCaldoDoBar.comprada = bool(dados.get("azeite_do_caldo_do_bar", false))
	BalaioDoFigoDaEsquina.comprada = bool(dados.get("balaio_do_figo_da_esquina", false))
	AsaDoGarrafaoDoAdego.comprada = bool(dados.get("asa_do_garrafao_do_adego", false))
	CovaDaAracaDoQuintal.comprada = bool(dados.get("cova_da_araca_do_quintal", false))
	RebiteDaGuichetaDoPonto.comprada = bool(dados.get("rebite_da_guicheta_do_ponto", false))
	NaboDoCaldoDoBar.comprada = bool(dados.get("nabo_do_caldo_do_bar", false))
	TravessaDoFigoDaEsquina.comprada = bool(dados.get("travessa_do_figo_da_esquina", false))
	BojoDoGarrafaoDoAdego.comprada = bool(dados.get("bojo_do_garrafao_do_adego", false))
	CovaDaBacabaDoQuintal.comprada = bool(dados.get("cova_da_bacaba_do_quintal", false))
	ArruelaDaGuichetaDoPonto.comprada = bool(dados.get("arruela_da_guicheta_do_ponto", false))
	PaoDoCaldoDoBar.comprada = bool(dados.get("pao_do_caldo_do_bar", false))
	JirauDoFigoDaEsquina.comprada = bool(dados.get("jirau_do_figo_da_esquina", false))
	FundoDoGarrafaoDoAdego.comprada = bool(dados.get("fundo_do_garrafao_do_adego", false))
	CovaDoAbacaxiDoQuintal.comprada = bool(dados.get("cova_do_abacaxi_do_quintal", false))
	FreioDaGuichetaDoPonto.comprada = bool(dados.get("freio_da_guicheta_do_ponto", false))
	CheiroVerdeDoCaldoDoBar.comprada = bool(dados.get("cheiro_verde_do_caldo_do_bar", false))
	TendaDoFigoDaEsquina.comprada = bool(dados.get("tenda_do_figo_da_esquina", false))
	RotuloDoGarrafaoDoAdego.comprada = bool(dados.get("rotulo_do_garrafao_do_adego", false))
	CovaDoPequiDoQuintal.comprada = bool(dados.get("cova_do_pequi_do_quintal", false))
	PinoDaGuichetaDoPonto.comprada = bool(dados.get("pino_da_guicheta_do_ponto", false))
	LimaoDoCaldoDoBar.comprada = bool(dados.get("limao_do_caldo_do_bar", false))
	SuporteDoFigoDaEsquina.comprada = bool(dados.get("suporte_do_figo_da_esquina", false))
	EnfeiteDoGarrafaoDoAdego.comprada = bool(dados.get("enfeite_do_garrafao_do_adego", false))
	CovaDaJamelaoDoQuintal.comprada = bool(dados.get("cova_da_jamelao_do_quintal", false))
	EtiquetaDaGuichetaDoPonto.comprada = bool(dados.get("etiqueta_da_guicheta_do_ponto", false))
	BatataDoCaldoDoBar.comprada = bool(dados.get("batata_do_caldo_do_bar", false))
	ForroDoFigoDaEsquina.comprada = bool(dados.get("forro_do_figo_da_esquina", false))
	BaseDoGarrafaoDoAdego.comprada = bool(dados.get("base_do_garrafao_do_adego", false))
	CovaDaGrumixamaDoQuintal.comprada = bool(dados.get("cova_da_grumixama_do_quintal", false))
	ManoplaDaGuichetaDoPonto.comprada = bool(dados.get("manopla_da_guicheta_do_ponto", false))
	CenouraDoCaldoDoBar.comprada = bool(dados.get("cenoura_do_caldo_do_bar", false))
	TarimbaDoFigoDaEsquina.comprada = bool(dados.get("tarimba_do_figo_da_esquina", false))
	VimeDoGarrafaoDoAdego.comprada = bool(dados.get("vime_do_garrafao_do_adego", false))
	CovaDaSapucaiaDoQuintal.comprada = bool(dados.get("cova_da_sapucaia_do_quintal", false))
	PeitorilDaGuichetaDoPonto.comprada = bool(dados.get("peitoril_da_guicheta_do_ponto", false))
	ChuchuDoCaldoDoBar.comprada = bool(dados.get("chuchu_do_caldo_do_bar", false))
	CalhaDoFigoDaEsquina.comprada = bool(dados.get("calha_do_figo_da_esquina", false))
	CestoDoGarrafaoDoAdego.comprada = bool(dados.get("cesto_do_garrafao_do_adego", false))
	CovaDaCagaitaDoQuintal.comprada = bool(dados.get("cova_da_cagaita_do_quintal", false))
	BisagraDaGuichetaDoPonto.comprada = bool(dados.get("bisagra_da_guicheta_do_ponto", false))
	MandiocaDoCaldoDoBar.comprada = bool(dados.get("mandioca_do_caldo_do_bar", false))
	CangalhaDoFigoDaEsquina.comprada = bool(dados.get("cangalha_do_figo_da_esquina", false))
	GanchoDoGarrafaoDoAdego.comprada = bool(dados.get("gancho_do_garrafao_do_adego", false))
	CovaDoMuriciDoQuintal.comprada = bool(dados.get("cova_do_murici_do_quintal", false))
	TampaDaGuichetaDoPonto.comprada = bool(dados.get("tampa_da_guicheta_do_ponto", false))
	ErvilhaDoCaldoDoBar.comprada = bool(dados.get("ervilha_do_caldo_do_bar", false))
	FachadaDoFigoDaEsquina.comprada = bool(dados.get("fachada_do_figo_da_esquina", false))
	PipaDoGarrafaoDoAdego.comprada = bool(dados.get("pipa_do_garrafao_do_adego", false))
	CovaDoUmbuDoQuintal.comprada = bool(dados.get("cova_do_umbu_do_quintal", false))
	BotaoDaGuichetaDoPonto.comprada = bool(dados.get("botao_da_guicheta_do_ponto", false))
	PimentaDoCaldoDoBar.comprada = bool(dados.get("pimenta_do_caldo_do_bar", false))
	FolhaDoFigoDaEsquina.comprada = bool(dados.get("folha_do_figo_da_esquina", false))
	BuchaDoGarrafaoDoAdego.comprada = bool(dados.get("bucha_do_garrafao_do_adego", false))
	CovaDoButiaDoQuintal.comprada = bool(dados.get("cova_do_butia_do_quintal", false))
	CorreiaDaGuichetaDoPonto.comprada = bool(dados.get("correia_da_guicheta_do_ponto", false))
	SalsichaDoCaldoDoBar.comprada = bool(dados.get("salsicha_do_caldo_do_bar", false))
	RamaDoFigoDaEsquina.comprada = bool(dados.get("rama_do_figo_da_esquina", false))
	VedanteDoGarrafaoDoAdego.comprada = bool(dados.get("vedante_do_garrafao_do_adego", false))
	CovaDoCajuDoQuintal.comprada = bool(dados.get("cova_do_caju_do_quintal", false))
	CadeadoDaGuichetaDoPonto.comprada = bool(dados.get("cadeado_da_guicheta_do_ponto", false))
	LinguicaDoCaldoDoBar.comprada = bool(dados.get("linguica_do_caldo_do_bar", false))
	GalhoDoFigoDaEsquina.comprada = bool(dados.get("galho_do_figo_da_esquina", false))
	GargaloDoGarrafaoDoAdego.comprada = bool(dados.get("gargalo_do_garrafao_do_adego", false))
	CovaDoMamaoDoQuintal.comprada = bool(dados.get("cova_do_mamao_do_quintal", false))
	CorrenteDaGuichetaDoPonto.comprada = bool(dados.get("corrente_da_guicheta_do_ponto", false))
	MilhoDoCaldoDoBar.comprada = bool(dados.get("milho_do_caldo_do_bar", false))
	FrutoDoFigoDaEsquina.comprada = bool(dados.get("fruto_do_figo_da_esquina", false))
	SeloDoGarrafaoDoAdego.comprada = bool(dados.get("selo_do_garrafao_do_adego", false))
	CovaDoSeriguelaDoQuintal.comprada = bool(dados.get("cova_do_seriguela_do_quintal", false))
	CasacoNoGanchoDoPonto.comprada = bool(dados.get("casaco_no_gancho_do_ponto", false))
	CascoDeCocoDoBar.comprada = bool(dados.get("casco_de_coco_do_bar", false))
	FitaDeSinalizacaoDaEsquina.comprada = bool(dados.get("fita_de_sinalizacao_da_esquina", false))
	MelacoDaAdega.comprada = bool(dados.get("melaco_da_adega", false))
	ChapeuDePalhaDoQuintal.comprada = bool(dados.get("chapeu_de_palha_do_quintal", false))
	EstanteDeBarrisDaAdega.comprada = bool(dados.get("estante_de_barris_da_adega", false))
	FloreiraDaCalcadaDaEsquina.comprada = bool(dados.get("floreira_da_calcada_da_esquina", false))
	GarrafaDeGasosoDoBar.comprada = bool(dados.get("garrafa_de_gasoso_do_bar", false))
	QuadroDeAvisosDoPonto.comprada = bool(dados.get("quadro_de_avisos_do_ponto", false))
	CercaDeBambuDoQuintal.comprada = bool(dados.get("cerca_de_bambu_do_quintal", false))
	BotaDeCouroDaAdega.comprada = bool(dados.get("bota_de_couro_da_adega", false))
	BancoDeJardimDaEsquina.comprada = bool(dados.get("banco_de_jardim_da_esquina", false))
	LuminariaDoBalcao.comprada = bool(dados.get("luminaria_do_balcao", false))
	PortaTrelicaDoPonto.comprada = bool(dados.get("porta_trelica_do_ponto", false))
	RedinhaDoQuintal.comprada = bool(dados.get("redinha_do_quintal", false))
	BalcaoDoQuintal.comprada = bool(dados.get("balcao_do_quintal", false))
	TorneiraDaSede.comprada = bool(dados.get("torneira_da_sede", false))
	BebedouroDaSede.comprada = bool(dados.get("bebedouro_da_sede", false))
	CantilDaSede.comprada = bool(dados.get("cantil_da_sede", false))
	JarraDaSede.comprada = bool(dados.get("jarra_da_sede", false))
	GeladeiraDaSede.comprada = bool(dados.get("geladeira_da_sede", false))
	CopoDaSede.comprada = bool(dados.get("copo_da_sede", false))
	ToalhaDaSede.comprada = bool(dados.get("toalha_da_sede", false))
	CardapioDaSede.comprada = bool(dados.get("cardapio_da_sede", false))
	BalcaoDaSede.comprada = bool(dados.get("balcao_da_sede", false))
	LapiseiraDoBoletim.comprada = bool(dados.get("lapiseira_do_boletim", false))
	GrafiteDoBoletim.comprada = bool(dados.get("grafite_do_boletim", false))
	BorrachaDoBoletim.comprada = bool(dados.get("borracha_do_boletim", false))
	CorretivoDoBoletim.comprada = bool(dados.get("corretivo_do_boletim", false))
	GizDoBoletim.comprada = bool(dados.get("giz_do_boletim", false))
	LancheiraDoBoletim.comprada = bool(dados.get("lancheira_do_boletim", false))
	EstojoDoBoletim.comprada = bool(dados.get("estojo_do_boletim", false))
	CapaDoBoletim.comprada = bool(dados.get("capa_do_boletim", false))
	MochilaDoBoletim.comprada = bool(dados.get("mochila_do_boletim", false))
	DegustadorDaAdega.comprada = bool(dados.get("degustador_da_adega", false))
	BarrilDaAdega.comprada = bool(dados.get("barril_da_adega", false))
	TonelDaAdega.comprada = bool(dados.get("tonel_da_adega", false))
	CaveDaAdega.comprada = bool(dados.get("cave_da_adega", false))
	GuardaVinho.comprada = bool(dados.get("guarda_vinho", false))
	CopoDaAdega.comprada = bool(dados.get("copo_da_adega", false))
	RodadaDaAdega.comprada = bool(dados.get("rodada_da_adega", false))
	ConchaDaAdega.comprada = bool(dados.get("concha_da_adega", false))
	PanoDaAdega.comprada = bool(dados.get("pano_da_adega", false))
	LetreiroDaPlaca.comprada = bool(dados.get("letreiro_da_placa", false))
	PinturaDaPlaca.comprada = bool(dados.get("pintura_da_placa", false))
	VernizDaPlaca.comprada = bool(dados.get("verniz_da_placa", false))
	PincelDaPlaca.comprada = bool(dados.get("pincel_da_placa", false))
	LetraDaPlaca.comprada = bool(dados.get("letra_da_placa", false))
	CordaDaPlaca.comprada = bool(dados.get("corda_da_placa", false))
	GanchoDaPlaca.comprada = bool(dados.get("gancho_da_placa", false))
	MadeiraDaPlaca.comprada = bool(dados.get("madeira_da_placa", false))
	PregoDaPlaca.comprada = bool(dados.get("prego_da_placa", false))
	RondaDaVila.comprado = bool(dados.get("ronda", false))
	TacaDoCristal.na_prateleira = bool(dados.get("taca", false))
	SucoDaVo.na_bolsa = bool(dados.get("suco", false))
	RadioDoCarro.instalado = bool(dados.get("radio_carro", false))
	PingenteDeOuro.no_pescoco = bool(dados.get("pingente", false))
	IncensoDoSete.aceso = bool(dados.get("incenso", false))
	CarimboDoBairro.carimbado = bool(dados.get("carimbo", false))
	EsponjaDeAco.comprada = bool(dados.get("esponja", false))
	LencoDoPescoco.comprado = bool(dados.get("lenco", false))
	BinoculoDoVigia.comprado = bool(dados.get("binoculo", false))
	RefriGeladoDaVo.comprado = bool(dados.get("refri", false))
	BadaloGrande.comprado = bool(dados.get("badalo", false))
	ColarDeBotoes.comprado = bool(dados.get("colar", false))
	MegafoneDaPraca.comprado = bool(dados.get("megafone", false))
	VasoDaPorta.comprado = bool(dados.get("vaso", false))
	MoletomFechado.comprado = bool(dados.get("moletom", false))
	ToadaDoBloco.comprada = bool(dados.get("toada", false))
	PalpiteDoCara.comprado = bool(dados.get("palpite", false))
	CosturaDoTaxista.comprada = bool(dados.get("costura", false))
	LenteCristalina.comprada = bool(dados.get("lente", false))
	CdQueimado.comprado = bool(dados.get("cd", false))
	BanquinhoDobravel.comprado = bool(dados.get("banquinho", false))
	EscapamentoRasgado.comprado = bool(dados.get("escapamento", false))
	VassouraDaGalera.comprada = bool(dados.get("vassoura", false))
	RegadorDeLatinha.comprado = bool(dados.get("regador", false))
	TamborDoBloco.comprado = bool(dados.get("tambor", false))
	CoracaoDoCorredor.comprado = bool(dados.get("coracao", false))
	CanetaPreta.comprada = bool(dados.get("caneta", false))
	ChaveDoBau.comprada = bool(dados.get("chave_bau", false))
	GeloPremiumDaFesta.comprado = bool(dados.get("gelo_premium", false))
	TintaDoLetreiro.comprada = bool(dados.get("tinta", false))
	FichaDaCasa.comprada = bool(dados.get("ficha_casa", false))
	CapaDoTermometro.comprada = bool(dados.get("capa_termo", false))
	EngradadoDaBanca.comprada = bool(dados.get("engradado", false))
	ChaveiroDoSindicatoDoFrete.comprada = bool(dados.get("chaveiro_sind", false))
	TampaDaPanela.comprada = bool(dados.get("tampa", false))
	CopoDoDoseDupla.comprada = bool(dados.get("copo_duplo", false))
	RetratoDoComendador.comprada = bool(dados.get("retrato", false))
	LancheiraDaVo.comprada = bool(dados.get("lancheira", false))
	FonaoDoCamarote.comprada = bool(dados.get("fonao", false))
	VasoDeManjericao.comprada = bool(dados.get("manjericao", false))
	LanternaDaBicicleta.comprada = bool(dados.get("lanterna", false))
	ToalhaDoIsopor.comprada = bool(dados.get("toalha", false))
	PortaRetratoDaLaje.comprada = bool(dados.get("porta_retrato", false))
	EncardedorDoFio.comprada = bool(dados.get("encardedor", false))
	CanudoDoSalgado.comprada = bool(dados.get("canudo", false))
	AlmofadaDoBanco.comprada = bool(dados.get("almofada", false))
	CopoTermicoDoBaile.comprada = bool(dados.get("copo_termico", false))
	ComandaDoBalcao.comprada = bool(dados.get("comanda_balcao", false))
	FaixaDoCorredor.comprada = bool(dados.get("faixa_corredor", false))
	BilheteDoCaixa.comprada = bool(dados.get("bilhete_caixa", false))
	PontinhoDaSorte.comprada = bool(dados.get("pontinho_sorte", false))
	GrapadoDoBoletim.comprada = bool(dados.get("grapado_boletim", false))
	FichaDoPalpite.comprada = bool(dados.get("ficha_palpite", false))
	GorroDoFrio.comprada = bool(dados.get("gorro_frio", false))
	ToalhaDaMao.comprada = bool(dados.get("toalha_mao", false))
	ViseiraDoMenino.comprada = bool(dados.get("viseira_menino", false))
	LuvaDoCobrador.comprada = bool(dados.get("luva_cobrador", false))
	CanteiroDaFrente.comprada = bool(dados.get("canteiro_frente", false))
	AmpolaDoIsopor.comprada = bool(dados.get("ampola_isopor", false))
	MoedaDoFiado.comprada = bool(dados.get("moeda_fiado", false))
	AlcaDaSacola.comprada = bool(dados.get("alca_sacola", false))
	SeloDoFregues.comprada = bool(dados.get("selo_fregues", false))
	CaixaDaPaleteira.comprada = bool(dados.get("caixa_paleteira", false))
	PlacaDoPonto.comprada = bool(dados.get("placa_ponto", false))
	BoloDonaSol.comprada = bool(dados.get("bolo_dona", false))
	GeladeiraDoTrailer.comprada = bool(dados.get("geladeira_trailer", false))
	BandejaDeMudas.comprada = bool(dados.get("bandeja_mudas", false))
	LampadaDoPonto.comprada = bool(dados.get("lampada_ponto", false))
	ChineloDoBaile.comprada = bool(dados.get("chinelo_baile", false))
	CoolerDaAdega.comprada = bool(dados.get("cooler_adega", false))
	GavetaDoFiado.comprada = bool(dados.get("gaveta_fiado", false))
	BancadaDeCarga.comprada = bool(dados.get("bancada_carga", false))
	CacapaDaMesinha.comprada = bool(dados.get("cacapa_mesinha", false))
	PaninhoDaEsquina.comprada = bool(dados.get("paninho_esquina", false))
	LuvinhaDoBico.comprada = bool(dados.get("luvinha_bico", false))
	RefilDoVentilador.comprada = bool(dados.get("refil_ventilador", false))
	PrateleiraDoArmazem.comprada = bool(dados.get("prateleira_armazem", false))
	AguaDoZelador.comprada = bool(dados.get("agua_zelador", false))
	SabaoDaFaxina.comprada = bool(dados.get("sabao_faxina", false))
	RadioDoTrailer.comprada = bool(dados.get("radio_trailer", false))
	RadioDoTrailer.link_spotify = str(dados.get("radio_spotify", ""))
	RadioDoTrailer.link_youtube = str(dados.get("radio_youtube", ""))
	TurbinaDaLavagem.comprada = bool(dados.get("turbina_lavagem", false))
	CofreQueRende.comprada = bool(dados.get("juros_cofre", false))
	FichaLimpa.comprada = bool(dados.get("ficha_limpa", false))
	FichaLimpa.pagamentos = int(dados.get("ficha_limpa_pagamentos", 0))
	BoneDaMadrugada.comprada = bool(dados.get("bone_madrugada", false))
	LeitorDaMadrugada.comprada = bool(dados.get("leitor_madrugada", false))
	VassouraDaMadrugada.comprada = bool(dados.get("vassoura_madrugada", false))
	FichaDoOnibus.comprada = bool(dados.get("ficha_onibus", false))
	LanternaDoZelador.comprada = bool(dados.get("lanterna_zelador", false))
	CampainhaDoSino.comprada = bool(dados.get("campainha_sino", false))
	CamisaDoBaile.comprada = bool(dados.get("camisa_baile", false))
	CarrinhoDoAtacado.comprada = bool(dados.get("carrinho_atacado", false))
	PremioDaTemporada.comprada = bool(dados.get("premio_temporada", false))
	CapaDaEntrega.comprada = bool(dados.get("capa_entrega", false))
	GeloDaMadrugada.comprada = bool(dados.get("gelo_madrugada", false))
	ApitoDaEsquina.comprada = bool(dados.get("apito_esquina", false))
	BrisaDaEscava.comprada = bool(dados.get("brisa_escava", false))
	FichaDaSegunda.comprada = bool(dados.get("ficha_segunda", false))
	ChaleiraDaDonaSol.comprada = bool(dados.get("chaleira_vip", false))
	CarimboDoChefao.comprada = bool(dados.get("carimbo_chefao", false))
	PesoDeCalibracao.comprada = bool(dados.get("peso_calibracao", false))
	CanudoDoSol.comprada = bool(dados.get("canudo_sol", false))
	PulseiraDoSet.comprada = bool(dados.get("pulseira_set", false))
	SireneDaRonda.comprada = bool(dados.get("sirene_ronda", false))
	FardamentoDoTroco.comprada = bool(dados.get("fardamento_troco", false))
	CupomDaCorrida.comprada = bool(dados.get("cupom_corrida", false))
	CadeadoDoFiado.comprada = bool(dados.get("cadeado_fiado", false))
	CestaDaFeira.comprada = bool(dados.get("cesta_feira", false))
	CalhaDoTelhado.comprada = bool(dados.get("calha_telhado", false))
	ApertoDeMao.comprada = bool(dados.get("aperto_mao", false))
	TacaDoEncore.comprada = bool(dados.get("taca_encore", false))
	BandeiraDoTaxi.comprada = bool(dados.get("bandeira_taxi", false))
	CopaDaDona.comprada = bool(dados.get("copa_vip", false))
	PanelaDaGelada.comprada = bool(dados.get("panela_gelada", false))
	RelogioDoFiado.comprada = bool(dados.get("relogio_fiado", false))
	CaixinhaDoPonto.comprada = bool(dados.get("caixa_ponto", false))
	AtacarejoDoDede.comprada = bool(dados.get("atacarejo", false))
	PlacaDaEsquina.comprada = bool(dados.get("placa_esquina", false))
	FundoDoCofre.comprada = bool(dados.get("fundo_cofre", false))
	CarrinhoDoLaranja.comprada = bool(dados.get("carrinho_laranja", false))
	BaldeDaLavagem.comprada = bool(dados.get("balde_lavagem", false))
	EscudoDaBlitz.comprada = bool(dados.get("escudo_blitz", false))
	CrachaDoVendedor.comprada = bool(dados.get("cracha_vendedor", false))
	BoletoDoAcordo.comprada = bool(dados.get("boleto_acordo", false))
	TarifaDaPortaria.comprada = bool(dados.get("tarifa_portaria", false))
	IsqueiroDoBaile.comprada = bool(dados.get("isqueiro_baile", false))
	CartelaDoMotorista.comprada = bool(dados.get("cartela_motorista", false))
	MoedinhaDaCarteira.comprada = bool(dados.get("moedinha_carteira", false))
	TampaDaCaixaSom.comprada = bool(dados.get("tampa_caixa_som", false))
	LuvaDoCofre.comprada = bool(dados.get("luva_cofre", false))
	GeloDaRosca.comprada = bool(dados.get("gelo_rosca", false))
	GavetaDoChefe.comprada = bool(dados.get("gaveta_chefe", false))
	GibaoDoFazendeiro.comprada = bool(dados.get("gibao_fazendeiro", false))
	CapoteDoCaminhao.comprada = bool(dados.get("capote_caminhao", false))
	ChapeuDoColono.comprada = bool(dados.get("chapeu_colono", false))
	FardoDoFaxineiro.comprada = bool(dados.get("fardo_faxineiro", false))
	GuardaChuvaDaQuebrada.comprada = bool(dados.get("guarda_chuva", false))
	ViseiraDoTaxista.comprada = bool(dados.get("viseira_taxista", false))
	CuiaDoSaque.comprada = bool(dados.get("cuia_saque", false))
	GaitaDoRush.comprada = bool(dados.get("gaita_rush", false))
	BorrachaDoFiado.comprada = bool(dados.get("borracha_fiado", false))
	CanetaDoChefao.comprada = bool(dados.get("caneta_chefao", false))
	CoolerPortatil.comprada = bool(dados.get("cooler_portatil", false))
	FloresDaDonaSol.comprada = bool(dados.get("flores_dona", false))
	PulseiraDoAniversario.comprada = bool(dados.get("pulseira_aniversario", false))
	EstradaDaRoca.comprada = bool(dados.get("estrada_roca", false))
	CalotaDoSedan.comprada = bool(dados.get("calota_sedan", false))
	EmbreagemDoNitro.comprada = bool(dados.get("embreagem_nitro", false))
	BalaioDaColheita.comprada = bool(dados.get("balaio_colheita", false))
	PassagemDoBonde.comprada = bool(dados.get("passagem_bonde", false))
	RodinhoDoCorredor.comprada = bool(dados.get("rodinho_corredor", false))
	GuaritaDaBoqueira.comprada = bool(dados.get("guarita_boqueira", false))
	ChipDoCartao.comprada = bool(dados.get("chip_cartao", false))
	PeneiraDaLavagem.comprada = bool(dados.get("peneira_lavagem", false))
	MapaDoTaxista.comprada = bool(dados.get("mapa_taxista", false))
	GavetaDaBanca.comprada = bool(dados.get("gaveta_banca", false))
	CanecaDoPixote.comprada = bool(dados.get("caneca_pixote", false))
	VentiladorDaAdega.comprada = bool(dados.get("ventilador_adega", false))
	ToldoDaEsquina.comprada = bool(dados.get("toldo_esquina", false))
	CaixaDoFiado.comprada = bool(dados.get("caixa_fiado", false))
	GibiDoFiado.comprada = bool(dados.get("gibi_fiado", false))
	CorrenteDoBaile.comprada = bool(dados.get("corrente_baile", false))
	BandeijaDaDona.comprada = bool(dados.get("bandeija_dona", false))
	SacolaDaFeira.comprada = bool(dados.get("sacola_feira", false))
	AntenaDoTaxi.comprada = bool(dados.get("antena_taxi", false))
	CapotaDoSom.comprada = bool(dados.get("capota_som", false))
	CortinaDoBar.comprada = bool(dados.get("cortina_bar", false))
	PortaDaAdega.comprada = bool(dados.get("porta_adega", false))
	CarrinhoDeMao.comprada = bool(dados.get("carrinho_de_mao", false))
	CacimbaDoPonto.comprada = bool(dados.get("cacimba_ponto", false))
	CaixaDeGiz.comprada = bool(dados.get("caixa_de_giz", false))
	CaderninhoDeVeludo.comprada = bool(dados.get("caderninho_veludo", false))
	VentarolaDoQuintal.comprada = bool(dados.get("ventarola_quintal", false))
	SinucaDoBar.comprada = bool(dados.get("sinuca_do_bar", false))
	MaquinaDeSuco.comprada = bool(dados.get("maquina_de_suco", false))
	BalancaDoBaile.comprada = bool(dados.get("balanca_do_baile", false))
	PedidosDaRadio.comprada = bool(dados.get("pedidos_da_radio", false))
	PrateleiraDeConservas.comprada = bool(dados.get("prateleira_de_conservas", false))
	CadernoDoCaixa.comprada = bool(dados.get("caderno_do_caixa", false))
	CarteiraDeCouro.comprada = bool(dados.get("carteira_de_couro", false))
	LuminariaDoPonto.comprada = bool(dados.get("luminaria_do_ponto", false))
	CaixaDeFosforo.comprada = bool(dados.get("caixa_de_fosforo", false))
	TampinhaDoFiado.comprada = bool(dados.get("tampinha_do_fiado", false))
	CafeDaGarrafa.comprada = bool(dados.get("cafe_da_garrafa", false))
	BandeirolaVizinho.comprada = bool(dados.get("bandeirola_vizinho", false))
	BolsinhaDoCartao.comprada = bool(dados.get("bolsinha_do_cartao", false))
	DadoDaMesa.comprada = bool(dados.get("dado_da_mesa", false))
	IsqueiroDePrata.comprada = bool(dados.get("isqueiro_prata", false))
	PerfumeDoBolso.comprada = bool(dados.get("perfume_bolso", false))
	EncostoDeGel.comprada = bool(dados.get("encosto_gel", false))
	VasoOrnamental.comprada = bool(dados.get("vaso_ornamental", false))
	CafeteiraDaSala.comprada = bool(dados.get("cafeteira_sala", false))
	EsteiraDoCaixa.comprada = bool(dados.get("esteira_caixa", false))
	RodinhaDoIsopor.comprada = bool(dados.get("rodinha_isopor", false))
	PomboDoPoste.comprada = bool(dados.get("pombo_poste", false))
	AbrigoDoPonto.comprada = bool(dados.get("abrigo_ponto", false))
	CercaDeBambu.comprada = bool(dados.get("cerca_bambu", false))
	FlamulaDoBaile.comprada = bool(dados.get("flamula_baile", false))
	CumbucaDoFiado.comprada = bool(dados.get("cumbuca_fiado", false))
	PenduraDoRetrovisor.comprada = bool(dados.get("pendura_taxi", false))
	BolinhoDaDona.comprada = bool(dados.get("bolinho_dona", false))
	CestoDoLaranja.comprada = bool(dados.get("cesto_laranja", false))
	CeraDaFaxina.comprada = bool(dados.get("cera_faxina", false))
	PetiscoDaCasa.comprada = bool(dados.get("petisco_casa", false))
	EsponjaDoTanque.comprada = bool(dados.get("esponja_tanque", false))
	FitaZebrada.comprada = bool(dados.get("fita_zebrada", false))
	AdesivoDoOnibus.comprada = bool(dados.get("adesivo_onibus", false))
	RedinhaDaFruta.comprada = bool(dados.get("redinha_fruta", false))
	RodoDaFaxina.comprada = bool(dados.get("rodo_faxina", false))
	CoxinhaDoEvento.comprada = bool(dados.get("coxinha_evento", false))
	FogueteDaTemporada.comprada = bool(dados.get("foguete_temporada", false))
	CaixoteDaColheita.comprada = bool(dados.get("caixote_colheita", false))
	RegistradoraDoCaixa.comprada = bool(dados.get("registradora_caixa", false))
	PortaCoposDaAdega.comprada = bool(dados.get("portacopos_adega", false))
	BancoDaCalcada.comprada = bool(dados.get("banco_calcada", false))
	EsfregaoDaFaxina.comprada = bool(dados.get("esfregao_faxina", false))
	ChocolateDoEvento.comprada = bool(dados.get("chocolate_evento", false))
	PassadeiraDoZelador.comprada = bool(dados.get("passadeira_zelador", false))
	NotinhaDoFiado.comprada = bool(dados.get("notinha_fiado", false))
	PamonhaDoLaranja.comprada = bool(dados.get("pamonha_laranja", false))
	PrendedorDaCorda.comprada = bool(dados.get("prendedor_corda", false))
	OleoDaCatraca.comprada = bool(dados.get("oleo_catraca", false))
	GuardanapoDaGelada.comprada = bool(dados.get("guardanapo_gelada", false))
	PipoqueiraDoEvento.comprada = bool(dados.get("pipoqueira_evento", false))
	FlanelaDaFaxina.comprada = bool(dados.get("flanela_faxina", false))
	MoedeiroDoBalcao.comprada = bool(dados.get("moedeiro_balcao", false))
	TonelDaChuva.comprada = bool(dados.get("tonel_da_chuva", false))
	LustraVidroDaFaxina.comprada = bool(dados.get("lustra_vidro_faxina", false))
	BaldinhoDaFaxina.comprada = bool(dados.get("baldinho_faxina", false))
	RodelaDeLimao.comprada = bool(dados.get("rodela_limao", false))
	TaximetroDoPainel.comprada = bool(dados.get("taximetro_painel", false))
	SementeiraDoBalcao.comprada = bool(dados.get("sementeira_balcao", false))
	TacoDaSinuca.comprada = bool(dados.get("taco_sinuca", false))
	GuardanapoDaDona.comprada = bool(dados.get("guardanapo_dona", false))
	CartaozinhoDaEsquina.comprada = bool(dados.get("cartaozinho_esquina", false))
	IsqueiroDaBanca.comprada = bool(dados.get("isqueiro_banca", false))
	TorneiraDaLavagem.comprada = bool(dados.get("torneira_lavagem", false))
	LampiaoDoBaile.comprada = bool(dados.get("lampiao_baile", false))
	CobertorDoEvento.comprada = bool(dados.get("cobertor_evento", false))
	BuqueDaColheita.comprada = bool(dados.get("buque_colheita", false))
	EstopaDoZelador.comprada = bool(dados.get("estopa_zelador", false))
	CartazDaLinha.comprada = bool(dados.get("cartaz_linha", false))
	PastaDoAcordo.comprada = bool(dados.get("pasta_acordo", false))
	CordaDoFrete.comprada = bool(dados.get("corda_frete", false))
	ForroDoCofre.comprada = bool(dados.get("forro_cofre", false))
	PanoDoSaque.comprada = bool(dados.get("pano_saque", false))
	LataDoTroco.comprada = bool(dados.get("lata_troco", false))
	GeleiaDaDona.comprada = bool(dados.get("geleia_dona", false))
	PulseiraDoChefao.comprada = bool(dados.get("pulseira_chefao", false))
	BrasaDaEsquina.comprada = bool(dados.get("brasa_esquina", false))
	CinzeiroDaEsquina.comprada = bool(dados.get("cinzeiro_esquina", false))
	DifusorDaQuadra.comprada = bool(dados.get("difusor_quadra", false))
	PurpurinaDoBaile.comprada = bool(dados.get("purpurina_baile", false))
	CapachoDoZelador.comprada = bool(dados.get("capacho_zelador", false))
	TalcoDoCorredor.comprada = bool(dados.get("talco_corredor", false))
	FitaDeEmbalagem.comprada = bool(dados.get("fita_embalagem", false))
	EtiquetaDoArmazem.comprada = bool(dados.get("etiqueta_armazem", false))
	BarbanteDoFardo.comprada = bool(dados.get("barbante_fardo", false))
	AromaDoTaxi.comprada = bool(dados.get("aroma_taxi", false))
	BandejaMoedas.comprada = bool(dados.get("bandeja_moedas", false))
	CintoDoPassageiro.comprada = bool(dados.get("cinto_passageiro", false))
	DoceDaBarraca.comprada = bool(dados.get("doce_barraca", false))
	LupinhaDoCaixa.comprada = bool(dados.get("lupinha_caixa", false))
	BandejinhaDoCaixa.comprada = bool(dados.get("bandejinha_caixa", false))
	PortaCoposDoBar.comprada = bool(dados.get("porta_copos_bar", false))
	RolhaDaAdega.comprada = bool(dados.get("rolha_adega", false))
	CopinhoDaAdega.comprada = bool(dados.get("copinho_adega", false))
	GeloDaVovó.comprada = bool(dados.get("gelo_vovo", false))
	CaixaDoFrete.comprada = bool(dados.get("caixa_frete", false))
	EstacaDoTomate.comprada = bool(dados.get("estaca_tomate", false))
	JardineiraDaVovó.comprada = bool(dados.get("jardineira_vovo", false))
	LuvaDePlanta.comprada = bool(dados.get("luva_planta", false))
	EsponjaDaLavagem.comprada = bool(dados.get("esponja_lavagem", false))
	CeraDoCapô.comprada = bool(dados.get("cera_capo", false))
	FitaDaCatraca.comprada = bool(dados.get("fita_catraca", false))
	GorroDoCuidador.comprada = bool(dados.get("gorro_cuidador", false))
	CantilDoRoçado.comprada = bool(dados.get("cantil_rocado", false))
	EspantalhoDoRoçado.comprada = bool(dados.get("espantalho_rocado", false))
	CadeiraDoPonto.comprada = bool(dados.get("cadeira_ponto", false))
	CanetaDoFiado.comprada = bool(dados.get("caneta_fiado", false))
	GrampoDoCaderno.comprada = bool(dados.get("grampo_caderno", false))
	DobradiçaDoCaderno.comprada = bool(dados.get("dobradica_caderno", false))
	BalaozinhoDaVenda.comprada = bool(dados.get("balaozinho_venda", false))
	BanquinhoDoPoste.comprada = bool(dados.get("banquinho_poste", false))
	GuardanapoDoBar.comprada = bool(dados.get("guardanapo_bar", false))
	PalitoDoBar.comprada = bool(dados.get("palito_bar", false))
	CardápioDoBar.comprada = bool(dados.get("cardapio_bar", false))
	LuvaDaGarupa.comprada = bool(dados.get("luva_garupa", false))
	EspelhoRetrovisor.comprada = bool(dados.get("espelho_retrovisor", false))
	BagageiroDaMoto.comprada = bool(dados.get("bagageiro_moto", false))
	SeloDoAcordo.comprada = bool(dados.get("selo_acordo", false))
	LençoDoEncontro.comprada = bool(dados.get("lenco_encontro", false))
	PomadaDoAperto.comprada = bool(dados.get("pomada_aperto", false))
	ViolaDoBaile.comprada = bool(dados.get("viola_baile", false))
	SapatoDoBaile.comprada = bool(dados.get("sapato_baile", false))
	BrocheDaCamisa.comprada = bool(dados.get("broche_camisa", false))
	LampadaDoCofre.comprada = bool(dados.get("lampada_cofre", false))
	ElásticoDaNotinha.comprada = bool(dados.get("elastico_notinha", false))
	TapeteDaSala.comprada = bool(dados.get("tapete_sala", false))
	EspelhoDaSala.comprada = bool(dados.get("espelho_sala", false))
	ToalhinhaDaDona.comprada = bool(dados.get("toalhinha_dona", false))
	VentiladorDaBanca.comprada = bool(dados.get("ventilador_banca", false))
	SombrinhaDaBanca.comprada = bool(dados.get("sombrinha_banca", false))
	TermicaDaBanca.comprada = bool(dados.get("termica_banca", false))
	CaniveteDoLaranja.comprada = bool(dados.get("canivete_laranja", false))
	AssoalhoDaGaragem.comprada = bool(dados.get("assoalho_garagem", false))
	VelaDoMotor.comprada = bool(dados.get("vela_motor", false))
	TampaDoPoteDoBar.comprada = bool(dados.get("tampa_do_pote_do_bar", false))
	ColherDoAnguDoQuintal.comprada = bool(dados.get("colher_do_angu_do_quintal", false))
	CestoDoPaoDaEsquina.comprada = bool(dados.get("cesto_do_pao_da_esquina", false))
	GuardanapoDoChurrascoDoPonto.comprada = bool(dados.get("guardanapo_do_churrasco_do_ponto", false))
	PeneiraDoFareloDoQuintal.comprada = bool(dados.get("peneira_do_farelo_do_quintal", false))
	TalherDoQueijoDoBar.comprada = bool(dados.get("talher_do_queijo_do_bar", false))
	SacoDoCarvaoDaEsquina.comprada = bool(dados.get("saco_do_carvao_da_esquina", false))
	SeloDoVinhoDoAdega.comprada = bool(dados.get("selo_do_vinho_do_adega", false))
	PanoDoBalcaoDoPonto.comprada = bool(dados.get("pano_do_balcao_do_ponto", false))
	CestoDoBoloDoQuintal.comprada = bool(dados.get("cesto_do_bolo_do_quintal", false))
	FacaDoQueijoDoBar.comprada = bool(dados.get("faca_do_queijo_do_bar", false))
	PanelaDoAnguDoQuintal.comprada = bool(dados.get("panela_do_angu_do_quintal", false))
	CestoDeFrutasDaEsquina.comprada = bool(dados.get("cesto_de_frutas_da_esquina", false))
	CapaDeChuvaDoPonto.comprada = bool(dados.get("capa_de_chuva_do_ponto", false))
	EnxadaDoCanteiroDoQuintal.comprada = bool(dados.get("enxada_do_canteiro_do_quintal", false))
	PoteDeRequeijaoDoBar.comprada = bool(dados.get("pote_de_requeijao_do_bar", false))
	BandejaDeDocesDaEsquina.comprada = bool(dados.get("bandeja_de_doces_da_esquina", false))
	TacaDoVinhoDoAdega.comprada = bool(dados.get("taca_do_vinho_do_adega", false))
	QuadroDeRecadosDoPonto.comprada = bool(dados.get("quadro_de_recados_do_ponto", false))
	CaixaDeDocesDoQuintal.comprada = bool(dados.get("caixa_de_doces_do_quintal", false))
	FrascosDeTemperoDoBar.comprada = bool(dados.get("frascos_de_tempero_do_bar", false))
	CestoDeOvoDoQuintal.comprada = bool(dados.get("cesto_de_ovo_do_quintal", false))
	BananaDaBancaDaEsquina.comprada = bool(dados.get("banana_da_banca_da_esquina", false))
	TrouxaDeRemedioDoPonto.comprada = bool(dados.get("trouxa_de_remedio_do_ponto", false))
	TigelaDoMelDoQuintal.comprada = bool(dados.get("tigela_do_mel_do_quintal", false))
	PortaroloDePapelDoBar.comprada = bool(dados.get("portarolo_de_papel_do_bar", false))
	SacoDeAreiaDaEsquina.comprada = bool(dados.get("saco_de_areia_da_esquina", false))
	BuleDoVinhoDoAdega.comprada = bool(dados.get("bule_do_vinho_do_adega", false))
	CadernoDeReceitasDoPonto.comprada = bool(dados.get("caderno_de_receitas_do_ponto", false))
	FornoDoBoloDoQuintal.comprada = bool(dados.get("forno_do_bolo_do_quintal", false))
	BaldeDeAguaDoQuintal.comprada = bool(dados.get("balde_de_agua_do_quintal", false))
	LanternaDoFarolDaEsquina.comprada = bool(dados.get("lanterna_do_farol_da_esquina", false))
	CadernetaDeDividaDoPonto.comprada = bool(dados.get("caderneta_de_divida_do_ponto", false))
	GarrafaDeOleoDoBar.comprada = bool(dados.get("garrafa_de_oleo_do_bar", false))
	CestaDePaoDoForno.comprada = bool(dados.get("cesta_de_pao_do_forno", false))
	ChineloDoVaralDoQuintal.comprada = bool(dados.get("chinelo_do_varal_do_quintal", false))
	RadioVelhoDoBar.comprada = bool(dados.get("radio_velho_do_bar", false))
	CadeadoDoBaileDaEsquina.comprada = bool(dados.get("cadeado_do_baile_da_esquina", false))
	PanelaDePressaoDoPonto.comprada = bool(dados.get("panela_de_pressao_do_ponto", false))
	VelaDeCeraDoAdega.comprada = bool(dados.get("vela_de_cera_do_adega", false))
	PeneiraDoAcucarDoQuintal.comprada = bool(dados.get("peneira_do_acucar_do_quintal", false))
	AmpulhetaDoPonto.comprada = bool(dados.get("ampulheta_do_ponto", false))
	CaixoteDoFrioDaEsquina.comprada = bool(dados.get("caixote_do_frio_da_esquina", false))
	PanelinhaDoChaDoBar.comprada = bool(dados.get("panelinha_do_cha_do_bar", false))
	TabuaDoMuralDoPonto.comprada = bool(dados.get("tabua_do_mural_do_ponto", false))
	CanecaDoCafeDoBar.comprada = bool(dados.get("caneca_do_cafe_do_bar", false))
	CestoDoTrapoDoQuintal.comprada = bool(dados.get("cesto_do_trapo_do_quintal", false))
	EspelhoDoVestiarioDaEsquina.comprada = bool(dados.get("espelho_do_vestiario_da_esquina", false))
	TanqueDeEnsaboarDoQuintal.comprada = bool(dados.get("tanque_de_ensaboar_do_quintal", false))
	RetratoDaFamiliaDoPonto.comprada = bool(dados.get("retrato_da_familia_do_ponto", false))
	TesouraDoCabeleireiroDoBar.comprada = bool(dados.get("tesoura_do_cabeleireiro_do_bar", false))
	OvosDeGalinhaDoQuintal.comprada = bool(dados.get("ovos_de_galinha_do_quintal", false))
	MapaDoTesouroDaEsquina.comprada = bool(dados.get("mapa_do_tesouro_da_esquina", false))
	AgendaDoCompromissoDoPonto.comprada = bool(dados.get("agenda_do_compromisso_do_ponto", false))
	FrascosDeOleoEssencialDoAdega.comprada = bool(dados.get("frascos_de_oleo_essencial_do_adega", false))
	CestoDePaoIntegralDoQuintal.comprada = bool(dados.get("cesto_de_pao_integral_do_quintal", false))
	GanchoDoChapeuDoPonto.comprada = bool(dados.get("gancho_do_chapeu_do_ponto", false))
	LixeiraDeReciclagemDaEsquina.comprada = bool(dados.get("lixeira_de_reciclagem_da_esquina", false))
	PanelaDeArrozDoBar.comprada = bool(dados.get("panela_de_arroz_do_bar", false))
	QuadroDeAvisosDoAdega.comprada = bool(dados.get("quadro_de_avisos_do_adega", false))
	CestoDeLixaDoQuintal.comprada = bool(dados.get("cesto_de_lixa_do_quintal", false))
	GanchoDoOleoDoBar.comprada = bool(dados.get("gancho_do_oleo_do_bar", false))
	MapaDaPraiaDaEsquina.comprada = bool(dados.get("mapa_da_praia_da_esquina", false))
	DiarioDeBordoDoPonto.comprada = bool(dados.get("diario_de_bordo_do_ponto", false))
	SaboneteiraDoChoaoDoAdega.comprada = bool(dados.get("saboneteira_do_choao_do_adega", false))
	PeneiraDoFareloDoForno.comprada = bool(dados.get("peneira_do_farelo_do_forno", false))
	SacolaDeFeiraDoPonto.comprada = bool(dados.get("sacola_de_feira_do_ponto", false))
	VaseDeFlorDoQuintal.comprada = bool(dados.get("vase_de_flor_do_quintal", false))
	TanqueDeDetergenteDoBar.comprada = bool(dados.get("tanque_de_detergente_do_bar", false))
	QuadroDeFotosDoAdega.comprada = bool(dados.get("quadro_de_fotos_do_adega", false))
	CestoDePaoDeMilhoDoQuintal.comprada = bool(dados.get("cesto_de_pao_de_milho_do_quintal", false))
	GarrafaDeAguardenteDoAdega.comprada = bool(dados.get("garrafa_de_aguardente_do_adega", false))
	CadeadoDoCanoDoPonto.comprada = bool(dados.get("cadeado_do_cano_do_ponto", false))
	VentosaDoVidroDaEsquina.comprada = bool(dados.get("ventosa_do_vidro_da_esquina", false))
	SaboneteDoChoaoDoQuintal.comprada = bool(dados.get("sabonete_do_choao_do_quintal", false))
	TabuletaDeRecadosDoPonto.comprada = bool(dados.get("tabuleta_de_recados_do_ponto", false))
	FrascosDeTemperoDoAdega.comprada = bool(dados.get("frascos_de_tempero_do_adega", false))
	BaldeDeDetergenteDoBar.comprada = bool(dados.get("balde_de_detergente_do_bar", false))
	RadioDaCozinhaDoQuintal.comprada = bool(dados.get("radio_da_cozinha_do_quintal", false))
	CestariaDoPaoDaEsquina.comprada = bool(dados.get("cestaria_do_pao_da_esquina", false))
	BalancaDeCozinhaDoQuintal.comprada = bool(dados.get("balanca_de_cozinha_do_quintal", false))
	CopoDeLeiteDoQuintal.comprada = bool(dados.get("copo_de_leite_do_quintal", false))
	PonchoDeChuvaDoPonto.comprada = bool(dados.get("poncho_de_chuva_do_ponto", false))
	PoteDeOleoDoBar.comprada = bool(dados.get("pote_de_oleo_do_bar", false))
	CestoDeLixoDaEsquina.comprada = bool(dados.get("cesto_de_lixo_da_esquina", false))
	QuadroDeHorariosDoPonto.comprada = bool(dados.get("quadro_de_horarios_do_ponto", false))
	PanelaDeSopasDoQuintal.comprada = bool(dados.get("panela_de_sopas_do_quintal", false))
	FrascoDeMelDoAdega.comprada = bool(dados.get("frasco_de_mel_do_adega", false))
	CestoDeRoupaDoPonto.comprada = bool(dados.get("cesto_de_roupa_do_ponto", false))
	BaldeDeAguaDoBar.comprada = bool(dados.get("balde_de_agua_do_bar", false))
	CestoDePaoDeQueijoDoQuintal.comprada = bool(dados.get("cesto_de_pao_de_queijo_do_quintal", false))
	CopoDeVinhoDoBar.comprada = bool(dados.get("copo_de_vinho_do_bar", false))
	MapaDoBairroDaEsquina.comprada = bool(dados.get("mapa_do_bairro_da_esquina", false))
	CadernoDeHorariosDoPonto.comprada = bool(dados.get("caderno_de_horarios_do_ponto", false))
	SaboneteiraDoLavaboDoQuintal.comprada = bool(dados.get("saboneteira_do_lavabo_do_quintal", false))
	FrascosDeErvasDoAdega.comprada = bool(dados.get("frascos_de_ervas_do_adega", false))
	BaldeDeAguaDaCozinha.comprada = bool(dados.get("balde_de_agua_da_cozinha", false))
	RadioDoQuintal.comprada = bool(dados.get("radio_do_quintal", false))
	TabuaDePicadaDoBar.comprada = bool(dados.get("tabua_de_picada_do_bar", false))
	VaseDeErvasDoQuintal.comprada = bool(dados.get("vase_de_ervas_do_quintal", false))
	CestoDePaoDeMilhoDoForno.comprada = bool(dados.get("cesto_de_pao_de_milho_do_forno", false))
	GarrafaDeAguaDoAdega.comprada = bool(dados.get("garrafa_de_agua_do_adega", false))
	CadeadoDoPortaoDoPonto.comprada = bool(dados.get("cadeado_do_portao_do_ponto", false))
	VentosaDoCartazDaEsquina.comprada = bool(dados.get("ventosa_do_cartaz_da_esquina", false))
	SaboneteiraDoBalcaoDoBar.comprada = bool(dados.get("saboneteira_do_balcao_do_bar", false))
	TabuletaDePrecosDoPonto.comprada = bool(dados.get("tabuleta_de_precos_do_ponto", false))
	FrascosDeErvasDoQuintal.comprada = bool(dados.get("frascos_de_ervas_do_quintal", false))
	BaldeDeLimpezaDoBar.comprada = bool(dados.get("balde_de_limpeza_do_bar", false))
	RadioDoBarDaEsquina.comprada = bool(dados.get("radio_do_bar_da_esquina", false))
	CestariaDeDocesDoQuintal.comprada = bool(dados.get("cestaria_de_doces_do_quintal", false))
	CestoDePaoDeMilhoDoPonto.comprada = bool(dados.get("cesto_de_pao_de_milho_do_ponto", false))
	GarrafaDeAguardenteDoBar.comprada = bool(dados.get("garrafa_de_aguardente_do_bar", false))
	CadeadoDoPortaoDaEsquina.comprada = bool(dados.get("cadeado_do_portao_da_esquina", false))
	VentosaDoCartazDoPonto.comprada = bool(dados.get("ventosa_do_cartaz_do_ponto", false))
	SaboneteiraDoLavaboDoBar.comprada = bool(dados.get("saboneteira_do_lavabo_do_bar", false))
	TabuletaDeRecadosDoAdega.comprada = bool(dados.get("tabuleta_de_recados_do_adega", false))
	FrascosDeErvasDoPonto.comprada = bool(dados.get("frascos_de_ervas_do_ponto", false))
	BaldeDeLimpezaDaCozinha.comprada = bool(dados.get("balde_de_limpeza_da_cozinha", false))
	RadioDoAdega.comprada = bool(dados.get("radio_do_adega", false))
	CestariaDeDocesDoBar.comprada = bool(dados.get("cestaria_de_doces_do_bar", false))
	FornoDePaoDoQuintal.comprada = bool(dados.get("forno_de_pao_do_quintal", false))
	GarrafaDeAguaDoBar.comprada = bool(dados.get("garrafa_de_agua_do_bar", false))
	CadeadoDoMuretaDaEsquina.comprada = bool(dados.get("cadeado_do_mureta_da_esquina", false))
	VentosaDoAvisoDoPonto.comprada = bool(dados.get("ventosa_do_aviso_do_ponto", false))
	SaboneteDeChoaoDoBar.comprada = bool(dados.get("sabonete_de_choao_do_bar", false))
	TabuletaDePrecosDaEsquina.comprada = bool(dados.get("tabuleta_de_precos_da_esquina", false))
	FrascosDeErvasDoBar.comprada = bool(dados.get("frascos_de_ervas_do_bar", false))
	BaldeDeLimpezaDaEsquina.comprada = bool(dados.get("balde_de_limpeza_da_esquina", false))
	RadioDoBar.comprada = bool(dados.get("radio_do_bar", false))
	CestariaDeDocesDaEsquina.comprada = bool(dados.get("cestaria_de_doces_da_esquina", false))
	FornoDePaoDoPonto.comprada = bool(dados.get("forno_de_pao_do_ponto", false))
	GarrafaDeAguaDoQuintal.comprada = bool(dados.get("garrafa_de_agua_do_quintal", false))
	CadeadoDoMuretaDoPonto.comprada = bool(dados.get("cadeado_do_mureta_do_ponto", false))
	VentosaDoAvisoDaEsquina.comprada = bool(dados.get("ventosa_do_aviso_da_esquina", false))
	SaboneteDeChoaoDoQuintal.comprada = bool(dados.get("sabonete_de_choao_do_quintal", false))
	TabuletaDePrecosDoAdega.comprada = bool(dados.get("tabuleta_de_precos_do_adega", false))
	FrascosDeErvasDaEsquina.comprada = bool(dados.get("frascos_de_ervas_da_esquina", false))
	BaldeDeLimpezaDoPonto.comprada = bool(dados.get("balde_de_limpeza_do_ponto", false))
	RadioDaCozinhaDoPonto.comprada = bool(dados.get("radio_da_cozinha_do_ponto", false))
	CestariaDeDocesDoPonto.comprada = bool(dados.get("cestaria_de_doces_do_ponto", false))
	PoteDeGeladoDoBar.comprada = bool(dados.get("pote_de_gelado_do_bar", false))
	CestoDeFrutasDoQuintal.comprada = bool(dados.get("cesto_de_frutas_do_quintal", false))
	MapaDoTesouroDoPonto.comprada = bool(dados.get("mapa_do_tesouro_do_ponto", false))
	CadeadoDoBaileDoPonto.comprada = bool(dados.get("cadeado_do_baile_do_ponto", false))
	VentosaDoAvisoDoBar.comprada = bool(dados.get("ventosa_do_aviso_do_bar", false))
	SaboneteDeChoaoDoPonto.comprada = bool(dados.get("sabonete_de_choao_do_ponto", false))
	TabuletaDePrecosDoBar.comprada = bool(dados.get("tabuleta_de_precos_do_bar", false))
	FrascosDeErvasDaCozinha.comprada = bool(dados.get("frascos_de_ervas_da_cozinha", false))
	BaldeDeLimpezaDoQuintal.comprada = bool(dados.get("balde_de_limpeza_do_quintal", false))
	RadioDaCozinhaDoBar.comprada = bool(dados.get("radio_da_cozinha_do_bar", false))
	PoteDeGeladoDoQuintal.comprada = bool(dados.get("pote_de_gelado_do_quintal", false))
	CestoDeFrutasDoBar.comprada = bool(dados.get("cesto_de_frutas_do_bar", false))
	MapaDoTesouroDoBar.comprada = bool(dados.get("mapa_do_tesouro_do_bar", false))
	CadeadoDoBaileDoBar.comprada = bool(dados.get("cadeado_do_baile_do_bar", false))
	VentosaDoAvisoDoQuintal.comprada = bool(dados.get("ventosa_do_aviso_do_quintal", false))
	SaboneteDeChoaoDoAdega.comprada = bool(dados.get("sabonete_de_choao_do_adega", false))
	TabuletaDePrecosDoQuintal.comprada = bool(dados.get("tabuleta_de_precos_do_quintal", false))
	PoteDeErvasDoBar.comprada = bool(dados.get("pote_de_ervas_do_bar", false))
	CestoDeLimpezaDoBar.comprada = bool(dados.get("cesto_de_limpeza_do_bar", false))
	RadioDaCozinhaDaEsquina.comprada = bool(dados.get("radio_da_cozinha_da_esquina", false))
	PoteDeGeladoDoPonto.comprada = bool(dados.get("pote_de_gelado_do_ponto", false))
	CestoDeFrutasDoAdega.comprada = bool(dados.get("cesto_de_frutas_do_adega", false))
	MapaDoTesouroDoQuintal.comprada = bool(dados.get("mapa_do_tesouro_do_quintal", false))
	CadeadoDoBaileDoAdega.comprada = bool(dados.get("cadeado_do_baile_do_adega", false))
	VentosaDoAvisoDoAdega.comprada = bool(dados.get("ventosa_do_aviso_do_adega", false))
	SaboneteDeChoaoDaEsquina.comprada = bool(dados.get("sabonete_de_choao_da_esquina", false))
	AvisoDePrecosDoAdega.comprada = bool(dados.get("aviso_de_precos_do_adega", false))
	PoteDeErvasDoQuintal.comprada = bool(dados.get("pote_de_ervas_do_quintal", false))
	CestoDeLimpezaDoAdega.comprada = bool(dados.get("cesto_de_limpeza_do_adega", false))
	RadioVelhoDoPonto.comprada = bool(dados.get("radio_velho_do_ponto", false))
	BandejaDeDocesDoBar.comprada = bool(dados.get("bandeja_de_doces_do_bar", false))
	CanecaDeLeiteDoQuintal.comprada = bool(dados.get("caneca_de_leite_do_quintal", false))
	LancheiraDoPonto.comprada = bool(dados.get("lancheira_do_ponto", false))
	PlacaDeNeonDaEsquina.comprada = bool(dados.get("placa_de_neon_da_esquina", false))
	TacaDeChopeDoBar.comprada = bool(dados.get("taca_de_chope_do_bar", false))
	PeneiraDeFarinhaDoQuintal.comprada = bool(dados.get("peneira_de_farinha_do_quintal", false))
	LanternaDoSalaoDoAdega.comprada = bool(dados.get("lanterna_do_salao_do_adega", false))
	BanquetaDeCouroDoPonto.comprada = bool(dados.get("banqueta_de_couro_do_ponto", false))
	MegafoneDaEsquina.comprada = bool(dados.get("megafone_da_esquina", false))
	CarrinhoDeComprasDaEsquina.comprada = bool(dados.get("carrinho_de_compras_da_esquina", false))
	BuleDeChaDoQuintal.comprada = bool(dados.get("bule_de_cha_do_quintal", false))
	PanelaDePressaoDoBar.comprada = bool(dados.get("panela_de_pressao_do_bar", false))
	CestoDePaoDaEsquina.comprada = bool(dados.get("cesto_de_pao_da_esquina", false))
	LampadaDeOleoDoAdega.comprada = bool(dados.get("lampada_de_oleo_do_adega", false))
	BancoDeTremDoPonto.comprada = bool(dados.get("banco_de_trem_do_ponto", false))
	PanoDeBocaDoBar.comprada = bool(dados.get("pano_de_boca_do_bar", false))
	CoadorDeCafeDoQuintal.comprada = bool(dados.get("coador_de_cafe_do_quintal", false))
	AmarelinhaDaEsquina.comprada = bool(dados.get("amarelinha_da_esquina", false))
	CestoDeRoupasDoQuintal.comprada = bool(dados.get("cesto_de_roupas_do_quintal", false))
	SinaleiraDoPonto.comprada = bool(dados.get("sinaleira_do_ponto", false))
	TabuaDeFriasDoBar.comprada = bool(dados.get("tabua_de_frias_do_bar", false))
	MoedorDePimentaDoBar.comprada = bool(dados.get("moedor_de_pimenta_do_bar", false))
	CestoDeJornalDaEsquina.comprada = bool(dados.get("cesto_de_jornal_da_esquina", false))
	CandeeiroDoAdega.comprada = bool(dados.get("candeeiro_do_adega", false))
	TorniqueteDoPonto.comprada = bool(dados.get("torniquete_do_ponto", false))
	RegadorDePlantasDoQuintal.comprada = bool(dados.get("regador_de_plantas_do_quintal", false))
	TesouraDePodaDoQuintal.comprada = bool(dados.get("tesoura_de_poda_do_quintal", false))
	SacolaDeComprasDaEsquina.comprada = bool(dados.get("sacola_de_compras_da_esquina", false))
	JarroDeSumoDoBar.comprada = bool(dados.get("jarro_de_sumo_do_bar", false))
	BalaoDeFestaDoAdega.comprada = bool(dados.get("balao_de_festa_do_adega", false))
	AbajurDoCantoDoBar.comprada = bool(dados.get("abajur_do_canto_do_bar", false))
	FormaDeBoloDoQuintal.comprada = bool(dados.get("forma_de_bolo_do_quintal", false))
	CaixoteDeLeiteDoPonto.comprada = bool(dados.get("caixote_de_leite_do_ponto", false))
	LequeDePalhaDaEsquina.comprada = bool(dados.get("leque_de_palha_da_esquina", false))
	GarrafaoDeAguaDoAdega.comprada = bool(dados.get("garrafao_de_agua_do_adega", false))
	CarimboDoPonto.comprada = bool(dados.get("carimbo_do_ponto", false))
	EnxadaDeJardimDoQuintal.comprada = bool(dados.get("enxada_de_jardim_do_quintal", false))
	GuardanapoDeLinhoDoBar.comprada = bool(dados.get("guardanapo_de_linho_do_bar", false))
	BancaDeRevistaDaEsquina.comprada = bool(dados.get("banca_de_revista_da_esquina", false))
	AlicateDoAdega.comprada = bool(dados.get("alicate_do_adega", false))
	CopoDeVidroDoBar.comprada = bool(dados.get("copo_de_vidro_do_bar", false))
	FruteiraDeBarroDoQuintal.comprada = bool(dados.get("fruteira_de_barro_do_quintal", false))
	BinoculoDoPonto.comprada = bool(dados.get("binoculo_do_ponto", false))
	PastelheiraDoBar.comprada = bool(dados.get("pastelheira_do_bar", false))
	CinzeiroDoAdega.comprada = bool(dados.get("cinzeiro_do_adega", false))
	BalancaDePadariaDoQuintal.comprada = bool(dados.get("balanca_de_padaria_do_quintal", false))
	PetecaDaEsquina.comprada = bool(dados.get("peteca_da_esquina", false))
	BuchaDeLimpezaDoAdega.comprada = bool(dados.get("bucha_de_limpeza_do_adega", false))
	RelogioDeParedeDoBar.comprada = bool(dados.get("relogio_de_parede_do_bar", false))
	CanecaTermicaDoPonto.comprada = bool(dados.get("caneca_termica_do_ponto", false))
	GamelaDeLavarDoQuintal.comprada = bool(dados.get("gamela_de_lavar_do_quintal", false))
	LousaDePrecosDoBar.comprada = bool(dados.get("lousa_de_precos_do_bar", false))
	PranchaDoPonto.comprada = bool(dados.get("prancha_do_ponto", false))
	PonchoDaEsquina.comprada = bool(dados.get("poncho_da_esquina", false))
	TorneiraDoAdega.comprada = bool(dados.get("torneira_do_adega", false))
	MoedorDeCafeDoQuintal.comprada = bool(dados.get("moedor_de_cafe_do_quintal", false))
	EstanteDeLivrosDoBar.comprada = bool(dados.get("estante_de_livros_do_bar", false))
	LixeiroDePapelDaEsquina.comprada = bool(dados.get("lixeiro_de_papel_da_esquina", false))
	BarrilDeChopeDoBar.comprada = bool(dados.get("barril_de_chope_do_bar", false))
	ExtintorDoPonto.comprada = bool(dados.get("extintor_do_ponto", false))
	TigelaDeSorveteDoBar.comprada = bool(dados.get("tigela_de_sorvete_do_bar", false))
	AssadeiraDePaoDoQuintal.comprada = bool(dados.get("assadeira_de_pao_do_quintal", false))
	BilheteiraDoPonto.comprada = bool(dados.get("bilheteira_do_ponto", false))
	TendaDaEsquina.comprada = bool(dados.get("tenda_da_esquina", false))
	BombonaDoAdega.comprada = bool(dados.get("bombona_do_adega", false))
	PenelaDeCozinharDoQuintal.comprada = bool(dados.get("penela_de_cozinhar_do_quintal", false))
	AbridorDeGarrafasDoBar.comprada = bool(dados.get("abridor_de_garrafas_do_bar", false))
	JornaleiroDaEsquina.comprada = bool(dados.get("jornaleiro_da_esquina", false))
	TermometroDoAdega.comprada = bool(dados.get("termometro_do_adega", false))
	CatracaDoPonto.comprada = bool(dados.get("catraca_do_ponto", false))
	PiresDeChaDoQuintal.comprada = bool(dados.get("pires_de_cha_do_quintal", false))
	EscorredorDePratosDoBar.comprada = bool(dados.get("escorredor_de_pratos_do_bar", false))
	PassadeiraDoPonto.comprada = bool(dados.get("passadeira_do_ponto", false))
	BoneDePalhaDaEsquina.comprada = bool(dados.get("bone_de_palha_da_esquina", false))
	DecanterDoAdega.comprada = bool(dados.get("decanter_do_adega", false))
	FiltroDeAguaDoQuintal.comprada = bool(dados.get("filtro_de_agua_do_quintal", false))
	ToalhaDeBocaDoBar.comprada = bool(dados.get("toalha_de_boca_do_bar", false))
	PortaJornalDaEsquina.comprada = bool(dados.get("porta_jornal_da_esquina", false))
	RoloDeFitaDoAdega.comprada = bool(dados.get("rolo_de_fita_do_adega", false))
	PlateiaDoPonto.comprada = bool(dados.get("plateia_do_ponto", false))
	ChaleiraDoQuintal.comprada = bool(dados.get("chaleira_do_quintal", false))
	TabuleiroDeDocesDoBar.comprada = bool(dados.get("tabuleiro_de_doces_do_bar", false))
	BalizaDoPonto.comprada = bool(dados.get("baliza_do_ponto", false))
	ImpermeavelDaEsquina.comprada = bool(dados.get("impermeavel_da_esquina", false))
	CaixoteDeVinhoDoAdega.comprada = bool(dados.get("caixote_de_vinho_do_adega", false))
	AmassadeiraDoQuintal.comprada = bool(dados.get("amassadeira_do_quintal", false))
	PanoDeCozinhaDoBar.comprada = bool(dados.get("pano_de_cozinha_do_bar", false))
	RevisteiroDaEsquina.comprada = bool(dados.get("revisteiro_da_esquina", false))
	BarometroDoAdega.comprada = bool(dados.get("barometro_do_adega", false))
	GuardaVolumeDoPonto.comprada = bool(dados.get("guarda_volume_do_ponto", false))
	SacaRolhasDoBar.comprada = bool(dados.get("saca_rolhas_do_bar", false))
	LeiteiraDoQuintal.comprada = bool(dados.get("leiteira_do_quintal", false))
	CarrinhoDeMalaDoPonto.comprada = bool(dados.get("carrinho_de_mala_do_ponto", false))
	CangaDaEsquina.comprada = bool(dados.get("canga_da_esquina", false))
	AmpolaDoAdega.comprada = bool(dados.get("ampola_do_adega", false))
	RodoDeLimpezaDoQuintal.comprada = bool(dados.get("rodo_de_limpeza_do_quintal", false))
	EscovaDeRoupasDoBar.comprada = bool(dados.get("escova_de_roupas_do_bar", false))
	AlmanaqueDaEsquina.comprada = bool(dados.get("almanaque_da_esquina", false))
	HigrometroDoAdega.comprada = bool(dados.get("higrometro_do_adega", false))
	ConsignaDoPonto.comprada = bool(dados.get("consigna_do_ponto", false))
	AbrelatasDoBar.comprada = bool(dados.get("abrelatas_do_bar", false))
	CacarolaDoQuintal.comprada = bool(dados.get("cacarola_do_quintal", false))
	BalancimDoPonto.comprada = bool(dados.get("balancim_do_ponto", false))
	SombrinhaDaEsquina.comprada = bool(dados.get("sombrinha_da_esquina", false))
	GarrafaDeVinhoDoAdega.comprada = bool(dados.get("garrafa_de_vinho_do_adega", false))
	VassouraDePalmaDoQuintal.comprada = bool(dados.get("vassoura_de_palma_do_quintal", false))
	DetergenteDoBar.comprada = bool(dados.get("detergente_do_bar", false))
	CalendarioDaEsquina.comprada = bool(dados.get("calendario_da_esquina", false))
	AnemometroDoAdega.comprada = bool(dados.get("anemometro_do_adega", false))
	ArmazemDoPonto.comprada = bool(dados.get("armazem_do_ponto", false))
	DestampadorDoBar.comprada = bool(dados.get("destampador_do_bar", false))
	TachoDeEnsopadoDoQuintal.comprada = bool(dados.get("tacho_de_ensopado_do_quintal", false))
	FarolDoPonto.comprada = bool(dados.get("farol_do_ponto", false))
	GuardaSolDaEsquina.comprada = bool(dados.get("guarda_sol_da_esquina", false))
	TaquilhaDoAdega.comprada = bool(dados.get("taquilha_do_adega", false))
	PaDoQuintal.comprada = bool(dados.get("pa_do_quintal", false))
	EsponjaDoBar.comprada = bool(dados.get("esponja_do_bar", false))
	AgendaDaEsquina.comprada = bool(dados.get("agenda_da_esquina", false))
	PluviometroDoAdega.comprada = bool(dados.get("pluviometro_do_adega", false))
	DepositoDoPonto.comprada = bool(dados.get("deposito_do_ponto", false))
	ChaveDeFendaDoBar.comprada = bool(dados.get("chave_de_fenda_do_bar", false))
	PanelaDeArrozDoQuintal.comprada = bool(dados.get("panela_de_arroz_do_quintal", false))
	HolofoteDoPonto.comprada = bool(dados.get("holofote_do_ponto", false))
	ToldoDeLonaDaEsquina.comprada = bool(dados.get("toldo_de_lona_da_esquina", false))
	PrateleiraDoAdega.comprada = bool(dados.get("prateleira_do_adega", false))
	ForquilhaDoQuintal.comprada = bool(dados.get("forquilha_do_quintal", false))
	PalhaDeAcoDoBar.comprada = bool(dados.get("palha_de_aco_do_bar", false))
	CadernoDaEsquina.comprada = bool(dados.get("caderno_da_esquina", false))
	UmidimetroDoAdega.comprada = bool(dados.get("umidimetro_do_adega", false))
	EstoqueDoPonto.comprada = bool(dados.get("estoque_do_ponto", false))
	ChaveInglesaDoBar.comprada = bool(dados.get("chave_inglesa_do_bar", false))
	PanelaDeFeijaoDoQuintal.comprada = bool(dados.get("panela_de_feijao_do_quintal", false))
	RefletorDoPonto.comprada = bool(dados.get("refletor_do_ponto", false))
	LonaDaEsquina.comprada = bool(dados.get("lona_da_esquina", false))
	GaveteiroDoAdega.comprada = bool(dados.get("gaveteiro_do_adega", false))
	EnxadaDeCavaDoQuintal.comprada = bool(dados.get("enxada_de_cava_do_quintal", false))
	PanosDeLimpezaDoBar.comprada = bool(dados.get("panos_de_limpeza_do_bar", false))
	BlocoDeNotasDaEsquina.comprada = bool(dados.get("bloco_de_notas_da_esquina", false))
	TermografoDoAdega.comprada = bool(dados.get("termografo_do_adega", false))
	InventarioDoPonto.comprada = bool(dados.get("inventario_do_ponto", false))
	ChaveDeEstrelaDoBar.comprada = bool(dados.get("chave_de_estrela_do_bar", false))
	PanelaDeSopaDoQuintal.comprada = bool(dados.get("panela_de_sopa_do_quintal", false))
	SpotDoPonto.comprada = bool(dados.get("spot_do_ponto", false))
	LonaDeProtecaoDaEsquina.comprada = bool(dados.get("lona_de_protecao_da_esquina", false))
	GavetaDoAdega.comprada = bool(dados.get("gaveta_do_adega", false))
	RasteloDeJardimDoQuintal.comprada = bool(dados.get("rastelo_de_jardim_do_quintal", false))
	PanosDePratoDoBar.comprada = bool(dados.get("panos_de_prato_do_bar", false))
	BlocoDeDesenhoDaEsquina.comprada = bool(dados.get("bloco_de_desenho_da_esquina", false))
	TermohigrigrafoDoAdega.comprada = bool(dados.get("termohigrigrafo_do_adega", false))
	ControleDeEstoqueDoPonto.comprada = bool(dados.get("controle_de_estoque_do_ponto", false))
	ChavePhillipsDoBar.comprada = bool(dados.get("chave_phillips_do_bar", false))
	PanelaDeMilhoDoQuintal.comprada = bool(dados.get("panela_de_milho_do_quintal", false))
	RefletorDeTetoDoPonto.comprada = bool(dados.get("refletor_de_teto_do_ponto", false))
	TarpDaEsquina.comprada = bool(dados.get("tarp_da_esquina", false))
	CompartimentoDoAdega.comprada = bool(dados.get("compartimento_do_adega", false))
	RasteloDeFolhasDoQuintal.comprada = bool(dados.get("rastelo_de_folhas_do_quintal", false))
	PanosDeCozinhaDoBar.comprada = bool(dados.get("panos_de_cozinha_do_bar", false))
	BlocoDeAnotacoesDaEsquina.comprada = bool(dados.get("bloco_de_anotacoes_da_esquina", false))
	HigrigrafoDoAdega.comprada = bool(dados.get("higrigrafo_do_adega", false))
	ControleDeAcessoDoPonto.comprada = bool(dados.get("controle_de_acesso_do_ponto", false))
	ChaveDeBocaDoBar.comprada = bool(dados.get("chave_de_boca_do_bar", false))
	PanelaDeErvilhaDoQuintal.comprada = bool(dados.get("panela_de_ervilha_do_quintal", false))
	RefletorDeParedeDoPonto.comprada = bool(dados.get("refletor_de_parede_do_ponto", false))
	TarpDeLonaDaEsquina.comprada = bool(dados.get("tarp_de_lona_da_esquina", false))
	CompartimentoDeGarrafasDoAdega.comprada = bool(dados.get("compartimento_de_garrafas_do_adega", false))
	RasteloDeTerreiroDoQuintal.comprada = bool(dados.get("rastelo_de_terreiro_do_quintal", false))
	PanosDeMesaDoBar.comprada = bool(dados.get("panos_de_mesa_do_bar", false))
	BlocoDeRecadosDaEsquina.comprada = bool(dados.get("bloco_de_recados_da_esquina", false))
	HigrigrafoDeParedeDoAdega.comprada = bool(dados.get("higrigrafo_de_parede_do_adega", false))
	ControleDePortariaDoPonto.comprada = bool(dados.get("controle_de_portaria_do_ponto", false))
	ChaveAllenDoBar.comprada = bool(dados.get("chave_allen_do_bar", false))
	PanelaDeLentilhaDoQuintal.comprada = bool(dados.get("panela_de_lentilha_do_quintal", false))
	RefletorDeChaoDoPonto.comprada = bool(dados.get("refletor_de_chao_do_ponto", false))
	TarpDeProtecaoDaEsquina.comprada = bool(dados.get("tarp_de_protecao_da_esquina", false))
	CompartimentoDeAcessoriosDoAdega.comprada = bool(dados.get("compartimento_de_acessorios_do_adega", false))
	RasteloDeCanteiroDoQuintal.comprada = bool(dados.get("rastelo_de_canteiro_do_quintal", false))
	PanosDeBocaDoBar.comprada = bool(dados.get("panos_de_boca_do_bar", false))
	BlocoDeMensagensDaEsquina.comprada = bool(dados.get("bloco_de_mensagens_da_esquina", false))
	HigrigrafoDeTetoDoAdega.comprada = bool(dados.get("higrigrafo_de_teto_do_adega", false))
	ControleDeHorariosDoPonto.comprada = bool(dados.get("controle_de_horarios_do_ponto", false))
	ChaveDePorcaDoBar.comprada = bool(dados.get("chave_de_porca_do_bar", false))
	PanelaDeGraoDeBicoDoQuintal.comprada = bool(dados.get("panela_de_grao_de_bico_do_quintal", false))
	RefletorDeBancadaDoPonto.comprada = bool(dados.get("refletor_de_bancada_do_ponto", false))
	TarpDeChuvaDaEsquina.comprada = bool(dados.get("tarp_de_chuva_da_esquina", false))
	CompartimentoDeRolhasDoAdega.comprada = bool(dados.get("compartimento_de_rolhas_do_adega", false))
	RasteloDeHortaDoQuintal.comprada = bool(dados.get("rastelo_de_horta_do_quintal", false))
	EscovaDeLimpezaDoBar.comprada = bool(dados.get("escova_de_limpeza_do_bar", false))
	BlocoDeLembretesDaEsquina.comprada = bool(dados.get("bloco_de_lembretes_da_esquina", false))
	HigrigrafoDeChaoDoAdega.comprada = bool(dados.get("higrigrafo_de_chao_do_adega", false))
	ControleDeFluxoDoPonto.comprada = bool(dados.get("controle_de_fluxo_do_ponto", false))
	ChaveTorxDoBar.comprada = bool(dados.get("chave_torx_do_bar", false))
	PanelaDeFeijaoBrancoDoQuintal.comprada = bool(dados.get("panela_de_feijao_branco_do_quintal", false))
	RefletorDeBalcaoDoPonto.comprada = bool(dados.get("refletor_de_balcao_do_ponto", false))
	TarpDeVentoDaEsquina.comprada = bool(dados.get("tarp_de_vento_da_esquina", false))
	CompartimentoDeTampasDoAdega.comprada = bool(dados.get("compartimento_de_tampas_do_adega", false))
	RasteloDeVasosDoQuintal.comprada = bool(dados.get("rastelo_de_vasos_do_quintal", false))
	EsponjaDeAcoDoBar.comprada = bool(dados.get("esponja_de_aco_do_bar", false))
	BlocoDePautaDaEsquina.comprada = bool(dados.get("bloco_de_pauta_da_esquina", false))
	HigrigrafoDeBalcaoDoAdega.comprada = bool(dados.get("higrigrafo_de_balcao_do_adega", false))
	ControleDeFilaDoPonto.comprada = bool(dados.get("controle_de_fila_do_ponto", false))
	ChaveDeTorxDoBar.comprada = bool(dados.get("chave_de_torx_do_bar", false))
	PanelaDeFeijaoCariocaDoQuintal.comprada = bool(dados.get("panela_de_feijao_carioca_do_quintal", false))
	RefletorDeGuicheDoPonto.comprada = bool(dados.get("refletor_de_guiche_do_ponto", false))
	TarpDeSolDaEsquina.comprada = bool(dados.get("tarp_de_sol_da_esquina", false))
	CompartimentoDeCapsulasDoAdega.comprada = bool(dados.get("compartimento_de_capsulas_do_adega", false))
	RasteloDeMudasDoQuintal.comprada = bool(dados.get("rastelo_de_mudas_do_quintal", false))
	EsponjaDeLimpezaDoBar.comprada = bool(dados.get("esponja_de_limpeza_do_bar", false))
	QuadroDeRecadosDaEsquina.comprada = bool(dados.get("quadro_de_recados_da_esquina", false))
	HigrigrafoDeGuicheDoAdega.comprada = bool(dados.get("higrigrafo_de_guiche_do_adega", false))
	ControleDeEmbarqueDoPonto.comprada = bool(dados.get("controle_de_embarque_do_ponto", false))
	ChaveSextavadaDoBar.comprada = bool(dados.get("chave_sextavada_do_bar", false))
	PanelaDeFeijaoFradinhoDoQuintal.comprada = bool(dados.get("panela_de_feijao_fradinho_do_quintal", false))
	RefletorDeMesaDoPonto.comprada = bool(dados.get("refletor_de_mesa_do_ponto", false))
	TarpDeTempestadeDaEsquina.comprada = bool(dados.get("tarp_de_tempestade_da_esquina", false))
	CompartimentoDeBicosDoAdega.comprada = bool(dados.get("compartimento_de_bicos_do_adega", false))
	RasteloDeSementeirasDoQuintal.comprada = bool(dados.get("rastelo_de_sementeiras_do_quintal", false))
	BuchaDeAcoDoBar.comprada = bool(dados.get("bucha_de_aco_do_bar", false))
	MuralDeRecadosDaEsquina.comprada = bool(dados.get("mural_de_recados_da_esquina", false))
	HigrigrafoDeMesaDoAdega.comprada = bool(dados.get("higrigrafo_de_mesa_do_adega", false))
	ControleDeDesembarqueDoPonto.comprada = bool(dados.get("controle_de_desembarque_do_ponto", false))
	ChavePhilipsDoBar.comprada = bool(dados.get("chave_philips_do_bar", false))
	PanelaDeFeijaoCaupiDoQuintal.comprada = bool(dados.get("panela_de_feijao_caupi_do_quintal", false))
	RefletorDeFarolDoPonto.comprada = bool(dados.get("refletor_de_farol_do_ponto", false))
	TarpDeTemporalDaEsquina.comprada = bool(dados.get("tarp_de_temporal_da_esquina", false))
	CompartimentoDeValvulasDoAdega.comprada = bool(dados.get("compartimento_de_valvulas_do_adega", false))
	RasteloDePlantioDoQuintal.comprada = bool(dados.get("rastelo_de_plantio_do_quintal", false))
	BuchaDeLimpezaDoBar.comprada = bool(dados.get("bucha_de_limpeza_do_bar", false))
	CadernetaDeRecadosDaEsquina.comprada = bool(dados.get("caderneta_de_recados_da_esquina", false))
	HigrigrafoDePortaDoAdega.comprada = bool(dados.get("higrigrafo_de_porta_do_adega", false))
	ControleDeTransitoDoPonto.comprada = bool(dados.get("controle_de_transito_do_ponto", false))
	AlicateDeBicoDoBar.comprada = bool(dados.get("alicate_de_bico_do_bar", false))
	PanelaoDoQuintal.comprada = bool(dados.get("panelao_do_quintal", false))
	LamparaDoPonto.comprada = bool(dados.get("lampara_do_ponto", false))
	CapaDeProtecaoDaEsquina.comprada = bool(dados.get("capa_de_protecao_da_esquina", false))
	ArmarioDoAdega.comprada = bool(dados.get("armario_do_adega", false))
	RegadorDeMudasDoQuintal.comprada = bool(dados.get("regador_de_mudas_do_quintal", false))
	SaboneteDeLimpezaDoBar.comprada = bool(dados.get("sabonete_de_limpeza_do_bar", false))
	LousaDeRecadosDaEsquina.comprada = bool(dados.get("lousa_de_recados_da_esquina", false))
	ClimometroDoAdega.comprada = bool(dados.get("climometro_do_adega", false))
	FluxometroDoPonto.comprada = bool(dados.get("fluxometro_do_ponto", false))
	AbridorDeLatasDoBar.comprada = bool(dados.get("abridor_de_latas_do_bar", false))
	PanelaDeVaporDoQuintal.comprada = bool(dados.get("panela_de_vapor_do_quintal", false))
	LampadaDeTetoDoPonto.comprada = bool(dados.get("lampada_de_teto_do_ponto", false))
	CapaDeTemporalDaEsquina.comprada = bool(dados.get("capa_de_temporal_da_esquina", false))
	ArmarioDeVinhosDoAdega.comprada = bool(dados.get("armario_de_vinhos_do_adega", false))
	RegadorDeHortaDoQuintal.comprada = bool(dados.get("regador_de_horta_do_quintal", false))
	SaboneteLiquidoDoBar.comprada = bool(dados.get("sabonete_liquido_do_bar", false))
	LousaDeMensagensDaEsquina.comprada = bool(dados.get("lousa_de_mensagens_da_esquina", false))
	ClimometroDeParedeDoAdega.comprada = bool(dados.get("climometro_de_parede_do_adega", false))
	FluxometroDePortariaDoPonto.comprada = bool(dados.get("fluxometro_de_portaria_do_ponto", false))
	SacaLatasDoBar.comprada = bool(dados.get("saca_latas_do_bar", false))
	PanelaDeCozimentoDoQuintal.comprada = bool(dados.get("panela_de_cozimento_do_quintal", false))
	LampadaDeParedeDoPonto.comprada = bool(dados.get("lampada_de_parede_do_ponto", false))
	PonchoDeProtecaoDaEsquina.comprada = bool(dados.get("poncho_de_protecao_da_esquina", false))
	ArmarioDeGarrafasDoAdega.comprada = bool(dados.get("armario_de_garrafas_do_adega", false))
	RegadorDeJardimDoQuintal.comprada = bool(dados.get("regador_de_jardim_do_quintal", false))
	SaboneteEmBarraDoBar.comprada = bool(dados.get("sabonete_em_barra_do_bar", false))
	LousaDeAnotacoesDaEsquina.comprada = bool(dados.get("lousa_de_anotacoes_da_esquina", false))
	ClimometroDeTetoDoAdega.comprada = bool(dados.get("climometro_de_teto_do_adega", false))
	FluxometroDeAcessoDoPonto.comprada = bool(dados.get("fluxometro_de_acesso_do_ponto", false))
	TiraRolhasDoBar.comprada = bool(dados.get("tira_rolhas_do_bar", false))
	PanelaDeFervuraDoQuintal.comprada = bool(dados.get("panela_de_fervura_do_quintal", false))
	LampadaDeChaoDoPonto.comprada = bool(dados.get("lampada_de_chao_do_ponto", false))
	PonchoDeChuvaDaEsquina.comprada = bool(dados.get("poncho_de_chuva_da_esquina", false))
	ArmarioDeTampasDoAdega.comprada = bool(dados.get("armario_de_tampas_do_adega", false))
	RegadorDeVasosDoQuintal.comprada = bool(dados.get("regador_de_vasos_do_quintal", false))
	SaboneteDeGlicerinaDoBar.comprada = bool(dados.get("sabonete_de_glicerina_do_bar", false))
	LousaDeLembretesDaEsquina.comprada = bool(dados.get("lousa_de_lembretes_da_esquina", false))
	ClimometroDeChaoDoAdega.comprada = bool(dados.get("climometro_de_chao_do_adega", false))
	FluxometroDeSaidaDoPonto.comprada = bool(dados.get("fluxometro_de_saida_do_ponto", false))
	BalcaoDeAtendimentoDoBar.comprada = bool(dados.get("balcao_de_atendimento_do_bar", false))
	CadeadoDeFerramentasDoQuintal.comprada = bool(dados.get("cadeado_de_ferramentas_do_quintal", false))
	EscadaDeManutencaoDoPonto.comprada = bool(dados.get("escada_de_manutencao_do_ponto", false))
	BandejaDeServicosDaEsquina.comprada = bool(dados.get("bandeja_de_servicos_da_esquina", false))
	GuardaChuvaDoAdega.comprada = bool(dados.get("guarda_chuva_do_adega", false))
	OrganizadorDeCabosDoBar.comprada = bool(dados.get("organizador_de_cabos_do_bar", false))
	CrivoDeFarinhaDoQuintal.comprada = bool(dados.get("crivo_de_farinha_do_quintal", false))
	SinaleiraDeEmbarqueDoPonto.comprada = bool(dados.get("sinaleira_de_embarque_do_ponto", false))
	LetreiroDePrecosDaEsquina.comprada = bool(dados.get("letreiro_de_precos_da_esquina", false))
	TermometroDeConservacaoDoAdega.comprada = bool(dados.get("termometro_de_conservacao_do_adega", false))
	TorneiraDeLimaoDoBar.comprada = bool(dados.get("torneira_de_limao_do_bar", false))
	PrensaDeErvasDoQuintal.comprada = bool(dados.get("prensa_de_ervas_do_quintal", false))
	GuicheDePassagensDoPonto.comprada = bool(dados.get("guiche_de_passagens_do_ponto", false))
	ArrastaoDeRedesDaEsquina.comprada = bool(dados.get("arrastao_de_redes_da_esquina", false))
	DesumidificadorDeArDoAdega.comprada = bool(dados.get("desumidificador_de_ar_do_adega", false))
	MoedorDeCanelaDoBar.comprada = bool(dados.get("moedor_de_canela_do_bar", false))
	EnxadaDeCanteiroDoQuintal.comprada = bool(dados.get("enxada_de_canteiro_do_quintal", false))
	TorniqueteDeEmbarqueDoPonto.comprada = bool(dados.get("torniquete_de_embarque_do_ponto", false))
	CaboDeBandeiraDaEsquina.comprada = bool(dados.get("cabo_de_bandeira_da_esquina", false))
	GeladeiraDeLaticiniosDoAdega.comprada = bool(dados.get("geladeira_de_laticinios_do_adega", false))
	EspremedorDeLaranjasDoBar.comprada = bool(dados.get("espremedor_de_laranjas_do_bar", false))
	ReguaDeMedidaDoQuintal.comprada = bool(dados.get("regua_de_medida_do_quintal", false))
	CatracaDePortaoDoPonto.comprada = bool(dados.get("catraca_de_portao_do_ponto", false))
	MastroDeBandeiraDaEsquina.comprada = bool(dados.get("mastro_de_bandeira_da_esquina", false))
	AquecedorDeAguaDoAdega.comprada = bool(dados.get("aquecedor_de_agua_do_adega", false))
	MoinhoDeCafeDoBar.comprada = bool(dados.get("moinho_de_cafe_do_bar", false))
	ForquilhaDeJardimDoQuintal.comprada = bool(dados.get("forquilha_de_jardim_do_quintal", false))
	CancelasDeAcessoDoPonto.comprada = bool(dados.get("cancelas_de_acesso_do_ponto", false))
	EstecaDeSinalizacaoDaEsquina.comprada = bool(dados.get("esteca_de_sinalizacao_da_esquina", false))
	ClimatizadorDeVinhosDoAdega.comprada = bool(dados.get("climatizador_de_vinhos_do_adega", false))
	CoadorDePapelDoBar.comprada = bool(dados.get("coador_de_papel_do_bar", false))
	PaDeJardinagemDoQuintal.comprada = bool(dados.get("pa_de_jardinagem_do_quintal", false))
	GuicheDeInfoDoPonto.comprada = bool(dados.get("guiche_de_info_do_ponto", false))
	FaixaDeAnunciosDaEsquina.comprada = bool(dados.get("faixa_de_anuncios_da_esquina", false))
	ResfriadorDeAguaDoAdega.comprada = bool(dados.get("resfriador_de_agua_do_adega", false))
	MoinhoDePimentadoDoBar.comprada = bool(dados.get("moinho_de_pimentado_do_bar", false))
	RegadorDeMudasDoQuintalLote3883.comprada = bool(dados.get("regador_de_mudas_do_quintal_3883", false))
	GuardaVolumeDoPontoLote3884.comprada = bool(dados.get("guarda_volume_do_ponto_3884", false))
	PainelDeAvisosDaEsquina.comprada = bool(dados.get("painel_de_avisos_da_esquina", false))
	TermostatoDeCavaDoAdega.comprada = bool(dados.get("termostato_de_cava_do_adega", false))
	FiltroDeChaDoBar.comprada = bool(dados.get("filtro_de_cha_do_bar", false))
	PeneiraDeFareloDoQuintal.comprada = bool(dados.get("peneira_de_farelo_do_quintal", false))
	GuicheDeBagagemDoPonto.comprada = bool(dados.get("guiche_de_bagagem_do_ponto", false))
	FaixaDePrecosDaEsquina.comprada = bool(dados.get("faixa_de_precos_da_esquina", false))
	ResfriadorDeVinhosDoAdega.comprada = bool(dados.get("resfriador_de_vinhos_do_adega", false))
	MoedorDeNozMoscadaDoBar.comprada = bool(dados.get("moedor_de_noz_moscada_do_bar", false))
	ForquilhaDeCanteiroDoQuintal.comprada = bool(dados.get("forquilha_de_canteiro_do_quintal", false))
	GuicheDeEmbarqueDoPonto.comprada = bool(dados.get("guiche_de_embarque_do_ponto", false))
	PainelDePrecosDaEsquina.comprada = bool(dados.get("painel_de_precos_da_esquina", false))
	TermostatoDeGarrafasDoAdega.comprada = bool(dados.get("termostato_de_garrafas_do_adega", false))
	CoadorDeErvasDoBar.comprada = bool(dados.get("coador_de_ervas_do_bar", false))
	PeneiraDeSubstratoDoQuintal.comprada = bool(dados.get("peneira_de_substrato_do_quintal", false))
	GuicheDePassagemDoPonto.comprada = bool(dados.get("guiche_de_passagem_do_ponto", false))
	FaixaDeOfertasDaEsquina.comprada = bool(dados.get("faixa_de_ofertas_da_esquina", false))
	ResfriadorDeCervejasDoAdega.comprada = bool(dados.get("resfriador_de_cervejas_do_adega", false))
	MoedorDeCravoDoBar.comprada = bool(dados.get("moedor_de_cravo_do_bar", false))
	ForquilhaDeVasosDoQuintal.comprada = bool(dados.get("forquilha_de_vasos_do_quintal", false))
	GuicheDeHorariosDoPonto.comprada = bool(dados.get("guiche_de_horarios_do_ponto", false))
	PainelDeOfertasDaEsquina.comprada = bool(dados.get("painel_de_ofertas_da_esquina", false))
	TermostatoDeQueijosDoAdega.comprada = bool(dados.get("termostato_de_queijos_do_adega", false))
	CoadorDeFrutasDoBar.comprada = bool(dados.get("coador_de_frutas_do_bar", false))
	PeneiraDeAreiaDoQuintal.comprada = bool(dados.get("peneira_de_areia_do_quintal", false))
	GuicheDeAtendimentoDoPonto.comprada = bool(dados.get("guiche_de_atendimento_do_ponto", false))
	FaixaDePromocoesDaEsquina.comprada = bool(dados.get("faixa_de_promocoes_da_esquina", false))
	ResfriadorDeSucosDoAdega.comprada = bool(dados.get("resfriador_de_sucos_do_adega", false))
	MoedorDePimentaDoBarLote3912.comprada = bool(dados.get("moedor_de_pimenta_do_bar_3912", false))
	ForquilhaDeCanteirosDoQuintal.comprada = bool(dados.get("forquilha_de_canteiros_do_quintal", false))
	GuicheDeEmbarquesDoPonto.comprada = bool(dados.get("guiche_de_embarques_do_ponto", false))
	PainelDePromocoesDaEsquina.comprada = bool(dados.get("painel_de_promocoes_da_esquina", false))
	TermostatoDeVinhosDoAdega.comprada = bool(dados.get("termostato_de_vinhos_do_adega", false))
	CoadorDeChaDoBar.comprada = bool(dados.get("coador_de_cha_do_bar", false))
	PeneiraDeTerraDoQuintal.comprada = bool(dados.get("peneira_de_terra_do_quintal", false))
	GuicheDePassageirosDoPonto.comprada = bool(dados.get("guiche_de_passageiros_do_ponto", false))
	FaixaDeDestaquesDaEsquina.comprada = bool(dados.get("faixa_de_destaques_da_esquina", false))
	ResfriadorDeAguaDoAdegaLote3921.comprada = bool(dados.get("resfriador_de_agua_do_adega_3921", false))
	MoedorDeErvasDoBar.comprada = bool(dados.get("moedor_de_ervas_do_bar", false))
	ForquilhaDeMudasDoQuintal.comprada = bool(dados.get("forquilha_de_mudas_do_quintal", false))
	GuicheDeVoltasDoPonto.comprada = bool(dados.get("guiche_de_voltas_do_ponto", false))
	PainelDeDestaquesDaEsquina.comprada = bool(dados.get("painel_de_destaques_da_esquina", false))
	TermostatoDeCervejasDoAdega.comprada = bool(dados.get("termostato_de_cervejas_do_adega", false))
	CoadorDeLimaoDoBar.comprada = bool(dados.get("coador_de_limao_do_bar", false))
	PeneiraDeErvasDoQuintal.comprada = bool(dados.get("peneira_de_ervas_do_quintal", false))
	CatracaDeEmbarqueDoPonto.comprada = bool(dados.get("catraca_de_embarque_do_ponto", false))
	FaixaDeAvisosDaEsquina.comprada = bool(dados.get("faixa_de_avisos_da_esquina", false))
	ResfriadorDeLeiteDoAdega.comprada = bool(dados.get("resfriador_de_leite_do_adega", false))
	MoedorDeGengibreDoBar.comprada = bool(dados.get("moedor_de_gengibre_do_bar", false))
	ForquilhaDeErvasDoQuintal.comprada = bool(dados.get("forquilha_de_ervas_do_quintal", false))
	GuicheDeHorarioDoPonto.comprada = bool(dados.get("guiche_de_horario_do_ponto", false))
	PainelDeRecadosDaEsquina.comprada = bool(dados.get("painel_de_recados_da_esquina", false))
	TermostatoDeLeiteDoAdega.comprada = bool(dados.get("termostato_de_leite_do_adega", false))
	CoadorDeGengibreDoBar.comprada = bool(dados.get("coador_de_gengibre_do_bar", false))
	PeneiraDeFolhasDoQuintal.comprada = bool(dados.get("peneira_de_folhas_do_quintal", false))
	CatracaDePassagemDoPonto.comprada = bool(dados.get("catraca_de_passagem_do_ponto", false))
	FaixaDeRecadosDaEsquina.comprada = bool(dados.get("faixa_de_recados_da_esquina", false))
	ResfriadorDeQueijosDoAdega.comprada = bool(dados.get("resfriador_de_queijos_do_adega", false))
	MoedorDeLimaoDoBar.comprada = bool(dados.get("moedor_de_limao_do_bar", false))
	ForquilhaDeFolhasDoQuintal.comprada = bool(dados.get("forquilha_de_folhas_do_quintal", false))
	CatracaDeSaidaDoPonto.comprada = bool(dados.get("catraca_de_saida_do_ponto", false))
	PainelDeMensagensDaEsquina.comprada = bool(dados.get("painel_de_mensagens_da_esquina", false))
	TermostatoDeSucosDoAdega.comprada = bool(dados.get("termostato_de_sucos_do_adega", false))
	CoadorDeCravoDoBar.comprada = bool(dados.get("coador_de_cravo_do_bar", false))
	PeneiraDeRaizesDoQuintal.comprada = bool(dados.get("peneira_de_raizes_do_quintal", false))
	CatracaDeEntradaDoPonto.comprada = bool(dados.get("catraca_de_entrada_do_ponto", false))
	FaixaDeMensagensDaEsquina.comprada = bool(dados.get("faixa_de_mensagens_da_esquina", false))
	ResfriadorDeManteigaDoAdega.comprada = bool(dados.get("resfriador_de_manteiga_do_adega", false))
	MoedorDeNozDoBar.comprada = bool(dados.get("moedor_de_noz_do_bar", false))
	ForquilhaDeRaizesDoQuintal.comprada = bool(dados.get("forquilha_de_raizes_do_quintal", false))
	CatracaDeRetornoDoPonto.comprada = bool(dados.get("catraca_de_retorno_do_ponto", false))
	PainelDeComunicadosDaEsquina.comprada = bool(dados.get("painel_de_comunicados_da_esquina", false))
	TermostatoDeManteigaDoAdega.comprada = bool(dados.get("termostato_de_manteiga_do_adega", false))
	CoadorDeNozDoBar.comprada = bool(dados.get("coador_de_noz_do_bar", false))
	PeneiraDeCascasDoQuintal.comprada = bool(dados.get("peneira_de_cascas_do_quintal", false))
	CatracaDeAcessoDoPonto.comprada = bool(dados.get("catraca_de_acesso_do_ponto", false))
	FaixaDeComunicadosDaEsquina.comprada = bool(dados.get("faixa_de_comunicados_da_esquina", false))
	ResfriadorDeIogurteDoAdega.comprada = bool(dados.get("resfriador_de_iogurte_do_adega", false))
	MoedorDeCascasDoBar.comprada = bool(dados.get("moedor_de_cascas_do_bar", false))
	ForquilhaDeCascasDoQuintal.comprada = bool(dados.get("forquilha_de_cascas_do_quintal", false))
	GuicheDeRetornoDoPonto.comprada = bool(dados.get("guiche_de_retorno_do_ponto", false))
	PainelDeInformacoesDaEsquina.comprada = bool(dados.get("painel_de_informacoes_da_esquina", false))
	TermostatoDeIogurteDoAdega.comprada = bool(dados.get("termostato_de_iogurte_do_adega", false))
	CoadorDeCascasDoBar.comprada = bool(dados.get("coador_de_cascas_do_bar", false))
	PeneiraDeSementesDoQuintal.comprada = bool(dados.get("peneira_de_sementes_do_quintal", false))
	CatracaDeAtendimentoDoPonto.comprada = bool(dados.get("catraca_de_atendimento_do_ponto", false))
	FaixaDeInformacoesDaEsquina.comprada = bool(dados.get("faixa_de_informacoes_da_esquina", false))
	ResfriadorDeOvosDoAdega.comprada = bool(dados.get("resfriador_de_ovos_do_adega", false))
	MoedorDeSementesDoBar.comprada = bool(dados.get("moedor_de_sementes_do_bar", false))
	ForquilhaDeSementesDoQuintal.comprada = bool(dados.get("forquilha_de_sementes_do_quintal", false))
	GuicheDeSaidaDoPonto.comprada = bool(dados.get("guiche_de_saida_do_ponto", false))
	PainelDeNoticiasDaEsquina.comprada = bool(dados.get("painel_de_noticias_da_esquina", false))
	TermostatoDeOvosDoAdega.comprada = bool(dados.get("termostato_de_ovos_do_adega", false))
	CoadorDeSementesDoBar.comprada = bool(dados.get("coador_de_sementes_do_bar", false))
	PeneiraDeFibrasDoQuintal.comprada = bool(dados.get("peneira_de_fibras_do_quintal", false))
	CatracaDeFilaDoPonto.comprada = bool(dados.get("catraca_de_fila_do_ponto", false))
	FaixaDeNoticiasDaEsquina.comprada = bool(dados.get("faixa_de_noticias_da_esquina", false))
	ResfriadorDeCremeDoAdega.comprada = bool(dados.get("resfriador_de_creme_do_adega", false))
	MoedorDeFibrasDoBar.comprada = bool(dados.get("moedor_de_fibras_do_bar", false))
	ForquilhaDeFibrasDoQuintal.comprada = bool(dados.get("forquilha_de_fibras_do_quintal", false))
	GuicheDeFilaDoPonto.comprada = bool(dados.get("guiche_de_fila_do_ponto", false))
	MuralDeRecadosDaEsquinaLote3985.comprada = bool(dados.get("mural_de_recados_da_esquina_3985", false))
	TermostatoDeCremeDoAdega.comprada = bool(dados.get("termostato_de_creme_do_adega", false))
	CoadorDeFibrasDoBar.comprada = bool(dados.get("coador_de_fibras_do_bar", false))
	PeneiraDeResiduosDoQuintal.comprada = bool(dados.get("peneira_de_residuos_do_quintal", false))
	CatracaDePrioridadeDoPonto.comprada = bool(dados.get("catraca_de_prioridade_do_ponto", false))
	MuralDeInformacoesDaEsquina.comprada = bool(dados.get("mural_de_informacoes_da_esquina", false))
	ResfriadorDeRequeijaoDoAdega.comprada = bool(dados.get("resfriador_de_requeijao_do_adega", false))
	MoedorDeGraosDoBar.comprada = bool(dados.get("moedor_de_graos_do_bar", false))
	ForquilhaDeResiduosDoQuintal.comprada = bool(dados.get("forquilha_de_residuos_do_quintal", false))
	GuicheDePrioridadeDoPonto.comprada = bool(dados.get("guiche_de_prioridade_do_ponto", false))
	MuralDeNoticiasDaEsquina.comprada = bool(dados.get("mural_de_noticias_da_esquina", false))
	TermostatoDeRequeijaoDoAdega.comprada = bool(dados.get("termostato_de_requeijao_do_adega", false))
	CoadorDeGraosDoBar.comprada = bool(dados.get("coador_de_graos_do_bar", false))
	PeneiraDeGraosDoQuintal.comprada = bool(dados.get("peneira_de_graos_do_quintal", false))
	CatracaDeEmergenciaDoPonto.comprada = bool(dados.get("catraca_de_emergencia_do_ponto", false))
	MuralDeComunicadosDaEsquina.comprada = bool(dados.get("mural_de_comunicados_da_esquina", false))
	ResfriadorDeRicotaDoAdega.comprada = bool(dados.get("resfriador_de_ricota_do_adega", false))
	MoedorDeCafeDoBar.comprada = bool(dados.get("moedor_de_cafe_do_bar", false))
	ForquilhaDeGraosDoQuintal.comprada = bool(dados.get("forquilha_de_graos_do_quintal", false))
	GuicheDeEmergenciaDoPonto.comprada = bool(dados.get("guiche_de_emergencia_do_ponto", false))
	MuralDeAvisosDaEsquina.comprada = bool(dados.get("mural_de_avisos_da_esquina", false))
	TermostatoDeRicotaDoAdega.comprada = bool(dados.get("termostato_de_ricota_do_adega", false))
	CoadorDeArrozDoBar.comprada = bool(dados.get("coador_de_arroz_do_bar", false))
	PeneiraDeMilhoDoQuintal.comprada = bool(dados.get("peneira_de_milho_do_quintal", false))
	CatracaDePassageirosDoPonto.comprada = bool(dados.get("catraca_de_passageiros_do_ponto", false))
	MuralDeAvisosDaEsquinaLote4010.comprada = bool(dados.get("mural_de_avisos_da_esquina_4010", false))
	ResfriadorDeRicotaDoAdegaLote4011.comprada = bool(dados.get("resfriador_de_ricota_do_adega_4011", false))
	MoedorDeArrozDoBar.comprada = bool(dados.get("moedor_de_arroz_do_bar", false))
	ForquilhaDeMilhoDoQuintal.comprada = bool(dados.get("forquilha_de_milho_do_quintal", false))
	GuicheDePassageirosDoPontoLote4014.comprada = bool(dados.get("guiche_de_passageiros_do_ponto_4014", false))
	MuralDeComunicadosDaEsquinaLote4015.comprada = bool(dados.get("mural_de_comunicados_da_esquina_4015", false))
	TermostatoDeRicotaDoAdegaLote4016.comprada = bool(dados.get("termostato_de_ricota_do_adega_4016", false))
	CoadorDeFeijaoDoBar.comprada = bool(dados.get("coador_de_feijao_do_bar", false))
	PeneiraDeTrigoDoQuintal.comprada = bool(dados.get("peneira_de_trigo_do_quintal", false))
	CatracaDeEmbarqueDoPontoLote4019.comprada = bool(dados.get("catraca_de_embarque_do_ponto_4019", false))
	MuralDeNoticiasDaEsquinaLote4020.comprada = bool(dados.get("mural_de_noticias_da_esquina_4020", false))
	ResfriadorDeQueijoDoAdega.comprada = bool(dados.get("resfriador_de_queijo_do_adega", false))
	MoedorDeFeijaoDoBar.comprada = bool(dados.get("moedor_de_feijao_do_bar", false))
	ForquilhaDeTrigoDoQuintal.comprada = bool(dados.get("forquilha_de_trigo_do_quintal", false))
	GuicheDeEmbarqueDoPontoLote4024.comprada = bool(dados.get("guiche_de_embarque_do_ponto_4024", false))
	FaixaDeNoticiasDaEsquinaLote4025.comprada = bool(dados.get("faixa_de_noticias_da_esquina_4025", false))
	TermostatoDeQueijoDoAdega.comprada = bool(dados.get("termostato_de_queijo_do_adega", false))
	CoadorDeTrigoDoBar.comprada = bool(dados.get("coador_de_trigo_do_bar", false))
	PeneiraDeFeijaoDoQuintal.comprada = bool(dados.get("peneira_de_feijao_do_quintal", false))
	CatracaDeRetornoDoPontoLote4029.comprada = bool(dados.get("catraca_de_retorno_do_ponto_4029", false))
	FaixaDeNoticiasDaEsquinaLote4030.comprada = bool(dados.get("faixa_de_noticias_da_esquina_4030", false))
	ResfriadorDeIogurteDoAdegaLote4031.comprada = bool(dados.get("resfriador_de_iogurte_do_adega_4031", false))
	MoedorDeTrigoDoBar.comprada = bool(dados.get("moedor_de_trigo_do_bar", false))
	ForquilhaDeFeijaoDoQuintal.comprada = bool(dados.get("forquilha_de_feijao_do_quintal", false))
	GuicheDeRetornoDoPontoLote4034.comprada = bool(dados.get("guiche_de_retorno_do_ponto_4034", false))
	MuralDeAvisosDaEsquinaLote4035.comprada = bool(dados.get("mural_de_avisos_da_esquina_4035", false))
	TermostatoDeIogurteDoAdegaLote4036.comprada = bool(dados.get("termostato_de_iogurte_do_adega_4036", false))
	CoadorDeMilhoDoBar.comprada = bool(dados.get("coador_de_milho_do_bar", false))
	PeneiraDeArrozDoQuintal.comprada = bool(dados.get("peneira_de_arroz_do_quintal", false))
	CatracaDePassageirosDoPontoLote4039.comprada = bool(dados.get("catraca_de_passageiros_do_ponto_4039", false))
	MuralDeComunicadosDaEsquinaLote4040.comprada = bool(dados.get("mural_de_comunicados_da_esquina_4040", false))
	ResfriadorDeManteigaDoAdegaLote4041.comprada = bool(dados.get("resfriador_de_manteiga_do_adega_4041", false))
	MoedorDeMilhoDoBar.comprada = bool(dados.get("moedor_de_milho_do_bar", false))
	ForquilhaDeArrozDoQuintal.comprada = bool(dados.get("forquilha_de_arroz_do_quintal", false))
	GuicheDePassageirosDoPontoLote4044.comprada = bool(dados.get("guiche_de_passageiros_do_ponto_4044", false))
	FaixaDeComunicadosDaEsquinaLote4045.comprada = bool(dados.get("faixa_de_comunicados_da_esquina_4045", false))
	TermostatoDeManteigaDoAdegaLote4046.comprada = bool(dados.get("termostato_de_manteiga_do_adega_4046", false))
	CoadorDeAveiaDoBar.comprada = bool(dados.get("coador_de_aveia_do_bar", false))
	PeneiraDeCevadaDoQuintal.comprada = bool(dados.get("peneira_de_cevada_do_quintal", false))
	CatracaDeEmbarqueDoPontoLote4049.comprada = bool(dados.get("catraca_de_embarque_do_ponto_4049", false))
	MuralDeNoticiasDaEsquinaLote4050.comprada = bool(dados.get("mural_de_noticias_da_esquina_4050", false))
	ResfriadorDeQueijoDoAdegaLote4051.comprada = bool(dados.get("resfriador_de_queijo_do_adega_4051", false))
	MoedorDeAveiaDoBar.comprada = bool(dados.get("moedor_de_aveia_do_bar", false))
	ForquilhaDeCevadaDoQuintal.comprada = bool(dados.get("forquilha_de_cevada_do_quintal", false))
	GuicheDeEmbarqueDoPontoLote4054.comprada = bool(dados.get("guiche_de_embarque_do_ponto_4054", false))
	MuralDeNoticiasDaEsquinaLote4055.comprada = bool(dados.get("mural_de_noticias_da_esquina_4055", false))
	TermostatoDeQueijoDoAdegaLote4056.comprada = bool(dados.get("termostato_de_queijo_do_adega_4056", false))
	CoadorDeQuinoaDoBar.comprada = bool(dados.get("coador_de_quinoa_do_bar", false))
	PeneiraDeLinhoDoQuintal.comprada = bool(dados.get("peneira_de_linho_do_quintal", false))
	CatracaDeEmbarqueDoPontoLote4059.comprada = bool(dados.get("catraca_de_embarque_do_ponto_4059", false))
	MuralDeNoticiasDaEsquinaLote4060.comprada = bool(dados.get("mural_de_noticias_da_esquina_4060", false))
	ResfriadorDeQueijoDoAdegaLote4061.comprada = bool(dados.get("resfriador_de_queijo_do_adega_4061", false))
	MoedorDeQuinoaDoBar.comprada = bool(dados.get("moedor_de_quinoa_do_bar", false))
	ForquilhaDeLinhoDoQuintal.comprada = bool(dados.get("forquilha_de_linho_do_quintal", false))
	GuicheDeEmbarqueDoPontoLote4064.comprada = bool(dados.get("guiche_de_embarque_do_ponto_4064", false))
	MuralDeNoticiasDaEsquinaLote4065.comprada = bool(dados.get("mural_de_noticias_da_esquina_4065", false))
	TermostatoDeQueijoDoAdegaLote4066.comprada = bool(dados.get("termostato_de_queijo_do_adega_4066", false))
	CoadorDeChiaDoBar.comprada = bool(dados.get("coador_de_chia_do_bar", false))
	PeneiraDeQuinoaDoQuintal.comprada = bool(dados.get("peneira_de_quinoa_do_quintal", false))
	CatracaDeEmbarqueDoPontoLote4069.comprada = bool(dados.get("catraca_de_embarque_do_ponto_4069", false))
	MuralDeNoticiasDaEsquinaLote4070.comprada = bool(dados.get("mural_de_noticias_da_esquina_4070", false))
	ResfriadorDeQueijoDoAdegaLote4071.comprada = bool(dados.get("resfriador_de_queijo_do_adega_4071", false))
	MoedorDeChiaDoBar.comprada = bool(dados.get("moedor_de_chia_do_bar", false))
	ForquilhaDeQuinoaDoQuintal.comprada = bool(dados.get("forquilha_de_quinoa_do_quintal", false))
	GuicheDeEmbarqueDoPontoLote4074.comprada = bool(dados.get("guiche_de_embarque_do_ponto_4074", false))
	MuralDeNoticiasDaEsquinaLote4075.comprada = bool(dados.get("mural_de_noticias_da_esquina_4075", false))
	TermostatoDeQueijoDoAdegaLote4076.comprada = bool(dados.get("termostato_de_queijo_do_adega_4076", false))
	CoadorDeArrozDoBarLote4077.comprada = bool(dados.get("coador_de_arroz_do_bar_4077", false))
	PeneiraDeFeijaoDoQuintalLote4078.comprada = bool(dados.get("peneira_de_feijao_do_quintal_4078", false))
	CatracaDeEmbarqueDoPontoLote4079.comprada = bool(dados.get("catraca_de_embarque_do_ponto_4079", false))
	MuralDeNoticiasDaEsquinaLote4080.comprada = bool(dados.get("mural_de_noticias_da_esquina_4080", false))
	ResfriadorDeQueijoDaAdega.comprada = bool(dados.get("resfriador_de_queijo_da_adega", false))
	MoedorDeCevadaDoBar.comprada = bool(dados.get("moedor_de_cevada_do_bar", false))
	ForquilhaDeQuinoaDoQuintalLote4083.comprada = bool(dados.get("forquilha_de_quinoa_do_quintal_4083", false))
	GuicheDeEmbarqueDoPontoLote4084.comprada = bool(dados.get("guiche_de_embarque_do_ponto_4084", false))
	FaixaDeNoticiasDaEsquinaLote4085.comprada = bool(dados.get("faixa_de_noticias_da_esquina_4085", false))
	TermostatoDeQueijoDaAdega.comprada = bool(dados.get("termostato_de_queijo_da_adega", false))
	CoadorDeFeijaoDoBarLote4087.comprada = bool(dados.get("coador_de_feijao_do_bar_4087", false))
	PeneiraDeTrigoDoQuintalLote4088.comprada = bool(dados.get("peneira_de_trigo_do_quintal_4088", false))
	CatracaDePassageirosDoPontoLote4089.comprada = bool(dados.get("catraca_de_passageiros_do_ponto_4089", false))
	MuralDeAvisosDaEsquinaLote4090.comprada = bool(dados.get("mural_de_avisos_da_esquina_4090", false))
	ResfriadorDeIogurteDaAdega.comprada = bool(dados.get("resfriador_de_iogurte_da_adega", false))
	MoedorDeQuinoaDoBarLote4092.comprada = bool(dados.get("moedor_de_quinoa_do_bar_4092", false))
	ForquilhaDeLinhoDoQuintalLote4093.comprada = bool(dados.get("forquilha_de_linho_do_quintal_4093", false))
	GuicheDePassageirosDoPontoLote4094.comprada = bool(dados.get("guiche_de_passageiros_do_ponto_4094", false))
	FaixaDeAvisosDaEsquinaLote4095.comprada = bool(dados.get("faixa_de_avisos_da_esquina_4095", false))
	TermostatoDeIogurteDaAdega.comprada = bool(dados.get("termostato_de_iogurte_da_adega", false))
	CoadorDeTrigoDoBarLote4097.comprada = bool(dados.get("coador_de_trigo_do_bar_4097", false))
	PeneiraDeMilhoDoQuintalLote4098.comprada = bool(dados.get("peneira_de_milho_do_quintal_4098", false))
	CatracaDeRetornoDoPontoLote4099.comprada = bool(dados.get("catraca_de_retorno_do_ponto_4099", false))
	MuralDeComunicadosDaEsquinaLote4100.comprada = bool(dados.get("mural_de_comunicados_da_esquina_4100", false))
	ResfriadorDeManteigaDaAdega.comprada = bool(dados.get("resfriador_de_manteiga_da_adega", false))
	MoedorDeLinhoDoBar.comprada = bool(dados.get("moedor_de_linho_do_bar", false))
	ForquilhaDeChiaDoQuintal.comprada = bool(dados.get("forquilha_de_chia_do_quintal", false))
	GuicheDeRetornoDoPontoLote4104.comprada = bool(dados.get("guiche_de_retorno_do_ponto_4104", false))
	FaixaDeComunicadosDaEsquinaLote4105.comprada = bool(dados.get("faixa_de_comunicados_da_esquina_4105", false))
	TermostatoDeManteigaDaAdega.comprada = bool(dados.get("termostato_de_manteiga_da_adega", false))
	CoadorDeMilhoDoBarLote4107.comprada = bool(dados.get("coador_de_milho_do_bar_4107", false))
	PeneiraDeAveiaDoQuintal.comprada = bool(dados.get("peneira_de_aveia_do_quintal", false))
	CatracaDeFilaDoPontoLote4109.comprada = bool(dados.get("catraca_de_fila_do_ponto_4109", false))
	MuralDeInformacoesDaEsquinaLote4110.comprada = bool(dados.get("mural_de_informacoes_da_esquina_4110", false))
	ResfriadorDeRicotaDaAdega.comprada = bool(dados.get("resfriador_de_ricota_da_adega", false))
	MoedorDeChiaDoBarLote4112.comprada = bool(dados.get("moedor_de_chia_do_bar_4112", false))
	ForquilhaDeMilhoDoQuintalLote4113.comprada = bool(dados.get("forquilha_de_milho_do_quintal_4113", false))
	GuicheDeFilaDoPontoLote4114.comprada = bool(dados.get("guiche_de_fila_do_ponto_4114", false))
	FaixaDeInformacoesDaEsquinaLote4115.comprada = bool(dados.get("faixa_de_informacoes_da_esquina_4115", false))
	TermostatoDeRicotaDaAdega.comprada = bool(dados.get("termostato_de_ricota_da_adega", false))
	CoadorDeAveiaDoBarLote4117.comprada = bool(dados.get("coador_de_aveia_do_bar_4117", false))
	PeneiraDeCevadaDoQuintalLote4118.comprada = bool(dados.get("peneira_de_cevada_do_quintal_4118", false))
	CatracaDePrioridadeDoPontoLote4119.comprada = bool(dados.get("catraca_de_prioridade_do_ponto_4119", false))
	MuralDeRecadosDaEsquinaLote4120.comprada = bool(dados.get("mural_de_recados_da_esquina_4120", false))
	ResfriadorDeCremeDaAdega.comprada = bool(dados.get("resfriador_de_creme_da_adega", false))
	MoedorDeMilhoDoBarLote4122.comprada = bool(dados.get("moedor_de_milho_do_bar_4122", false))
	ForquilhaDeArrozDoQuintalLote4123.comprada = bool(dados.get("forquilha_de_arroz_do_quintal_4123", false))
	GuicheDePrioridadeDoPontoLote4124.comprada = bool(dados.get("guiche_de_prioridade_do_ponto_4124", false))
	FaixaDeRecadosDaEsquinaLote4125.comprada = bool(dados.get("faixa_de_recados_da_esquina_4125", false))
	TermostatoDeCremeDaAdega.comprada = bool(dados.get("termostato_de_creme_da_adega", false))
	CoadorDeCevadaDoBar.comprada = bool(dados.get("coador_de_cevada_do_bar", false))
	PeneiraDeQuinoaDoQuintalLote4128.comprada = bool(dados.get("peneira_de_quinoa_do_quintal_4128", false))
	CatracaDeEmbarqueDoPontoLote4129.comprada = bool(dados.get("catraca_de_embarque_do_ponto_4129", false))
	MuralDeNoticiasDaEsquinaLote4130.comprada = bool(dados.get("mural_de_noticias_da_esquina_4130", false))
	ResfriadorDeQueijoDaAdegaLote4131.comprada = bool(dados.get("resfriador_de_queijo_da_adega_4131", false))
	MoedorDeArrozDoBarLote4132.comprada = bool(dados.get("moedor_de_arroz_do_bar_4132", false))
	ForquilhaDeFeijaoDoQuintalLote4133.comprada = bool(dados.get("forquilha_de_feijao_do_quintal_4133", false))
	GuicheDeEmbarqueDoPontoLote4134.comprada = bool(dados.get("guiche_de_embarque_do_ponto_4134", false))
	FaixaDeNoticiasDaEsquinaLote4135.comprada = bool(dados.get("faixa_de_noticias_da_esquina_4135", false))
	TermostatoDeQueijoDaAdegaLote4136.comprada = bool(dados.get("termostato_de_queijo_da_adega_4136", false))
	CoadorDeQuinoaDoBarLote4137.comprada = bool(dados.get("coador_de_quinoa_do_bar_4137", false))
	PeneiraDeLinhoDoQuintalLote4138.comprada = bool(dados.get("peneira_de_linho_do_quintal_4138", false))
	CatracaDePassageirosDoPontoLote4139.comprada = bool(dados.get("catraca_de_passageiros_do_ponto_4139", false))
	MuralDeAvisosDaEsquinaLote4140.comprada = bool(dados.get("mural_de_avisos_da_esquina_4140", false))
	ResfriadorDeIogurteDaAdegaLote4141.comprada = bool(dados.get("resfriador_de_iogurte_da_adega_4141", false))
	MoedorDeFeijaoDoBarLote4142.comprada = bool(dados.get("moedor_de_feijao_do_bar_4142", false))
	ForquilhaDeTrigoDoQuintalLote4143.comprada = bool(dados.get("forquilha_de_trigo_do_quintal_4143", false))
	GuicheDePassageirosDoPontoLote4144.comprada = bool(dados.get("guiche_de_passageiros_do_ponto_4144", false))
	FaixaDeAvisosDaEsquinaLote4145.comprada = bool(dados.get("faixa_de_avisos_da_esquina_4145", false))
	TermostatoDeIogurteDaAdegaLote4146.comprada = bool(dados.get("termostato_de_iogurte_da_adega_4146", false))
	Calor.nivel = clampf(float(dados.get("calor", 0.0)), 0.0, Calor.LIMITE_MAXIMO)
	Bicos.nivel = int(dados.get("bicos_nivel", 0))
	Bicos.feitos_no_nivel = int(dados.get("bicos_feitos", 0))
	_recarregar_memoria(dados.get("clientes_memoria", {}))
	Clientela.reputacao = int(dados.get("clientes_reputacao", 0))
	Clientela.vendas_na_rua = int(dados.get("clientes_vendas_rua", 0))
	Clientela.total_vendas = int(dados.get("clientes_total_vendas", 0))
	_recarregar_contratados(dados.get("crew_contracts", dados.get("gangue_contratados", {})))
	PontoFumeway.fundou_algum = bool(dados.get("ponto_fundou_algum", false))
	Comendador.alianca = bool(dados.get("comendador_alianca", false))
	Comendador.respeito = int(dados.get("comendador_respeito", 0))
	Comendador.cidade_sabidamente_dele = bool(dados.get("comendador_cidade_dele", false))
	DaMare.pressao = clampf(float(dados.get("mare_pressao", 0.0)), 0.0, 100.0)
	DaMare.dominada = bool(dados.get("mare_dominada", false))
	DaMare.temporada_fechada = bool(dados.get("mare_temporada_fechada", false))
	Temporadas.numero = maxi(int(dados.get("temporada", 1)), 1)
	CidadeViva.hora = clampf(float(dados.get("v6_hora", 12.0)), 0.0, 23.0)
	CidadeViva.dia = maxi(int(dados.get("v6_dia", 1)), 1)
	CidadeViva.clima = str(dados.get("v6_clima", "sol"))
	if not CidadeViva.CLIMAS.has(CidadeViva.clima):
		CidadeViva.clima = "sol"
	CidadeViva.area_atual = str(dados.get("v6_area", "esquina"))
	if not CidadeViva.AREAS.has(CidadeViva.area_atual):
		CidadeViva.area_atual = "esquina"
	CidadeViva.acoes = maxi(int(dados.get("v6_acoes", 0)), 0)
	var v6_reputacao: Variant = dados.get("v6_reputacao", {})
	if typeof(v6_reputacao) == TYPE_DICTIONARY:
		for area in CidadeViva.AREAS:
			CidadeViva.reputacao[area] = clampi(int(v6_reputacao.get(area, 0)), 0, 100)
	SerraDaCidade.nivel = clampi(int(dados.get("serra_nivel", 0)), 0, SerraDaCidade.MISSOES.size())
	SerraDaCidade.reputacao = maxi(int(dados.get("serra_reputacao", 0)), 0)
	SerraDaCidade.concluidas = maxi(int(dados.get("serra_concluidas", 0)), 0)
	SerraDaCidade.missao_ativa = clampi(int(dados.get("serra_missao_ativa", -1)), -1, SerraDaCidade.MISSOES.size() - 1)
	SerraDaCidade.conversa_atual = clampi(int(dados.get("serra_conversa", 0)), 0, SerraDaCidade.CONVERSAS.size() - 1)
	var serra_conversadas: Variant = dados.get("serra_conversadas", {})
	if typeof(serra_conversadas) == TYPE_DICTIONARY:
		SerraDaCidade.conversadas.clear()
		for chave in serra_conversadas:
			SerraDaCidade.conversadas[str(chave)] = bool(serra_conversadas[chave])
	SerraDaCidade.conversa_aberta = bool(dados.get("serra_conversa_aberta", false))
	var serra_secundarias: Variant = dados.get("serra_secundarias", {})
	if typeof(serra_secundarias) == TYPE_DICTIONARY:
		MissoesSecundariasDaSerra.concluidas.clear()
		for chave in serra_secundarias:
			MissoesSecundariasDaSerra.concluidas[str(chave)] = bool(serra_secundarias[chave])
	SerraDaCidade.entregas_concluidas = maxi(int(dados.get("serra_entregas", 0)), 0)
	FarolDaSerra.comprado = bool(dados.get("farol_serra", false))
	MapaMiranteSerra.comprado = bool(dados.get("mapa_mirante", false))
	VendedoraDaSerra.comprada = bool(dados.get("vendedora_serra", false))
	GerenteDaFaccao.ativo = bool(dados.get("gerente_ativo", false))
	GerenteDaFaccao.lucro_total = maxi(int(dados.get("gerente_lucro", 0)), 0)
	GerenteDaFaccao.vendas_arma = maxi(int(dados.get("gerente_vendas_arma", 0)), 0)
	GuerraDaFaccao.vitorias_smoke = maxi(int(dados.get("pvp_smoke", 0)), 0)
	GuerraDaFaccao.vitorias_damare = maxi(int(dados.get("pvp_damare", 0)), 0)
	Policial.orgao = "NPD"
	Policial.patente = "Recruta"
	Policial.funcao = "Patrulha"
	Policial.definir_poste(
		str(dados.get("policia_orgao", "NPD")),
		str(dados.get("policia_patente", "Recruta")),
		str(dados.get("policia_funcao", "Patrulha"))
	)
	HierarquiaDeChefaos.alianca = str(dados.get("chefaos_alianca", ""))
	if not HierarquiaDeChefaos.CHEFAOS.has(HierarquiaDeChefaos.alianca):
		HierarquiaDeChefaos.alianca = ""
	var chefaos_estoque: Variant = dados.get("chefaos_estoque", {})
	if typeof(chefaos_estoque) == TYPE_DICTIONARY:
		for tipo in HierarquiaDeChefaos.estoque:
			HierarquiaDeChefaos.estoque[tipo] = maxi(int(chefaos_estoque.get(tipo, 0)), 0)
	var chefaos_missao: Variant = dados.get("chefaos_missao", {})
	HierarquiaDeChefaos.missao_atual = {}
	if typeof(chefaos_missao) == TYPE_DICTIONARY:
		for chave in chefaos_missao:
			HierarquiaDeChefaos.missao_atual[str(chave)] = chefaos_missao[chave]
	HierarquiaDeChefaos.missoes_concluidas = maxi(int(dados.get("chefaos_missoes", 0)), 0)
	HierarquiaDeChefaos.respeito = maxi(int(dados.get("chefaos_respeito", 0)), 0)
	HierarquiaDeChefaos.lado_final = str(dados.get("chefaos_lado_final", ""))
	if not HierarquiaDeChefaos.lado_final.is_empty() and not HierarquiaDeChefaos.CHEFAOS.has(HierarquiaDeChefaos.lado_final):
		HierarquiaDeChefaos.lado_final = ""
	HierarquiaDeChefaos.trabalhadores_contratados.clear()
	var chefaos_trabalhadores: Variant = dados.get("chefaos_trabalhadores", {})
	if typeof(chefaos_trabalhadores) == TYPE_DICTIONARY:
		for id in HierarquiaDeChefaos.TRABALHADORES:
			HierarquiaDeChefaos.trabalhadores_contratados[id] = bool(chefaos_trabalhadores.get(id, false))
	HierarquiaDeChefaos.trabalhos_atribuidos.clear()
	var chefaos_atribuicoes: Variant = dados.get("chefaos_atribuicoes", {})
	if typeof(chefaos_atribuicoes) == TYPE_DICTIONARY:
		for id in HierarquiaDeChefaos.TRABALHADORES:
			var trabalho := str(chefaos_atribuicoes.get(id, ""))
			if HierarquiaDeChefaos.TRABALHOS.has(trabalho) and HierarquiaDeChefaos.TRABALHADORES[id]["trabalhos"].has(trabalho):
				HierarquiaDeChefaos.trabalhos_atribuidos[id] = trabalho
	HierarquiaDeChefaos.trabalhos_feitos.clear()
	var chefaos_trabalhos_feitos: Variant = dados.get("chefaos_trabalhos_feitos", {})
	if typeof(chefaos_trabalhos_feitos) == TYPE_DICTIONARY:
		for id in HierarquiaDeChefaos.TRABALHADORES:
			HierarquiaDeChefaos.trabalhos_feitos[id] = maxi(int(chefaos_trabalhos_feitos.get(id, 0)), 0)
	SmokeNPC.inventario.clear()
	var smoke_inventario: Variant = dados.get("smoke_inventario", {})
	if typeof(smoke_inventario) == TYPE_DICTIONARY:
		for item_id in SmokeNPC.ITENS:
			var quantidade_item := maxi(int(smoke_inventario.get(item_id, 0)), 0)
			if quantidade_item > 0:
				SmokeNPC.inventario[item_id] = quantidade_item
	SmokeNPC.modificacoes.clear()
	var smoke_modificacoes: Variant = dados.get("smoke_modificacoes", {})
	if typeof(smoke_modificacoes) == TYPE_DICTIONARY:
		for arma in smoke_modificacoes:
			var nome_arma := ArsenalDaCidade.canonicalizar(str(arma))
			var accesorio := str(smoke_modificacoes[arma])
			if ArsenalDaCidade.pode_acoplar(nome_arma, accesorio, 1):
				SmokeNPC.modificacoes[nome_arma] = accesorio
	SmokeNPC.empregos_feitos.clear()
	var smoke_empregos: Variant = dados.get("smoke_empregos", {})
	if typeof(smoke_empregos) == TYPE_DICTIONARY:
		for npc_id in SmokeNPC.NPCS:
			var quantidade_emprego := maxi(int(smoke_empregos.get(npc_id, 0)), 0)
			if quantidade_emprego > 0:
				SmokeNPC.empregos_feitos[npc_id] = quantidade_emprego
	ElencoSemirrealista.indice = clampi(int(dados.get("elenco_indice", 0)), 0, ElencoSemirrealista.MODELOS.size() - 1)
	DesafiosDiarios.dia = maxi(int(dados.get("desafios_dia", 1)), 1)
	DesafiosDiarios.sequencia = maxi(int(dados.get("desafios_sequencia", 0)), 0)
	var desafios_progresso: Variant = dados.get("desafios_progresso", {})
	if typeof(desafios_progresso) == TYPE_DICTIONARY:
		for desafio in DesafiosDiarios.DESAFIOS:
			var desafio_id := str(desafio["id"])
			DesafiosDiarios.progresso[desafio_id] = clampi(int(desafios_progresso.get(desafio_id, 0)), 0, int(desafio["alvo"]))
	var desafios_reclamadas: Variant = dados.get("desafios_reclamadas", {})
	if typeof(desafios_reclamadas) == TYPE_DICTIONARY:
		for desafio in DesafiosDiarios.DESAFIOS:
			var reclamada_id := str(desafio["id"])
			DesafiosDiarios.reclamadas[reclamada_id] = bool(desafios_reclamadas.get(reclamada_id, false))
	CampanhaDaBrisa.capitulo = clampi(int(dados.get("campanha_capitulo", 0)), 0, CampanhaDaBrisa.CAPITULOS.size())
	CampanhaDaBrisa.concluidos = maxi(int(dados.get("campanha_concluidos", 0)), 0)
	CampanhaDaBrisa.respeito = maxi(int(dados.get("campanha_respeito", 0)), 0)
	var campanha_escolhas: Variant = dados.get("campanha_escolhas", {})
	if typeof(campanha_escolhas) == TYPE_DICTIONARY:
		CampanhaDaBrisa.escolhas.clear()
		for chave in campanha_escolhas:
			CampanhaDaBrisa.escolhas[str(chave)] = str(campanha_escolhas[chave])
	CampanhaDaBrisa.opcao_ativa = str(dados.get("campanha_opcao_ativa", ""))
	if not ["A", "B", ""].has(CampanhaDaBrisa.opcao_ativa):
		CampanhaDaBrisa.opcao_ativa = ""
	var diario_salvo: Variant = dados.get("campanha_diario", {})
	if typeof(diario_salvo) == TYPE_DICTIONARY:
		CampanhaDaBrisa.entradas.clear()
		for chave in diario_salvo:
			CampanhaDaBrisa.entradas[str(chave)] = bool(diario_salvo[chave])
	var lar_up: Variant = dados.get("lar_upgrades", {})
	if typeof(lar_up) == TYPE_DICTIONARY:
		LarDoNino.upgrades.clear()
		for chave in lar_up:
			LarDoNino.upgrades[str(chave)] = bool(lar_up[chave])
	var finais: Variant = dados.get("finais", {})
	if typeof(finais) == TYPE_DICTIONARY:
		FinalDaBrisa.finais.clear()
		for chave in finais:
			FinalDaBrisa.finais[str(chave)] = bool(finais[chave])
	FinalDaBrisa.inicio_cadeia = bool(dados.get("inicio_cadeia", false))
	var vinc: Variant = dados.get("bonds", dados.get("vinculos", {}))
	if typeof(vinc) == TYPE_DICTIONARY:
		Vinculos.niveis.clear()
		for chave in vinc:
			var nome_v := Gangue.nome_canonico(str(chave))
			Vinculos.niveis[nome_v] = int(vinc[chave])
	Moradias.atual = str(dados.get("moradia", "trailer"))
	GaragemDoNino.carro_comprado = bool(dados.get("garagem_carro", false))
	GaragemDoNino.motor_aprimorado = bool(dados.get("garagem_motor", false))
	GaragemDoNino.som_instalado = bool(dados.get("garagem_som", false))
	GaragemDoNino.pecas_adicionais.clear()
	var garage_pecas: Variant = dados.get("garagem_pecas", {})
	if typeof(garage_pecas) == TYPE_DICTIONARY:
		for peca in GaragemDoNino.PRECO_PECAS:
			if bool(garage_pecas.get(peca, false)):
				GaragemDoNino.pecas_adicionais[peca] = true
	Veiculos.carregar_estados(dados.get("veiculos_estados", {}))
	GaragemDaCidade.carregar_save(dados.get("garagem_cidade", {}))
	var garagem_cidade := get_node_or_null("../GaragemDaCidade")
	if garagem_cidade != null:
		garagem_cidade.call_deferred("_recolocar_carros")
	Investigacao.carregar_save(dados.get("investigacao", {}))
	ContratosIlegais.carregar_save(dados.get("contratos_ilegais", {}))
	CorridasIlegais.carregar_save(dados.get("corridas_ilegais", {}))
	ClubeDaLuta.carregar_save(dados.get("clube_da_luta", {}))
	LeiloesDaCidade.carregar_save(dados.get("leiloes", {}))
	if GaragemDoNino.carro_comprado:
		var garagem := get_node_or_null("../GaragemDoNino")
		if garagem != null:
			garagem.call_deferred("_recolocar_carro")
	FiadoDoCorredor.divida = maxi(int(dados.get("fiado_divida", 0)), 0)
	FiadoDoCorredor.principal = maxi(int(dados.get("fiado_principal", 0)), 0)
	if FiadoDoCorredor.divida > 0:
		FiadoDoCorredor.venceu = true
	FazendaDoPonto.ciclos = maxi(int(dados.get("fazenda_ciclos", 0)), 0)
	LoteDoAtacado.lotes_vendidos = maxi(int(dados.get("atacado_lotes", 0)), 0)
	ClienteVip.entregas = maxi(int(dados.get("vip_entregas", 0)), 0)
	ContratosDoChefao.contratados = maxi(int(dados.get("contratos_fechados", 0)), 0)
	VizinhoDedoDuro.denuncias = maxi(int(dados.get("vizinho_denuncias", 0)), 0)
	var dicas: Variant = dados.get("dicas_vistas", {})
	if typeof(dicas) == TYPE_DICTIONARY:
		DicasDaQuebrada.vistas.clear()
		for chave in dicas:
			DicasDaQuebrada.vistas[str(chave)] = true
	var placas: Variant = dados.get("placas", {})
	if typeof(placas) == TYPE_DICTIONARY:
		PlacasDeBrisa.coletadas.clear()
		for chave in placas:
			PlacasDeBrisa.coletadas[int(chave)] = true
	CofreDoPonto.valor = clampi(int(dados.get("cofre", 0)), 0, CofreDoPonto.teto())
	var ponto := get_node_or_null("../PontoDaQuadra")
	if ponto != null and dados.has("ponto_fundado"):
		ponto.fundado = bool(dados["ponto_fundado"])
		ponto.nome_do_ponto = str(dados.get("ponto_nome", ""))
		if ponto.fundado:
			ponto.rebatizar_placa(str(dados.get("ponto_nome", "")))
	var quintal := get_node_or_null("../QuintalDoTrailer")
	if quintal != null and dados.has("quintal_estado"):
		quintal.estado = int(dados["quintal_estado"])
		quintal.regas = int(dados.get("quintal_regas", 0))
	var pos: Variant = dados.get("posicao")
	var player := get_tree().get_first_node_in_group("Player")
	if player != null and player is Node3D and typeof(pos) == TYPE_ARRAY and pos.size() == 3:
		player.position = Vector3(float(pos[0]), float(pos[1]), float(pos[2]))

func _recarregar_memoria(valor: Variant) -> void:
	if typeof(valor) != TYPE_DICTIONARY:
		return
	Clientela.memoria.clear()
	for chave in valor:
		var dado: Variant = valor[chave]
		if dado is Dictionary:
			var registro: Dictionary = (dado as Dictionary).duplicate()
			var humor: Variant = registro.get("humor", 0)
			var compras: Variant = registro.get("compras", 0)
			if typeof(humor) in [TYPE_INT, TYPE_FLOAT, TYPE_BOOL]:
				registro["humor"] = int(humor)
			else:
				registro["humor"] = 0
			if typeof(compras) in [TYPE_INT, TYPE_FLOAT, TYPE_BOOL]:
				registro["compras"] = int(compras)
			else:
				registro["compras"] = 0
			Clientela.memoria[str(chave)] = registro
		elif typeof(dado) in [TYPE_INT, TYPE_FLOAT, TYPE_BOOL]:
			Clientela.memoria[str(chave)] = int(dado)

func _recarregar_contratados(valor: Variant) -> void:
	if typeof(valor) != TYPE_DICTIONARY:
		return
	Gangue.contratados.clear()
	for chave in valor:
		var nome := Gangue.nome_canonico(str(chave))
		Gangue.contratados[nome] = str(valor[chave])
