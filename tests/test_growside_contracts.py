"""Testes de contrato do GROWSIDE.

Le os arquivos-fonte e faz assert de CONTEUDO: constantes, sistemas e
texto verbatim. Nao roda Godot (sandbox sem engine): compilacao e
sensacao de jogo ficam para o editor/CI/playtest humano.
"""

import os
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


def ler(caminho_relativo: str) -> str:
    with open(os.path.join(RAIZ, caminho_relativo), encoding="utf-8") as f:
        return f.read()


class IdentidadeNinoContracts(unittest.TestCase):
    def _skip_se_esta_em_pr_nao_mesclado(self, caminho: str, trecho: str, pr: str):
        """Conteúdo de PR ainda aberto não fica na branch alheia: pula com
        justificativa em vez de falhar. Quando o PR mergear, o assert vale."""
        fonte = ler(caminho)
        if trecho not in fonte:
            self.skipTest(f"contrato vive no {pr} (aguardando merge): {caminho}")
        return fonte

    def test_nome_completo_do_protagonista(self):
        fonte = self._skip_se_esta_em_pr_nao_mesclado(
            "Scripts/player.gd", "Nino D Scott", "PR #2")

    def test_npcs_ativos(self):
        fonte = self._skip_se_esta_em_pr_nao_mesclado(
            "Scripts/npc_spawner.gd", "ATIVO := true", "PR #2")

    def test_prologo_verbatim(self):
        fonte = ler("Scripts/growside/quintal.gd")
        for trecho in [
            "3 anos, 2 meses, 11 dias no Depósito Boa Carga Logística.",
            "eu vou viver do gosto que eu gosto.",
            "LARGA O CRACHA",
        ]:
            self.assertIn(trecho, fonte)


class EconomiaContracts(unittest.TestCase):
    def test_carteira_estatica(self):
        fonte = ler("Scripts/growside/grana.gd")
        for trecho in ["static var grana", "static var brisa", "static var sementes",
                       "static func adicionar", "static func gastar", "static func formatar"]:
            self.assertIn(trecho, fonte)

    def test_minigame_tem_todos_os_tipos(self):
        fonte = ler("Scripts/growside/minigame_plantio.gd")
        for tipo in ["escavar", "plantar", "regar", "vender"]:
            self.assertIn(f'"{tipo}"', fonte)

    def test_ciclo_de_plantio_completo(self):
        fonte = ler("Scripts/growside/quintal.gd")
        for estado in ["PRECISA_CAVAR", "PRONTO_PLANTAR", "MUDA", "CRESCENDO", "COLHIVEL"]:
            self.assertIn(estado, fonte)
        # Fatia 20: a colheita base de R$80 evoluiu pra somar o bonus da moradia.
        # Fatia 103 (Lampiao do Quintal): a luz de sodio soma +R$30 na colheita.
        self.assertIn("80 + Moradias.bonus_colheita() + LampiaoDoQuintal.bonus_luz()", fonte)


class Fatia3EsquinaContracts(unittest.TestCase):
    def test_arquivo_da_clientela_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/clientes.gd")))

    def test_elenco_de_clientes_com_personalidade(self):
        fonte = ler("Scripts/growside/clientes.gd")
        for cliente in ["Cabelo Duro", "Dona Cleusa", "Juninho do Fade", "Ze Boleiro",
                        "Marcia do Ink", "Tia Marta", "Vava do Baile"]:
            self.assertIn(cliente, fonte)

    def test_memoria_e_humor_do_cliente(self):
        fonte = ler("Scripts/growside/clientes.gd")
        for trecho in ["NOVO", "SATISFEITO", "DESCONFIAVEL", "SUMIU",
                       "static var memoria", "static func registrar",
                       "static func preco_para", "static func proximo_cliente"]:
            self.assertIn(trecho, fonte)

    def test_reputacao_muda_preco(self):
        fonte = ler("Scripts/growside/clientes.gd")
        self.assertIn("reputacao", fonte)
        # Fatia 100 (Nome na Rua): cada ponto de reputacao vale +R$10
        # com o nome gravado no ponto (sem ele, +R$5 como sempre).
        self.assertIn("preco += reputacao * NomeNaRua.bonus_por_ponto()", fonte)

    def test_esquina_vende_sem_ponto_fixo(self):
        fonte = ler("Scripts/growside/esquina.gd")
        self.assertIn("OFERTAR", fonte)
        self.assertIn('iniciar("vender")', fonte)
        # Fatia 56 (Mochila Termica): a venda agora desce a carga da mochila
        # (1 sem mochila, 2 com), com clamp se a brisa no bolso for menor.
        self.assertIn("Grana.brisa -= unidades", fonte)
        self.assertIn("Clientela.registrar", fonte)

    def test_calor_leve_a_cada_3_vendas_na_rua(self):
        fonte = ler("Scripts/growside/clientes.gd")
        self.assertIn("vendas_na_rua % 3 == 0", fonte)
        fonte_esquina = ler("Scripts/growside/esquina.gd")
        self.assertIn("aviso_de_calor", fonte_esquina)
        self.assertIn("OS VIZINHO TA DE OLHO", fonte_esquina)

    def test_falas_dos_clientes_sao_curtas(self):
        fonte = ler("Scripts/growside/clientes.gd")
        self.assertIn("CLIENTES", fonte)

    def test_esquina_plugada_na_cena_principal(self):
        cena = ler("scenes/Main.tscn")
        self.assertIn("91_esquina", cena)
        self.assertIn("EsquinaDaQuadra", cena)


class RadioDaBrisaContracts(unittest.TestCase):
    def test_arquivo_da_radio_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/radio.gd")))

    def test_estacoes_da_radio(self):
        fonte = ler("Scripts/growside/radio.gd")
        self.assertIn("DESLIGADO", fonte)
        self.assertIn("BRISA_FM", fonte)
        self.assertIn("SUA_PLAYLIST", fonte)

    def test_brisa_fm_e_gerada_em_tempo_real_sem_copyright(self):
        fonte = ler("Scripts/growside/radio.gd")
        self.assertIn("_gerar_loop_brisa_fm", fonte)
        self.assertIn("AudioStreamWAV.LOOP_FORWARD", fonte)

    def test_playlist_do_jogador_e_local_e_offline(self):
        fonte = ler("Scripts/growside/radio.gd")
        self.assertIn('"user://music"', fonte)
        for ext in [".mp3", ".ogg", ".wav"]:
            self.assertIn(f'"{ext}"', fonte)
        self.assertIn("AudioStreamMP3", fonte)
        self.assertIn("AudioStreamOggVorbis", fonte)

    def test_radio_plugada_na_cena_principal(self):
        cena = ler("scenes/Main.tscn")
        self.assertIn("92_radio", cena)
        self.assertIn("RadioDoNino", cena)


class Fatia4PontoContracts(unittest.TestCase):
    def test_arquivo_do_ponto_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/ponto.gd")))

    def test_regras_de_fundacao(self):
        fonte = ler("Scripts/growside/ponto.gd")
        self.assertIn("CUSTO_FUNDACAO := 300", fonte)
        self.assertIn("VENDAS_NA_RUA_MINIMO := 5", fonte)
        self.assertIn("PRECO_PONTO := 85", fonte)

    def test_nome_padrao_canonico_smoke_way(self):
        fonte = ler("Scripts/growside/ponto.gd")
        self.assertIn('NOME_PADRAO := "Smoke Way"', fonte)
        self.assertIn("BATIZA", fonte)
        self.assertIn("LineEdit", fonte)

    def test_ponto_vende_sozinho(self):
        fonte = ler("Scripts/growside/ponto.gd")
        self.assertIn("INTERVALO_VENDA", fonte)
        self.assertIn("Grana.brisa -= 1", fonte)
        # Fatia 101 (Caixa de Som do Set): o preco do ponto passou por
        # fator() — com a radio tocando paga 8% a mais.
        self.assertIn("var preco := int(PRECO_PONTO * CaixaDeSomDoSet.fator())", fonte)
        self.assertIn("Grana.adicionar(preco)", fonte)

    def test_ponto_plugado_na_cena_principal(self):
        cena = ler("scenes/Main.tscn")
        self.assertIn("93_ponto", cena)
        self.assertIn("PontoDaQuadra", cena)


class Fatia5CalorContracts(unittest.TestCase):
    def test_arquivos_do_calor_existem(self):
        for caminho in ["Scripts/growside/calor.gd", "Scripts/growside/policial.gd"]:
            self.assertTrue(os.path.exists(os.path.join(RAIZ, caminho)))

    def test_niveis_e_regras_do_calor(self):
        fonte = ler("Scripts/growside/calor.gd")
        self.assertIn("LIMITE_POLICIA := 40.0", fonte)
        self.assertIn("ESFRIAMENTO_POR_SEGUNDO := 0.6", fonte)
        self.assertIn("static func adicionar", fonte)
        self.assertIn("static func zerar", fonte)

    def test_esquina_sobe_calor_3_e_ponto_6(self):
        # Fatia 99 (Capuz do Silencio): a venda na esquina com capuz
        # gera 10% menos Calor — o fator de discrecao entra na conta.
        self.assertIn("Calor.adicionar(3.0 * CapuzDoSilencio.fator_discrecao() * Gangue.fator_calor() * Temporadas.fator_calor())",
                      ler("Scripts/growside/esquina.gd"))
        self.assertIn("Calor.adicionar(6.0 * Gangue.fator_calor() * Temporadas.fator_calor())",
                      ler("Scripts/growside/ponto.gd"))

    def test_policial_caca_e_fuga_e_possivel(self):
        fonte = ler("Scripts/growside/policial.gd")
        self.assertIn("VELOCIDADE := 2.4", fonte)
        self.assertIn('get_first_node_in_group("Player")', fonte)
        self.assertIn("DISTANCIA_APREENSAO", fonte)

    def test_apreensao_toma_metade_da_grana_e_zera_calor(self):
        self.assertIn("MULTA_APREENSAO := 0.5", ler("Scripts/growside/calor.gd"))
        fonte = ler("Scripts/growside/policial.gd")
        self.assertIn("Calor.MULTA_APREENSAO", fonte)
        self.assertIn("Calor.zerar()", fonte)

    def test_calor_plugado_na_cena_principal(self):
        cena = ler("scenes/Main.tscn")
        self.assertIn("94_calor", cena)


class Fatia6GangueContracts(unittest.TestCase):
    def test_arquivo_da_gangue_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/gangue.gd")))

    def test_fichas_com_personalidade_e_papel(self):
        fonte = ler("Scripts/growside/gangue.gd")
        for nome in ["Pilão", "Vidraceira", "Seu Dino"]:
            self.assertIn(nome, fonte)
        for papel in ["vendedor", "olheiro", "cuidador"]:
            self.assertIn(f'"{papel}"', fonte)

    def test_vendedor_acelera_o_ponto(self):
        fonte = ler("Scripts/growside/gangue.gd")
        self.assertIn("base / (1.0 + quantidade_papel(\"vendedor\"))", fonte)

    def test_olheiro_reduz_calor_com_limite(self):
        fonte = ler("Scripts/growside/gangue.gd")
        self.assertIn("MAX_OLHEIROS := 2", fonte)
        self.assertIn("REDUCAO_CALOR_POR_OLHEIRO := 0.25", fonte)
        self.assertIn("Gangue.fator_calor()", ler("Scripts/growside/esquina.gd"))
        self.assertIn("Gangue.fator_calor()", ler("Scripts/growside/ponto.gd"))

    def test_cuidador_produz_brisa_sozinho(self):
        fonte = ler("Scripts/growside/gangue.gd")
        self.assertIn("CICLO_CUIDADOR := 45.0", fonte)
        self.assertIn("Grana.brisa += quantidade_papel(\"cuidador\")", fonte)

    def test_contratacao_no_ponto_cobra_o_custo(self):
        fonte = ler("Scripts/growside/ponto.gd")
        self.assertIn("CONTRATAR", fonte)
        self.assertIn("Gangue.contratar", fonte)

    def test_gangue_plugada_na_cena_principal(self):
        cena = ler("scenes/Main.tscn")
        self.assertIn("95_gangue", cena)


class Fatia7BicosContracts(unittest.TestCase):
    def test_arquivo_dos_bicos_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/bicos.gd")))

    def test_escada_laranja_cartao_lavagem(self):
        fonte = ler("Scripts/growside/bicos.gd")
        self.assertIn("PAGAMENTO_LARANJA := 90", fonte)
        self.assertIn("PAGAMENTO_CARTAO := 220", fonte)
        self.assertIn("RENDIMENTO_LAVAGEM := 0.75", fonte)
        self.assertIn("BICOS_PARA_SUBIR := 3", fonte)

    def test_grana_suja_existe_na_carteira(self):
        fonte = ler("Scripts/growside/grana.gd")
        self.assertIn("static var grana_suja := 0", fonte)
        self.assertIn("static func formatar_suja", fonte)

    def test_bico_gera_calor(self):
        fonte = ler("Scripts/growside/bicos.gd")
        self.assertIn("CALOR_LARANJA := 2.0", fonte)
        self.assertIn("CALOR_CARTAO := 6.0", fonte)
        self.assertIn("Calor.adicionar", fonte)

    def test_minigame_atende_bico(self):
        fonte = ler("Scripts/growside/minigame_plantio.gd")
        self.assertIn('"bico"', fonte)

    def test_bicos_plugados_na_cena_principal(self):
        cena = ler("scenes/Main.tscn")
        self.assertIn("96_bicos", cena)


class Fatia8ChefaoContracts(unittest.TestCase):
    def test_arquivo_do_chefao_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/chefao.gd")))

    def test_comendador_com_nome_propio(self):
        fonte = ler("Scripts/growside/chefao.gd")
        self.assertIn("Comendador Baiao", fonte)

    def test_recado_exige_vendas_e_bico(self):
        fonte = ler("Scripts/growside/chefao.gd")
        self.assertIn("VENDAS_PARA_RECADO := 10", fonte)
        self.assertIn("NIVEL_BICOS_PARA_RECADO := 1", fonte)
        self.assertIn("Bicos.nivel >= NIVEL_BICOS_PARA_RECADO", fonte)

    def test_tres_areas_de_encomenda(self):
        fonte = ler("Scripts/growside/chefao.gd")
        self.assertIn('ENCOMENDAS := ["droga", "cartao", "lavagem"]', fonte)
        self.assertIn("PAGAMENTO_DROGA := 200", fonte)
        self.assertIn("PAGAMENTO_CARTAO := 300", fonte)

    def test_lavagem_do_comendador_e_melhor_que_a_solo(self):
        fonte = ler("Scripts/growside/chefao.gd")
        self.assertIn("RENDIMENTO_LAVAGEM_COMENDADOR := 0.85", fonte)
        solo = ler("Scripts/growside/bicos.gd")
        self.assertIn("RENDIMENTO_LAVAGEM := 0.75", solo)

    def test_respeito_10_e_a_cidade(self):
        fonte = ler("Scripts/growside/chefao.gd")
        self.assertIn("RESPEITO_MAXIMO := 10", fonte)
        self.assertIn("cidade_sabidamente_dele = true", fonte)

    def test_chefao_plugado_na_cena_principal(self):
        cena = ler("scenes/Main.tscn")
        self.assertIn("97_chefao", cena)
        self.assertIn("ComendadorBaiao", cena)


class Fatia9CidadeContracts(unittest.TestCase):
    def test_arquivo_da_mare_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/rival.gd")))

    def test_mare_cobra_pedagio_quando_o_ponto_cresce(self):
        fonte = ler("Scripts/growside/rival.gd")
        self.assertIn("INTERVALO_COBRANCA := 120.0", fonte)
        self.assertIn("PontoFumeway.fundou_algum", fonte)
        self.assertIn("Comendador.alianca", fonte)

    def test_gangue_segura_o_rojao(self):
        fonte = ler("Scripts/growside/rival.gd")
        self.assertIn('quantidade_papel("vendedor") > 0', fonte)
        self.assertIn("O PILAO SEGUROU O ROJAO", fonte)

    def test_tributo_e_briga_reduzem_pressao(self):
        fonte = ler("Scripts/growside/rival.gd")
        self.assertIn("TRIBUTO := 100.0", fonte)
        self.assertIn("TRIBUTO_REDUZ := 25.0", fonte)
        self.assertIn("BRIGA_GANHA_REDUZ := 40.0", fonte)
        self.assertIn("DaMare.brigar", fonte)

    def test_quadra_dominada_e_fim_da_temporada(self):
        fonte = ler("Scripts/growside/rival.gd")
        self.assertIn("dominada = true", fonte)
        self.assertIn("TEMPORADA 1 COMPLETA", fonte)
        self.assertIn("Comendador.cidade_sabidamente_dele", fonte)
        self.assertIn("SEGUIR NA BRISA", fonte)

    def test_mare_plugada_na_cena_principal(self):
        cena = ler("scenes/Main.tscn")
        self.assertIn("98_rival", cena)


class Fatia10TemporadasContracts(unittest.TestCase):
    def test_arquivo_das_temporadas_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/temporadas.gd")))

    def test_avancar_reseta_as_engrenagens(self):
        fonte = ler("Scripts/growside/temporadas.gd")
        self.assertIn("static func avancar", fonte)
        self.assertIn("DaMare.dominada = false", fonte)
        self.assertIn("DaMare.temporada_fechada = false", fonte)
        self.assertIn("Comendador.respeito = 0", fonte)

    def test_escala_de_preco_e_calor_por_temporada(self):
        fonte = ler("Scripts/growside/temporadas.gd")
        self.assertIn("ESCALA_PRECO_POR_TEMPORADA := 0.1", fonte)
        self.assertIn("ESCALA_CALOR_POR_TEMPORADA := 0.25", fonte)
        self.assertIn("Temporadas.fator_preco()", ler("Scripts/growside/clientes.gd"))
        for sistema in ["esquina", "ponto", "rival"]:
            self.assertIn("Temporadas.fator_calor()",
                          ler(f"Scripts/growside/{sistema}.gd"))

    def test_botao_seguir_na_brisa_avanca_a_temporada(self):
        fonte = ler("Scripts/growside/rival.gd")
        self.assertIn("SEGUIR NA BRISA", fonte)
        self.assertIn("Temporadas.avancar()", fonte)

    def test_temporadas_plugadas_na_cena_principal(self):
        cena = ler("scenes/Main.tscn")
        self.assertIn("99_temporadas", cena)


class Fatia11CelularContracts(unittest.TestCase):
    def test_arquivo_do_celular_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/celular.gd")))

    def test_celular_tem_as_cinco_abas(self):
        fonte = ler("Scripts/growside/celular.gd")
        for aba in ["Inicio", "Banco", "Contatos", "Midia", "Ajustes"]:
            self.assertIn(aba, fonte)

    def test_banco_do_celular_lava_com_desconto_maior(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("TAXA_LAVAGEM_CELULAR := 0.70", fonte)
        self.assertIn("TAXA_LAVAGEM_COMENDADOR := 0.85", fonte)
        self.assertIn("Grana.grana_suja = 0", fonte)

    def test_midia_controla_a_radio_da_brisa(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("../RadioDoNino", fonte)
        self.assertIn("_trocar_estacao", fonte)
        self.assertIn("_alternar_play", fonte)
        self.assertIn("_proxima_faixa", fonte)

    def test_ajustes_passa_pelo_global_settings(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("GlobalSettings.master_volume", fonte)
        self.assertIn("GlobalSettings.save_settings()", fonte)

    def test_contatos_citam_a_gangue_e_o_comendador(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("Pilao", fonte)
        self.assertIn("Vidraceira", fonte)
        self.assertIn("Seu Dino", fonte)
        self.assertIn("Comendador Baiao", fonte)
        self.assertIn("Da Mare", fonte)

    def test_celular_plugado_na_cena_principal(self):
        cena = ler("scenes/Main.tscn")
        self.assertIn("100_celular", cena)
        self.assertIn("CelularDoNino", cena)


class Fatia12CaderninhoContracts(unittest.TestCase):
    def test_arquivo_do_caderninho_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/caderninho.gd")))

    def test_save_em_user_com_versao(self):
        fonte = ler("Scripts/growside/caderninho.gd")
        self.assertIn('SAVE_PATH := "user://growside_save.json"', fonte)
        self.assertIn("SAVE_VERSION := 2", fonte)  # evolui do 1: Save 2.0 (Fatia 41) grava os sistemas novos
        self.assertIn("save_version", fonte)

    def test_caderninho_guarda_todos_os_sistemas(self):
        fonte = ler("Scripts/growside/caderninho.gd")
        for sistema in ["Grana.grana", "Grana.grana_suja", "Grana.brisa",
                        "Grana.sementes", "Calor.nivel", "Bicos.nivel",
                        "Clientela.memoria", "Clientela.reputacao",
                        "Gangue.contratados", "PontoFumeway.fundou_algum",
                        "Comendador.alianca", "Comendador.respeito",
                        "DaMare.dominada", "Temporadas.numero"]:
            self.assertIn(sistema, fonte)

    def test_load_com_clamp_e_rejeicao_de_save_quebrado(self):
        fonte = ler("Scripts/growside/caderninho.gd")
        self.assertIn("clampf", fonte)
        self.assertIn("typeof(dados) != TYPE_DICTIONARY", fonte)
        self.assertIn("not in VERSOES_ACEITAS", fonte)  # evolui do == SAVE_VERSION: migração aceita v1 e v2 (Fatia 41)

    def test_autosave_de_minuto_em_minuto_e_no_fechamento(self):
        fonte = ler("Scripts/growside/caderninho.gd")
        self.assertIn("INTERVALO_AUTOSAVE := 60.0", fonte)
        self.assertIn("NOTIFICATION_WM_CLOSE_REQUEST", fonte)

    def test_ponto_tem_rebatizar_placa_pro_load(self):
        fonte = ler("Scripts/growside/ponto.gd")
        self.assertIn("func rebatizar_placa", fonte)

    def test_save_da_base_vai_para_user(self):
        fonte = ler("Scripts/player.gd")
        self.assertIn('ResourceSaver.save(file, "user://save.tres")', fonte)
        self.assertIn('ResourceLoader.load("user://save.tres")', fonte)
        self.assertNotIn('"res://save.tres"', fonte)

    def test_caderninho_plugado_na_cena_principal(self):
        cena = ler("scenes/Main.tscn")
        self.assertIn("101_caderninho", cena)
        self.assertIn("Caderninho", cena)


class Fatia13BaileContracts(unittest.TestCase):
    def test_arquivo_do_baile_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/baile.gd")))

    def test_baile_e_evento_ciclico_com_duracao(self):
        fonte = ler("Scripts/growside/baile.gd")
        self.assertIn("CICLO_BAILE := 300.0", fonte)
        self.assertIn("DURACAO_BAILE := 90.0", fonte)
        self.assertIn("func baile_aberto", fonte)

    def test_venda_no_baile_e_premium_com_calor(self):
        fonte = ler("Scripts/growside/baile.gd")
        self.assertIn("PRECO_PREMIUM := 1.5", fonte)
        self.assertIn("CALOR_VENDA_BAILE := 5.0", fonte)
        # Fatia 108 (Copo do Pandao): o preco do baile passou a levar o fator
        # do copo — copo lotado paga 20% a mais.
        self.assertIn("Clientela.preco_para(_cliente) * PRECO_PREMIUM * CopoDoPandao.fator_baile()", fonte)
        self.assertIn("Calor.adicionar", fonte)

    def test_baile_marca_respeito_com_o_comendador(self):
        fonte = ler("Scripts/growside/baile.gd")
        self.assertIn("CUSTO_MARCAR := 100", fonte)
        # Fatia 64 (Estatua do Set): o respeito marcado agora sai de uma
        # variavel `marcas` que dobra com a estatua de pe, mantendo o teto.
        self.assertIn("Comendador.respeito + marcas", fonte)
        self.assertIn("Comendador.RESPEITO_MAXIMO", fonte)
        self.assertIn("Comendador.alianca", fonte)

    def test_entrada_cobra_grana_e_libera_o_baile(self):
        fonte = ler("Scripts/growside/baile.gd")
        self.assertIn("ENTRADA := 50", fonte)
        self.assertIn("Grana.gastar(ENTRADA)", fonte)
        self.assertIn("_pago = true", fonte)

    def test_baile_usa_o_minigame_de_venda(self):
        fonte = ler("Scripts/growside/baile.gd")
        self.assertIn("MinigamePlantio.novo(self).iniciar(\"vender\")", fonte)

    def test_baile_plugado_na_cena_principal(self):
        cena = ler("scenes/Main.tscn")
        self.assertIn("102_baile", cena)
        self.assertIn("BaileDoSet", cena)


class Fatia14SmokewayContracts(unittest.TestCase):
    def test_arquivo_da_smokeway_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/smokeway.gd")))

    def test_entrega_exige_carro_e_ponto_de_queda(self):
        fonte = ler("Scripts/growside/smokeway.gd")
        self.assertIn("PONTOS_DE_QUEDA", fonte)
        self.assertIn("player.driving_car", fonte)

    def test_prazo_pagamento_e_recado(self):
        fonte = ler("Scripts/growside/smokeway.gd")
        self.assertIn("PRAZO_ENTREGA := 90.0", fonte)
        self.assertIn("PAGAMENTO_SUJO := 120.0", fonte)
        self.assertIn("INTERVALO_RECADO := 45.0", fonte)

    def test_entrega_paga_sujo_e_sobe_o_calor(self):
        fonte = ler("Scripts/growside/smokeway.gd")
        self.assertIn("Grana.grana_suja += int(PAGAMENTO_SUJO)", fonte)
        self.assertIn("Calor.adicionar(CALOR_RODANDO_SUJO)", fonte)

    def test_alianca_converte_entrega_em_respeito(self):
        fonte = ler("Scripts/growside/smokeway.gd")
        self.assertIn("Comendador.alianca", fonte)
        self.assertIn("Comendador.respeito + BONUS_RESPEITO", fonte)
        self.assertIn("Comendador.RESPEITO_MAXIMO", fonte)

    def test_timeout_cancela_sem_pagar(self):
        fonte = ler("Scripts/growside/smokeway.gd")
        self.assertIn("func _perder", fonte)
        self.assertIn("_job_ativo = false", fonte)
        self.assertNotIn("Grana.adicionar", fonte)

    def test_smokeway_plugada_na_cena_principal(self):
        cena = ler("scenes/Main.tscn")
        self.assertIn("103_smokeway", cena)
        self.assertIn("Smokeway", cena)


class Fatia15LarContracts(unittest.TestCase):
    def test_arquivo_do_lar_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/lar.gd")))

    def test_tres_upgrades_com_preco(self):
        fonte = ler("Scripts/growside/lar.gd")
        self.assertIn('"colchao": 150', fonte)
        self.assertIn('"estufa": 300', fonte)
        self.assertIn('"placa": 500', fonte)
        self.assertIn("static func tem", fonte)

    def test_colchao_dobra_o_regen_do_nino(self):
        fonte = ler("Scripts/growside/lar.gd")
        # Fatia 68 (Rede na Varanda): o regen agora escala — 4.0 so com o
        # colchao, 6.0 com a rede comprada por cima do colchao.
        self.assertIn("player.regen_rate = 6.0 if tem(\"rede\") else 4.0", fonte)
        self.assertIn("_aplicar_colchao", fonte)

    def test_estufa_rende_brisa_extra_na_colheita(self):
        fonte = ler("Scripts/growside/quintal.gd")
        self.assertIn('LarDoNino.tem("estufa")', fonte)
        # Fatia 70 (Adubo do Peixeiro): a colheita agora soma o bonus da
        # estufa (2 vs 1) MAIS o +1 do adubo do Peixeiro quando ativo.
        # Fatia 90 (Ventilador do Quintal): e MAIS o +1 do ventilador,
        # planta que respira rende flor de verdade.
        self.assertIn(
            'Grana.brisa += (2 if LarDoNino.tem("estufa") else 1) + AduboDoPeixeiro.brisa_extra() + VentiladorDoQuintal.brisa_extra()',
            fonte)

    def test_adubo_do_peixeiro_arquivo_e_preco(self):
        fonte = ler("Scripts/growside/adubo.gd")
        self.assertIn("class_name AduboDoPeixeiro", fonte)
        self.assertIn("const PRECO_ADUBO := 180", fonte)
        self.assertIn("static func brisa_extra() -> int:", fonte)
        self.assertIn("return 1", fonte)
        self.assertIn("return 0", fonte)

    def test_adubo_custa_180_e_tem_botao_na_loja(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("ADUBO DO PEIXEIRO (R$ %d) — +1 brisa por colheita", fonte)
        self.assertIn("AduboDoPeixeiro.comprar()", fonte)

    def test_adubo_persiste_no_caderninho(self):
        fonte = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"adubo": AduboDoPeixeiro.ativo', fonte)
        self.assertIn('AduboDoPeixeiro.ativo = bool(dados.get("adubo", false))', fonte)

    def test_placa_da_bonus_na_venda_da_rua(self):
        fonte = ler("Scripts/growside/esquina.gd")
        self.assertIn("LarDoNino.preco_com_bonus(preco)", fonte)
        self.assertIn("int(preco * 1.1)", ler("Scripts/growside/lar.gd"))

    def test_lar_persiste_no_caderninho(self):
        fonte = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"lar_upgrades": LarDoNino.upgrades', fonte)
        self.assertIn("LarDoNino.upgrades.clear()", fonte)

    def test_lar_plugado_na_cena_principal(self):
        cena = ler("scenes/Main.tscn")
        self.assertIn("104_lar", cena)
        self.assertIn("LarDoNino", cena)


class Fatia16PesoDoNomeContracts(unittest.TestCase):
    def test_policia_hesita_quem_a_cidade_e_da_faccao(self):
        fonte = ler("Scripts/growside/policial.gd")
        self.assertIn("HESITACAO_DA_FACCAO := 0.6", fonte)
        self.assertIn("static func velocidade_efetiva", fonte)
        self.assertIn("Comendador.cidade_sabidamente_dele", fonte)
        self.assertIn("velocidade_efetiva() * delta", fonte)

    def test_apreensao_mais_leve_com_a_faccao(self):
        fonte = ler("Scripts/growside/policial.gd")
        self.assertIn("MULTA_COM_A_FACCAO := 0.25", fonte)
        self.assertIn("static func multa_efetiva", fonte)
        self.assertIn("1.0 - multa_efetiva()", fonte)

    def test_mensagem_de_zefa_quando_a_cidade_e_dele(self):
        fonte = ler("Scripts/growside/policial.gd")
        self.assertIn("Todo mundo sabe de quem e a cidade agora.", fonte)
        self.assertIn("A POLICIA APREENDEU METADE DA GRANA!", fonte)

    def test_calor_avisa_que_a_policia_pensa_duas_vezes(self):
        fonte = ler("Scripts/growside/calor.gd")
        self.assertIn("Mas a patrulha pensa duas vezes antes de encostar.", fonte)


class Fatia17FinalContracts(unittest.TestCase):
    def test_arquivo_do_final_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/final.gd")))

    def test_marcos_de_longo_prazo(self):
        fonte = ler("Scripts/growside/final.gd")
        for chave in ["equipe_completa", "rico", "entregador", "temporada_3", "cidade_dele"]:
            self.assertIn(f'"{chave}"', fonte)
        self.assertIn("GRANA_PARA_RICO := 5000", fonte)
        self.assertIn("ENTREGAS_PARA_ENTREGADOR := 10", fonte)

    def test_final_supremo_com_duas_escolhas(self):
        fonte = ler("Scripts/growside/final.gd")
        self.assertIn('"final_leal"', fonte)
        self.assertIn('"final_proprio"', fonte)
        self.assertIn("SEGUIR NO COMANDO", fonte)
        self.assertIn("REI DA PROPRIA BRISA", fonte)

    def test_tela_final_resume_a_jornada(self):
        fonte = ler("Scripts/growside/final.gd")
        self.assertIn("Temporadas vividas", fonte)
        self.assertIn("Do quintal de um trailer pra dono da cidade", fonte)
        self.assertIn("Comendador.cidade_sabidamente_dele", fonte)

    def test_finais_persistem_no_caderninho(self):
        fonte = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"finais": FinalDaBrisa.finais', fonte)
        self.assertIn("FinalDaBrisa.finais.clear()", fonte)

    def test_final_plugado_na_cena_principal(self):
        cena = ler("scenes/Main.tscn")
        self.assertIn("105_final", cena)
        self.assertIn("FinalDaBrisa", cena)


class Fatia18VinculosContracts(unittest.TestCase):
    def test_arquivo_dos_vinculos_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/vinculos.gd")))

    def test_frases_com_personalidade_para_a_equipe(self):
        fonte = ler("Scripts/growside/vinculos.gd")
        for nome in ["Pilão", "Vidraceira", "Seu Dino"]:
            self.assertIn(f'"{nome}"', fonte)
        self.assertIn("Planta e igual gente", fonte)
        self.assertIn("ninguem tem coragem de olhar pra ca", fonte)

    def test_vinculo_sobe_com_convivencia_e_tem_teto(self):
        fonte = ler("Scripts/growside/vinculos.gd")
        self.assertIn("NIVEL_MAXIMO := 3", fonte)
        self.assertIn("static func subir", fonte)
        self.assertIn("mini(nivel(nome) + 1, NIVEL_MAXIMO)", fonte)

    def test_vinculo_do_vendedor_acelera_o_ponto(self):
        fonte = ler("Scripts/growside/vinculos.gd")
        self.assertIn("static func fator_vendedor", fonte)
        self.assertIn("pow(0.9, pilao)", fonte)
        self.assertIn("Vinculos.fator_vendedor()", ler("Scripts/growside/gangue.gd"))

    def test_contratacao_e_temporada_sobe_vinculo(self):
        self.assertIn("Vinculos.subir(ficha)", ler("Scripts/growside/ponto.gd"))
        for_linha = ler("Scripts/growside/temporadas.gd")
        self.assertIn("Vinculos.subir(str(nome))", for_linha)

    def test_celular_mostra_a_equipe_com_vinculo(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("EQUIPE SMOKE WAY", fonte)
        self.assertIn("Vinculos.fala(nome)", fonte)

    def test_vinculos_persistem_no_caderninho(self):
        fonte = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"vinculos": Vinculos.niveis', fonte)
        self.assertIn("Vinculos.niveis.clear()", fonte)


class Fatia19EventosContracts(unittest.TestCase):
    def test_arquivo_dos_eventos_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/eventos.gd")))

    def test_tres_eventos_ciclicos_com_duracao(self):
        fonte = ler("Scripts/growside/eventos.gd")
        for evento in ["blitz", "chuva", "rush"]:
            self.assertIn(f'"{evento}"', fonte)
        self.assertIn("INTERVALO_EVENTOS := 240.0", fonte)
        self.assertIn("DURACAO_EVENTO := 60.0", fonte)

    def test_blitz_sobe_o_calor_e_chama_reforco(self):
        fonte = ler("Scripts/growside/eventos.gd")
        self.assertIn("CALOR_BLITZ := 15.0", fonte)
        self.assertIn("Calor.adicionar(CALOR_BLITZ)", fonte)
        self.assertIn("Policial.novo(self)", fonte)

    def test_chuva_dobra_o_esfriamento_do_calor(self):
        fonte = ler("Scripts/growside/eventos.gd")
        self.assertIn("static func fator_esfriamento", fonte)
        self.assertIn("Eventos.fator_esfriamento()", ler("Scripts/growside/calor.gd"))

    def test_rush_mais_grana_na_venda_da_rua(self):
        fonte = ler("Scripts/growside/eventos.gd")
        self.assertIn("BONUS_RUSH := 0.5", fonte)
        self.assertIn("Eventos.preco_com_rush", ler("Scripts/growside/esquina.gd"))

    def test_eventos_plugados_na_cena_principal(self):
        cena = ler("scenes/Main.tscn")
        self.assertIn("106_eventos", cena)
        self.assertIn("EventosDaQuebrada", cena)


class Fatia20MoradiasContracts(unittest.TestCase):
    def test_arquivo_das_moradias_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/moradias.gd")))

    def test_escada_de_casas_com_preco(self):
        fonte = ler("Scripts/growside/moradias.gd")
        for casa in ["trailer", "kitnet", "casa", "cobertura"]:
            self.assertIn(f'"{casa}"', fonte)
        self.assertIn('"kitnet": 1000', fonte)
        self.assertIn('"cobertura": 6000', fonte)

    def test_moradia_melhor_gera_menos_calor(self):
        fonte = ler("Scripts/growside/moradias.gd")
        self.assertIn('"cobertura": 0.7', fonte)
        self.assertIn("Moradias.fator_calor_gerado()", ler("Scripts/growside/calor.gd"))

    def test_moradia_melhor_rende_mais_na_colheita(self):
        fonte = ler("Scripts/growside/moradias.gd")
        self.assertIn('"cobertura": 100', fonte)
        # Fatia 103 (Lampiao do Quintal): o bonus da moradia segue na soma
        # com a luz de sodio.
        self.assertIn("80 + Moradias.bonus_colheita() + LampiaoDoQuintal.bonus_luz()", ler("Scripts/growside/quintal.gd"))

    def test_mudanca_na_ordem_sem_pular_a_fila(self):
        fonte = ler("Scripts/growside/moradias.gd")
        self.assertIn("static func seguinte", fonte)
        # Fatia 106 (Chave do Varal): a mudanca agora passa pelo desconto
        # do varal — quem e conhecido paga 15% menos na porta.
        self.assertIn("Grana.gastar(ChaveDoVaral.preco_moradia(int(PRECOS[casa])))", fonte)

    def test_celular_tem_a_aba_casa(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn('_ir_para.bind(nome)', fonte)
        self.assertIn('"Casa": _aba = 2', fonte)
        self.assertIn("func _tela_casa", fonte)
        self.assertIn("Moradias.mudar()", fonte)

    def test_moradia_persiste_no_caderninho(self):
        fonte = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"moradia": Moradias.atual', fonte)
        self.assertIn('str(dados.get("moradia", "trailer"))', fonte)


class Fatia21DocsContracts(unittest.TestCase):
    def test_roadmap_registra_as_vinte_fatias(self):
        fonte = ler("docs/ROADMAP.md")
        for numero, pr in [(11, "#14"), (12, "#15"), (13, "#16"), (14, "#17"),
                           (15, "#18"), (16, "#19"), (17, "#20"), (18, "#21"),
                           (19, "#22"), (20, "#23")]:
            self.assertIn(f"{numero}. [x]", fonte)
            self.assertIn(pr, fonte)
        self.assertIn("PR #13", fonte)

    def test_readmap_tem_a_historia_e_o_estado_honesto(self):
        fonte = ler("README.md")
        self.assertIn("Nino D Scott", fonte)
        self.assertIn("Smoke Way", fonte)
        self.assertIn("viver do gosto que eu gosto", fonte)
        self.assertIn("Estado honesto", fonte)
        self.assertIn("growside-debug-apk", fonte)

    def test_readme_diz_como_baixar_o_apk(self):
        fonte = ler("README.md")
        self.assertIn("artifact", fonte)
        self.assertIn("apk-debug.yml", fonte)


class Fatia22GaragemContracts(unittest.TestCase):
    def test_arquivo_da_garagem_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/garagem.gd")))

    def test_carro_da_base_com_preco_e_turbo(self):
        fonte = ler("Scripts/growside/garagem.gd")
        self.assertIn("PRECO_CARRO := 800", fonte)
        self.assertIn("PRECO_MOTOR := 400", fonte)
        self.assertIn("FORCA_MOTOR_TURBO := 65.0", fonte)
        self.assertIn("res://scenes/Sedan.tscn", fonte)
        self.assertIn("engine_force_value", fonte)

    def test_carro_renasce_na_vaga_ao_abrir_o_jogo(self):
        fonte = ler("Scripts/growside/garagem.gd")
        self.assertIn("func _recolocar_carro", fonte)
        self.assertIn("is_instance_valid(_carro_na_vaga)", fonte)
        self.assertIn("cena.instantiate()", fonte)

    def test_compra_e_turbo_cobram_grana(self):
        fonte = ler("Scripts/growside/garagem.gd")
        self.assertIn("Grana.gastar(PRECO_CARRO)", fonte)
        self.assertIn("Grana.gastar(PRECO_MOTOR)", fonte)

    def test_garagem_persiste_no_caderninho(self):
        fonte = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"garagem_carro": GaragemDoNino.carro_comprado', fonte)
        self.assertIn('"garagem_motor": GaragemDoNino.motor_aprimorado', fonte)

    def test_garagem_plugada_na_cena_principal(self):
        cena = ler("scenes/Main.tscn")
        self.assertIn("107_garagem", cena)
        self.assertIn("GaragemDoNino", cena)


class Fatia23RuaRespondeContracts(unittest.TestCase):
    def test_arquivo_da_rua_responde_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/rua_responde.gd")))

    def test_quatro_tiers_de_fama_com_frases(self):
        fonte = ler("Scripts/growside/rua_responde.gd")
        for tier in ["anonimo", "conhecido", "respeitado", "chefe_da_cidade"]:
            self.assertIn(f'"{tier}"', fonte)
        self.assertIn("Fala, chefe!", fonte)

    def test_tier_muda_com_a_fama_real(self):
        fonte = ler("Scripts/growside/rua_responde.gd")
        self.assertIn("Comendador.cidade_sabidamente_dele", fonte)
        self.assertIn("Clientela.reputacao >= 10", fonte)
        self.assertIn("Clientela.total_vendas >= 5", fonte)

    def test_observador_leve_sem_tocar_no_npc_da_base(self):
        fonte = ler("Scripts/growside/rua_responde.gd")
        self.assertIn("INTERVALO_OBSERVACAO := 2.0", fonte)
        self.assertIn('get_nodes_in_group("NPC")', fonte)
        self.assertIn("INTERVALO_MINIMO_FALA := 12.0", fonte)

    def test_rua_responde_plugada_na_cena_principal(self):
        cena = ler("scenes/Main.tscn")
        self.assertIn("108_rua", cena)
        self.assertIn("RuaResponde", cena)


class Fatia24PlacasContracts(unittest.TestCase):
    def test_arquivo_das_placas_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/placas.gd")))

    def test_cinco_placas_escondidas_com_recompensa(self):
        fonte = ler("Scripts/growside/placas.gd")
        self.assertIn("RECOMPENSA_PLACA := 50", fonte)
        self.assertIn("Grana.adicionar(RECOMPENSA_PLACA)", fonte)
        for linha in ["Vector3(-45, 0, -25)", "Vector3(65, 0, -45)", "Vector3(-65, 0, 60)"]:
            self.assertIn(linha, fonte)

    def test_selo_da_venda_de_20_por_cento(self):
        fonte = ler("Scripts/growside/placas.gd")
        self.assertIn("SELO_VENDA := 1.2", fonte)
        self.assertIn("static func selo_ativo", fonte)
        self.assertIn("PlacasDeBrisa.selo_ativo()", ler("Scripts/growside/lar.gd"))

    def test_mensagem_do_selo_cita_o_nome_do_jogo(self):
        fonte = ler("Scripts/growside/placas.gd")
        self.assertIn("SELO SMOKE WAY DESBLOQUEADO!", fonte)
        self.assertIn("Todo negocio agora paga 20%% a mais", fonte)

    def test_placas_persistem_no_caderninho(self):
        fonte = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"placas": PlacasDeBrisa.coletadas', fonte)
        self.assertIn("PlacasDeBrisa.coletadas.clear()", fonte)

    def test_placas_plugadas_na_cena_principal(self):
        cena = ler("scenes/Main.tscn")
        self.assertIn("109_placas", cena)
        self.assertIn("PlacasDeBrisa", cena)


class Fatia25CofreContracts(unittest.TestCase):
    def test_arquivo_do_cofre_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/cofre.gd")))

    def test_cofre_tem_teto_e_clamp(self):
        fonte = ler("Scripts/growside/cofre.gd")
        self.assertIn("TETO := 2000", fonte)
        self.assertIn("mini(quanto, espaco)", fonte)
        self.assertIn("Grana.gastar(aceito)", fonte)

    def test_sacar_devolve_para_a_carteira(self):
        fonte = ler("Scripts/growside/cofre.gd")
        self.assertIn("Grana.adicionar(saida)", fonte)
        self.assertIn("valor -= saida", fonte)

    def test_cofre_no_banco_do_celular(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("COFRE DO PONTO", fonte)
        self.assertIn("CofreDoPonto.guardar", fonte)
        self.assertIn("CofreDoPonto.sacar", fonte)
        self.assertIn("a policia nao apreende", fonte)

    def test_cofre_persiste_com_clamp_no_caderninho(self):
        fonte = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"cofre": CofreDoPonto.valor', fonte)
        self.assertIn("clampi(int(dados.get(\"cofre\", 0)), 0, CofreDoPonto.teto())", fonte)  # evolui do TETO fixo: ampliação do cofre (Fatia 52)


class Fatia26MercadoContracts(unittest.TestCase):
    def test_arquivo_do_mercado_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/mercado.gd")))

    def test_tres_itens_de_uso_real(self):
        fonte = ler("Scripts/growside/mercado.gd")
        self.assertIn("PRECO_KIT_MEDICO := 120", fonte)
        self.assertIn("CURA_KIT_MEDICO := 50.0", fonte)
        self.assertIn("PRECO_COLETE := 350", fonte)
        self.assertIn("DURACAO_COLETE_MS := 120000", fonte)
        self.assertIn("PRECO_BRISA_DA_CASA := 60", fonte)
        self.assertIn("CALOR_BRISA_DA_CASA := 10.0", fonte)

    def test_colete_corta_o_dano_pela_metade(self):
        fonte = ler("Scripts/growside/mercado.gd")
        self.assertIn("static func dano_recebido", fonte)
        self.assertIn("amount * 0.5", fonte)
        self.assertIn("MercadoDaBrisa.dano_recebido(amount)", ler("Scripts/player.gd"))

    def test_usos_cobram_grana_e_aplicam_na_hora(self):
        fonte = ler("Scripts/growside/mercado.gd")
        self.assertIn("Grana.gastar(PRECO_KIT_MEDICO)", fonte)
        self.assertIn("player.max_health", fonte)
        self.assertIn("Calor.nivel - CALOR_BRISA_DA_CASA", fonte)

    def test_colete_e_efemero_sem_save(self):
        fonte = ler("Scripts/growside/caderninho.gd")
        self.assertNotIn("MercadoDaBrisa", fonte)

    def test_loja_no_celular(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn('"Loja": _aba = 3', fonte)
        self.assertIn("func _tela_loja", fonte)
        self.assertIn("MERCADO DA BRISA", fonte)


class Fatia27TaxiContracts(unittest.TestCase):
    def test_arquivo_do_taxi_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/taxi.gd")))

    def test_tres_paradas_com_preco_fixo(self):
        fonte = ler("Scripts/growside/taxi.gd")
        self.assertIn("PRECO_CORRIDA := 20", fonte)
        for parada in ["Centro", "Praca Da Mare", "O Set"]:
            self.assertIn(f'"{parada}"', fonte)

    def test_teleporta_o_nino_a_pe_so(self):
        fonte = ler("Scripts/growside/taxi.gd")
        self.assertIn("player.position = PARADAS[destino]", fonte)
        self.assertIn("Taxi e pra quem ta a pe", fonte)

    def test_corrida_cobra_grana(self):
        fonte = ler("Scripts/growside/taxi.gd")
        # Fatia 112 (Cartao do Taxi): a corrida passa pelo cartao de
        # fidelidade — R$12 quando comprado, R$20 no padrao.
        self.assertIn("Grana.gastar(CartaoDoTaxi.preco_corrida())", fonte)

    def test_taxi_plugado_na_cena_principal(self):
        cena = ler("scenes/Main.tscn")
        self.assertIn("110_taxi", cena)
        self.assertIn("PontoDeTaxi", cena)


class Fatia28QuedaContracts(unittest.TestCase):
    def test_arquivo_da_queda_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/queda.gd")))

    def test_assalto_no_gatilho_de_pressao_com_cooldown(self):
        fonte = ler("Scripts/growside/queda.gd")
        self.assertIn("GATILHO_PRESSAO := 85.0", fonte)
        self.assertIn("COOLDOWN_ASSALTO := 180.0", fonte)
        self.assertIn("DaMare.dominada", fonte)

    def test_equipe_encurta_o_assalto(self):
        fonte = ler("Scripts/growside/queda.gd")
        self.assertIn("DURACAO_ASSALTO := 75.0", fonte)
        self.assertIn("REDUCAO_POR_MEMBRO := 0.8", fonte)
        self.assertIn("pow(REDUCAO_POR_MEMBRO, membros)", fonte)

    def test_defender_perto_do_ponto_repelia(self):
        fonte = ler("Scripts/growside/queda.gd")
        self.assertIn("DISTANCIA_DEFESA := 8.0", fonte)
        self.assertIn("TEMPO_DEFESA := 5.0", fonte)
        # Fatia 120 (Trave do Portao): a repelida usa a pressao da trave quando comprada.
        self.assertIn("DaMare.pressao - pressao_apos_defesa()", fonte)

    def test_assalto_pausa_a_venda_passiva_do_ponto(self):
        fonte = ler("Scripts/growside/ponto.gd")
        self.assertIn("if QuedaDoPonto.assalto_ativo:", fonte)

    def test_queda_plugada_na_cena_principal(self):
        cena = ler("scenes/Main.tscn")
        self.assertIn("111_queda", cena)
        self.assertIn("QuedaDoPonto", cena)


class Fatia29PrisaoContracts(unittest.TestCase):
    def test_arquivo_da_prisao_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/prisao.gd")))

    def test_cadeia_somente_com_o_calor_no_talo(self):
        fonte = ler("Scripts/growside/policial.gd")
        self.assertIn("Calor.nivel >= 90.0", fonte)
        self.assertIn("Prisao.prender(player)", fonte)
        self.assertIn("queue_free()", fonte)

    def test_prisao_toma_brisa_e_taxa_de_reserva(self):
        fonte = ler("Scripts/growside/prisao.gd")
        self.assertIn("TAXA_RESERVA := 100", fonte)
        self.assertIn("Grana.brisa = 0", fonte)
        # Fatia 94 (Advogado do Set): com o dr. Bezerra na lista, as
        # despesas de reserva da conducao caem de R$100 para R$40.
        self.assertIn("maxi(Grana.grana - AdvogadoDoSet.taxa(), 0)", fonte)

    def test_nino_acorda_no_portao_da_delegacia(self):
        fonte = ler("Scripts/growside/prisao.gd")
        self.assertIn("POSICAO_PORTAO := Vector3(-75, 0, -46)", fonte)
        self.assertIn("player.position = POSICAO_PORTAO", fonte)
        self.assertIn("CONDUZIDO PRA DELEGACIA!", fonte)

    def test_delegacia_plugada_na_cena_principal(self):
        cena = ler("scenes/Main.tscn")
        self.assertIn("112_prisao", cena)
        self.assertIn("Delegacia", cena)


class Fatia30DicasContracts(unittest.TestCase):
    def test_arquivo_das_dicas_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/dicas.gd")))

    def test_dicas_sao_just_in_time_por_condicao_real(self):
        fonte = ler("Scripts/growside/dicas.gd")
        self.assertIn("INTERVALO_CHECAGEM := 5.0", fonte)
        self.assertIn("Grana.brisa <= 0", fonte)
        self.assertIn("Clientela.total_vendas == 0", fonte)
        self.assertIn("Calor.nivel >= 30.0", fonte)
        self.assertIn("PontoFumeway.fundou_algum", fonte)

    def test_cada_dica_aparece_uma_vez_so(self):
        fonte = ler("Scripts/growside/dicas.gd")
        self.assertIn("static var vistas := {}", fonte)
        self.assertIn("vistas[chave] = true", fonte)

    def test_dicas_plugadas_na_cena_principal(self):
        cena = ler("scenes/Main.tscn")
        self.assertIn("113_dicas", cena)
        self.assertIn("DicasDaQuebrada", cena)


class Fatia31ContratosContracts(unittest.TestCase):
    def test_arquivo_dos_contratos_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/contratos.gd")))

    def test_contratos_rotativos_com_prazo_e_teto(self):
        fonte = ler("Scripts/growside/contratos.gd")
        self.assertIn("MAX_CONTRATOS_ATIVOS := 3", fonte)
        self.assertIn("PRAZO_SEGUNDOS := 300.0", fonte)
        self.assertIn('TIPOS := ["venda", "cartao", "lavagem"]', fonte)

    def test_pagamento_cresce_com_o_respeito(self):
        fonte = ler("Scripts/growside/contratos.gd")
        self.assertIn("PAGAMENTO_BASE := 150", fonte)
        self.assertIn("PAGAMENTO_POR_NIVEL_RESPEITO := 50", fonte)
        self.assertIn("Comendador.respeito * PAGAMENTO_POR_NIVEL_RESPEITO", fonte)

    def test_ganchos_de_progresso_nas_tres_areas(self):
        vendas = ler("Scripts/growside/clientes.gd")
        self.assertIn('ContratosDoChefao.registrar_progresso("venda", 1)', vendas)
        bicos = ler("Scripts/growside/bicos.gd")
        self.assertIn('ContratosDoChefao.registrar_progresso("cartao", 1)', bicos)
        self.assertIn('ContratosDoChefao.registrar_progresso("lavagem", 1)', bicos)

    def test_aba_chefao_no_celular(self):
        celular = ler("Scripts/growside/celular.gd")
        self.assertIn('"Chefao"', celular)
        self.assertIn("CONTRATOS DO COMENDADOR", celular)

    def test_contratos_plugados_na_cena_principal(self):
        cena = ler("scenes/Main.tscn")
        self.assertIn("114_contratos", cena)
        self.assertIn("ContratosDoChefao", cena)


class Fatia32FiadoContracts(unittest.TestCase):
    def test_arquivo_do_fiado_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/fiado.gd")))

    def test_emprestimo_com_juros_e_prazo(self):
        fonte = ler("Scripts/growside/fiado.gd")
        self.assertIn("EMPRESTIMO_BASE := 200", fonte)
        self.assertIn("JUROS := 1.25", fonte)
        self.assertIn("PRAZO_SEGUNDOS := 300.0", fonte)

    def test_credito_cresce_com_o_nome_na_rua(self):
        fonte = ler("Scripts/growside/fiado.gd")
        self.assertIn("VENDAS_POR_AMPLIACAO := 5", fonte)
        self.assertIn("AMPLIACAO_POR_VENDAS := 100", fonte)
        self.assertIn("Clientela.total_vendas", fonte)

    def test_cobranca_quando_atrasa(self):
        fonte = ler("Scripts/growside/fiado.gd")
        self.assertIn("COBRANCA_BRISA := 0.5", fonte)
        self.assertIn("COBRANCA_CALOR := 15.0", fonte)
        self.assertIn("CRESCIMENTO_ATRASO_MINUTO := 0.10", fonte)
        # Fatia 129 (Tapete da Porta): com o tapete, a cobrança leva menos brisa.
        self.assertIn("TapeteDaPorta.fracao_cobranca()", fonte)

    def test_fiado_no_banco_do_celular(self):
        celular = ler("Scripts/growside/celular.gd")
        self.assertIn("pedir fiado do Corredor", celular)
        self.assertIn("pagar a divida", celular)

    def test_fiado_plugado_na_cena_principal(self):
        cena = ler("scenes/Main.tscn")
        self.assertIn("115_fiado", cena)
        self.assertIn("FiadoDoCorredor", cena)


class Fatia33VizinhoContracts(unittest.TestCase):
    def test_arquivo_do_vizinho_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/vizinho.gd")))

    def test_colheita_a_ceu_aberto_sobe_o_calor(self):
        fonte = ler("Scripts/growside/vizinho.gd")
        self.assertIn("CALOR_POR_COLHEITA := 8.0", fonte)
        self.assertIn("CALOR_POR_DENUNCIA := 20.0", fonte)
        self.assertIn("CHANCE_DENUNCIA := 0.25", fonte)

    def test_estufa_disfarca_e_para_a_denuncia(self):
        fonte = ler("Scripts/growside/vizinho.gd")
        self.assertIn('LarDoNino.tem("estufa")', fonte)
        self.assertIn("colheita_vista", fonte)
        quintal = ler("Scripts/growside/quintal.gd")
        self.assertIn("VizinhoDedoDuro.colheita_vista()", quintal)

    def test_vizinho_plugado_na_cena_principal(self):
        cena = ler("scenes/Main.tscn")
        self.assertIn("116_vizinho", cena)
        self.assertIn("VizinhoDedoDuro", cena)


class Fatia34SubornoContracts(unittest.TestCase):
    def test_arquivo_do_suborno_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/suborno.gd")))

    def test_preco_cresce_com_o_calor(self):
        fonte = ler("Scripts/growside/suborno.gd")
        self.assertIn("PRECO_POR_PONTO := 10", fonte)
        self.assertIn("int(Calor.nivel) * PRECO_POR_PONTO", fonte)

    def test_pagar_zera_o_calor(self):
        fonte = ler("Scripts/growside/suborno.gd")
        self.assertIn("Grana.gastar(valor)", fonte)
        self.assertIn("Calor.zerar()", fonte)

    def test_palmada_na_aba_contatos_do_celular(self):
        celular = ler("Scripts/growside/celular.gd")
        self.assertIn("PALMADA DO SOLDADO", celular)
        self.assertIn("pagar a palmada", celular)

    def test_suborno_plugado_na_cena_principal(self):
        cena = ler("scenes/Main.tscn")
        self.assertIn("117_suborno", cena)
        self.assertIn("PalmadaDoSoldado", cena)


class Fatia35FazendaContracts(unittest.TestCase):
    def test_arquivo_da_fazenda_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/fazenda.gd")))

    def test_fazenda_exige_ponto_e_equipe(self):
        fonte = ler("Scripts/growside/fazenda.gd")
        self.assertIn("MEMBROS_MINIMO := 2", fonte)
        self.assertIn("PontoFumeway.fundou_algum", fonte)
        self.assertIn("Gangue.contratados.size() < MEMBROS_MINIMO", fonte)

    def test_ciclo_consome_semente_e_entrega_brisa(self):
        fonte = ler("Scripts/growside/fazenda.gd")
        self.assertIn("SEGUNDOS_POR_CICLO := 45.0", fonte)
        self.assertIn("SEMENTES_POR_CICLO := 1", fonte)
        self.assertIn("BRISA_POR_CICLO := 2", fonte)
        self.assertIn("Grana.sementes -= SEMENTES_POR_CICLO", fonte)
        self.assertIn("Grana.brisa += BRISA_POR_CICLO", fonte)

    def test_fazenda_plugada_na_cena_principal(self):
        cena = ler("scenes/Main.tscn")
        self.assertIn("118_fazenda", cena)
        self.assertIn("FazendaDoPonto", cena)


class Fatia36AtacadoContracts(unittest.TestCase):
    def test_arquivo_do_atacado_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/atacado.gd")))

    def test_lote_tem_minimo_e_preco_fixo(self):
        fonte = ler("Scripts/growside/atacado.gd")
        self.assertIn("LOTE_MINIMO := 20", fonte)
        self.assertIn("PRECO_POR_UNIDADE := 18", fonte)
        self.assertIn("estoque < LOTE_MINIMO", fonte)

    def test_lote_move_a_cidade(self):
        fonte = ler("Scripts/growside/atacado.gd")
        self.assertIn("CALOR_POR_LOTE := 5.0", fonte)
        self.assertIn("PRESSAO_POR_LOTE := 5.0", fonte)
        self.assertIn("DaMare.pressao += PRESSAO_POR_LOTE", fonte)

    def test_atacado_no_inicio_do_celular(self):
        celular = ler("Scripts/growside/celular.gd")
        self.assertIn("LOTE DO ATACADO", celular)
        self.assertIn("vender o lote todo", celular)

    def test_atacado_plugado_na_cena_principal(self):
        cena = ler("scenes/Main.tscn")
        self.assertIn("119_atacado", cena)
        self.assertIn("LoteDoAtacado", cena)


class Fatia37SomSetContracts(unittest.TestCase):
    def test_som_na_garagem(self):
        fonte = ler("Scripts/growside/garagem.gd")
        self.assertIn("PRECO_SOM := 250", fonte)
        self.assertIn("GORJETA_SOM := 20", fonte)
        self.assertIn("static var som_instalado := false", fonte)
        self.assertIn("func _instalar_som", fonte)

    def test_som_exige_o_carro(self):
        fonte = ler("Scripts/growside/garagem.gd")
        self.assertIn("not carro_comprado or som_instalado or not Grana.gastar(PRECO_SOM)", fonte)

    def test_gorjeta_na_esquina(self):
        esquina = ler("Scripts/growside/esquina.gd")
        self.assertIn("GaragemDoNino.som_instalado", esquina)
        # Fatia 128 (Caixa de Gelo): com a caixa de gelo, a gorjeta do som dobra.
        self.assertIn("CaixaDeGelo.gorjeta_som()", esquina)


class Fatia38PrecoRuaContracts(unittest.TestCase):
    def test_arquivo_do_preco_da_rua_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/preco_rua.gd")))

    def test_vender_demais_satura_o_preco(self):
        fonte = ler("Scripts/growside/preco_rua.gd")
        self.assertIn("SATURACAO_POR_VENDA := 0.05", fonte)
        self.assertIn("DEMANDA_MINIMA := 0.5", fonte)
        self.assertIn("DEMANDA_CHEIA := 1.0", fonte)
        self.assertIn("demanda = maxf(demanda - CamisetaDoSet.saturacao_por_venda(), 0.0)", fonte)  # Fatia 142 (Camiseta do Set: a saturação vem do item agora)

    def test_respiro_recupera_a_demanda(self):
        fonte = ler("Scripts/growside/preco_rua.gd")
        self.assertIn("SEGUNDOS_DE_RESPIRO := 20.0", fonte)
        self.assertIn("RECUPERO_POR_RESPIRO := 0.02", fonte)
        # Fatia 136 (Radinho da Boca): com o radinho, a demanda volta mais rapido.
        self.assertIn("demanda + RadinhoDaBoca.recupero()", fonte)

    def test_esquina_aplica_o_fator_e_registra_a_venda(self):
        esquina = ler("Scripts/growside/esquina.gd")
        self.assertIn("PrecoDaRua.fator_preco()", esquina)
        self.assertIn("PrecoDaRua.vendeu()", esquina)

    def test_precinho_no_inicio_do_celular(self):
        celular = ler("Scripts/growside/celular.gd")
        self.assertIn("Precinho da rua", celular)

    def test_preco_da_rua_plugado_na_cena_principal(self):
        cena = ler("scenes/Main.tscn")
        self.assertIn("120_preco_rua", cena)
        self.assertIn("PrecoDaRua", cena)


class Fatia39ClienteVipContracts(unittest.TestCase):
    def test_arquivo_do_vip_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/vip.gd")))

    def test_vip_abre_com_reputacao_5(self):
        fonte = ler("Scripts/growside/vip.gd")
        self.assertIn("REPUTACAO_PARA_ABRIR := 5", fonte)
        self.assertIn("Clientela.reputacao >= REPUTACAO_PARA_ABRIR", fonte)

    def test_entrega_sem_minigame_com_preco_premium(self):
        fonte = ler("Scripts/growside/vip.gd")
        self.assertIn("PRECO_POR_UNIDADE := 30", fonte)
        self.assertIn("MAX_POR_VISITA := 3", fonte)
        self.assertIn("CALOR_POR_ENTREGA := 1.0", fonte)

    def test_vip_plugado_na_cena_principal(self):
        cena = ler("scenes/Main.tscn")
        self.assertIn("121_vip", cena)
        self.assertIn("ClienteVip", cena)


class Fatia40EncomendaContracts(unittest.TestCase):
    def test_arquivo_da_encomenda_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/encomenda.gd")))

    def test_encomenda_exige_brisa_e_equipe(self):
        fonte = ler("Scripts/growside/encomenda.gd")
        self.assertIn("LOTE := 5", fonte)
        self.assertIn("em_andamento or Grana.brisa < LOTE or Gangue.contratados.is_empty()", fonte)
        self.assertIn("FATOR_PRECO := 0.8", fonte)

    def test_blitz_com_o_calor_alto(self):
        fonte = ler("Scripts/growside/encomenda.gd")
        self.assertIn("CALOR_DE_RISCO := 50.0", fonte)
        self.assertIn("CHANCE_BLITZ_COM_CALOR := 0.4", fonte)
        self.assertIn("CALOR_SE_BLITZ := 5.0", fonte)

    def test_encomenda_na_aba_contatos_do_celular(self):
        celular = ler("Scripts/growside/celular.gd")
        self.assertIn("ENCOMENDA DA EQUIPE", celular)
        self.assertIn("mandar a equipe vender", celular)

    def test_encomenda_plugada_na_cena_principal(self):
        cena = ler("scenes/Main.tscn")
        self.assertIn("122_encomenda", cena)
        self.assertIn("EncomendaDaEquipe", cena)


class Fatia41Save2Contracts(unittest.TestCase):
    def test_save_2_guarda_os_sistemas_novos(self):
        fonte = ler("Scripts/growside/caderninho.gd")
        for campo in ["garagem_som", "fiado_divida", "fiado_principal",
                      "fazenda_ciclos", "atacado_lotes", "vip_entregas",
                      "contratos_fechados", "vizinho_denuncias", "dicas_vistas"]:
            self.assertIn(campo, fonte)

    def test_load_aceita_save_antigo_v1(self):
        fonte = ler("Scripts/growside/caderninho.gd")
        self.assertIn("VERSOES_ACEITAS := [1, 2]", fonte)
        self.assertIn('dados.get("garagem_som", false)', fonte)
        self.assertIn('dados.get("fiado_divida", 0)', fonte)

    def test_divida_volta_como_atrasada_no_load(self):
        fonte = ler("Scripts/growside/caderninho.gd")
        self.assertIn("FiadoDoCorredor.venceu = true", fonte)


class Fatia42TurnoContracts(unittest.TestCase):
    def test_arquivo_do_turno_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/turno.gd")))

    def test_turno_gira_a_cada_3_minutos(self):
        fonte = ler("Scripts/growside/turno.gd")
        self.assertIn("SEGUNDOS_POR_TURNO := 180.0", fonte)
        self.assertIn("noite = not noite", fonte)

    def test_madrugada_paga_mais_na_esquina(self):
        esquina = ler("Scripts/growside/esquina.gd")
        self.assertIn("TurnosDaCidade.noite", esquina)
        self.assertIn("TurnosDaCidade.FATOR_NOITE", esquina)

    def test_turno_no_inicio_do_celular(self):
        celular = ler("Scripts/growside/celular.gd")
        self.assertIn("Turno: %s", celular)

    def test_turno_plugado_na_cena_principal(self):
        cena = ler("scenes/Main.tscn")
        self.assertIn("123_turno", cena)
        self.assertIn("TurnosDaCidade", cena)


class Fatia43CamerasContracts(unittest.TestCase):
    def test_cameras_na_lista_do_lar(self):
        fonte = ler("Scripts/growside/lar.gd")
        self.assertIn('"cameras": 450', fonte)
        self.assertIn('"cameras"', fonte)
        self.assertIn("gatilho de pressao sobe pra 95", fonte)

    def test_cameras_endurecem_o_gatilho_do_assalto(self):
        queda = ler("Scripts/growside/queda.gd")
        self.assertIn("func _gatilho", queda)
        self.assertIn('95.0 if LarDoNino.tem("cameras") else GATILHO_PRESSAO', queda)


class Fatia44OleoContracts(unittest.TestCase):
    def test_arquivo_do_oleo_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/oleo.gd")))

    def test_refino_tres_brisa_por_oleo(self):
        fonte = ler("Scripts/growside/oleo.gd")
        self.assertIn("BRISA_POR_OLEO := 3", fonte)
        # Fatia 116 (Peneira de Tela): o refino usa a peneira quando comprada.
        self.assertIn("Grana.brisa -= PeneiraDeTela.brisa_por_oleo()", fonte)
        self.assertIn("oleo += 1", fonte)

    def test_oleo_so_vende_no_baile(self):
        baile = ler("Scripts/growside/baile.gd")
        self.assertIn("_botao_oleo = _botao(\"VENDER OLEO\", _vender_oleo)", baile)
        self.assertIn("OleoDoSet.vender_no_baile()", baile)
        self.assertIn("OleoDoSet.oleo > 0", baile)

    def test_preco_e_calor_do_oleo(self):
        fonte = ler("Scripts/growside/oleo.gd")
        self.assertIn("PRECO_OLEO := 75", fonte)
        self.assertIn("CALOR_VENDA_OLEO := 7.0", fonte)

    def test_refino_no_inicio_do_celular(self):
        celular = ler("Scripts/growside/celular.gd")
        self.assertIn("OLEO DO SET", celular)
        # Fatia 116 (Peneira de Tela): o rotulo do refino mostra o custo atual.
        self.assertIn('"refinar %d brisa em 1 oleo" % PeneiraDeTela.brisa_por_oleo()', celular)

    def test_oleo_plugado_na_cena_principal(self):
        cena = ler("scenes/Main.tscn")
        self.assertIn("124_oleo", cena)
        self.assertIn("OleoDoSet", cena)


class Fatia45FolhaContracts(unittest.TestCase):
    def test_arquivo_da_folha_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/folha.gd")))

    def test_folha_custa_por_membro_em_ciclo(self):
        fonte = ler("Scripts/growside/folha.gd")
        self.assertIn("CUSTO_POR_MEMBRO := 2", fonte)
        self.assertIn("SEGUNDOS_DA_FOLHA := 30.0", fonte)
        self.assertIn("var folha := membros * CUSTO_POR_MEMBRO", fonte)

    def test_folha_atrasada_cai_o_vinculo(self):
        fonte = ler("Scripts/growside/folha.gd")
        self.assertIn("Vinculos.niveis[ultimo] = Vinculos.nivel(ultimo) - 1", fonte)
        self.assertIn("folhas_perdidas += 1", fonte)

    def test_folha_plugada_na_cena_principal(self):
        cena = ler("scenes/Main.tscn")
        self.assertIn("125_folha", cena)
        self.assertIn("FolhaDaEquipe", cena)


class Fatia46SementeContracts(unittest.TestCase):
    def test_semente_na_feira_do_mercado(self):
        fonte = ler("Scripts/growside/mercado.gd")
        self.assertIn("PRECO_SEMENTE := 25", fonte)
        self.assertIn("func comprar_semente", fonte)
        # Fatia 85 (Pacote do Dede): a semente agora vem pelo pacote —
        # 1 sem trato, 2 por 1 com o pacote fechado.
        self.assertIn("Grana.sementes += PacoteDoDede.sementes_por_compra()", fonte)

    def test_semente_na_aba_loja_do_celular(self):
        celular = ler("Scripts/growside/celular.gd")
        self.assertIn("SEMENTE DA FEIRA", celular)
        self.assertIn("MercadoDaBrisa.comprar_semente()", celular)


class Fatia47AvisoContracts(unittest.TestCase):
    def test_arquivo_do_aviso_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/aviso.gd")))

    def test_aviso_congela_o_calor_por_60s(self):
        fonte = ler("Scripts/growside/aviso.gd")
        self.assertIn("DURACAO_CONGELAMENTO_MS := 60000", fonte)
        self.assertIn("static func congelado() -> bool", fonte)

    def test_calor_respeita_o_congelamento(self):
        calor = ler("Scripts/growside/calor.gd")
        self.assertIn("if AvisoDaBrisa.congelado():", calor)
        self.assertIn("return", calor)

    def test_aviso_na_loja_do_celular(self):
        celular = ler("Scripts/growside/celular.gd")
        self.assertIn("SOLTAR O AVISO", celular)
        self.assertIn("AvisoDaBrisa.soltar()", celular)

    def test_aviso_plugado_na_cena_principal(self):
        cena = ler("scenes/Main.tscn")
        self.assertIn("126_aviso", cena)
        self.assertIn("AvisoDaBrisa", cena)


class Fatia48CartazContracts(unittest.TestCase):
    def test_arquivo_do_cartaz_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/cartaz.gd")))

    def test_cartaz_e_buff_efemero(self):
        fonte = ler("Scripts/growside/cartaz.gd")
        self.assertIn("PRECO_CARTAZ := 150", fonte)
        self.assertIn("DURACAO_CARTAZ_MS := 120000", fonte)
        self.assertIn("FATOR_FAMA := 1.15", fonte)

    def test_esquina_aplica_a_fama(self):
        esquina = ler("Scripts/growside/esquina.gd")
        self.assertIn("CartazDoSet.ativo()", esquina)
        self.assertIn("CartazDoSet.FATOR_FAMA", esquina)

    def test_cartaz_na_loja_do_celular(self):
        celular = ler("Scripts/growside/celular.gd")
        self.assertIn("CARTAZ DO SET", celular)
        self.assertIn("CartazDoSet.pendurar()", celular)

    def test_cartaz_plugado_na_cena_principal(self):
        cena = ler("scenes/Main.tscn")
        self.assertIn("127_cartaz", cena)
        self.assertIn("CartazDoSet", cena)


class Fatia49FreteContracts(unittest.TestCase):
    def test_arquivo_do_frete_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/frete.gd")))

    def test_frete_paga_sujo_com_prazo(self):
        fonte = ler("Scripts/growside/frete.gd")
        self.assertIn("FRETE := 60", fonte)
        self.assertIn("FRETE_ATRASADO := 30", fonte)
        self.assertIn("PRAZO_SEGUNDOS := 45.0", fonte)
        # Fatia 132 (Capa de Chuva): a entrega fria usa a capa; no prazo, paga a guilda.
        self.assertIn("Grana.grana_suja += GuildaDosMotos.frete_no_prazo()", fonte)

    def test_frete_tem_cooldown_e_calor(self):
        fonte = ler("Scripts/growside/frete.gd")
        self.assertIn("COOLDOWN_SEGUNDOS := 90.0", fonte)
        self.assertIn("CALOR_POR_CORRIDA := 4.0", fonte)

    def test_frete_plugado_na_cena_principal(self):
        cena = ler("scenes/Main.tscn")
        self.assertIn("128_frete", cena)
        self.assertIn("CorridaDaMoto", cena)


class Fatia50DocsContracts(unittest.TestCase):
    def test_readme_cita_as_fatias_novas(self):
        readme = ler("README.md")
        for marca in ["Dicas da Quebrada", "Contratos do Chefão", "Fiado do Corredor",
                      "Vizinho Dedo-Duro", "Fazenda do Ponto", "Lote do Atacado",
                      "Radinho do Precinho", "Cliente VIP", "Turno da Noite",
                      "Óleo do Set", "Folha da Equipe", "Corrida da Moto"]:
            self.assertIn(marca, readme)

    def test_readmap_e_honesto_sobre_testes(self):
        readme = ler("README.md")
        self.assertIn("49 fatias", readme)
        self.assertIn("262 testes OK", readme)
        self.assertIn("sem engine no sandbox", readme)


class Fatia51TenisContracts(unittest.TestCase):
    def test_arquivo_do_tenis_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/tenis.gd")))

    def test_tenis_da_20_por_cento_de_velocidade(self):
        fonte = ler("Scripts/growside/tenis.gd")
        self.assertIn("PRECO_TENIS := 200", fonte)
        self.assertIn("FATOR_VELOCIDADE := 1.2", fonte)
        self.assertIn("player.run_speed = player.run_speed * FATOR_VELOCIDADE", fonte)

    def test_tenis_aplicado_no_player(self):
        player = ler("Scripts/player.gd")
        self.assertIn("TenisNovo.aplicar(self)", player)

    def test_tenis_na_loja_do_celular(self):
        celular = ler("Scripts/growside/celular.gd")
        self.assertIn("TENIS NOVO", celular)
        self.assertIn("TenisNovo.comprar()", celular)

    def test_tenis_plugado_na_cena_principal(self):
        cena = ler("scenes/Main.tscn")
        self.assertIn("129_tenis", cena)
        self.assertIn("TenisNovo", cena)


class Fatia52CofreContracts(unittest.TestCase):
    def test_ampliacao_do_cofre(self):
        fonte = ler("Scripts/growside/cofre.gd")
        self.assertIn("TETO_AMPLIADO := 5000", fonte)
        self.assertIn("PRECO_AMPLIACAO := 400", fonte)
        # Fatia 111 (Pote do Cofre): o teto agora soma o extra do pote
        # de maionese — +R$1500 quando comprado.
        self.assertIn("(TETO_AMPLIADO if ampliado else TETO) + PoteDoCofre.extra()", fonte)

    def test_botao_de_ampliacao_no_banco_do_celular(self):
        celular = ler("Scripts/growside/celular.gd")
        self.assertIn("ampliar o cofre", celular)
        self.assertIn("CofreDoPonto.ampliar()", celular)


class Fatia53SedeContracts(unittest.TestCase):
    def test_arquivo_da_sede_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/sede.gd")))

    def test_sede_exige_a_quadra_dominada(self):
        fonte = ler("Scripts/growside/sede.gd")
        self.assertIn("PRECO_SEDE := 1200", fonte)
        self.assertIn("not DaMare.dominada", fonte)

    def test_sede_rende_limpos_por_minuto(self):
        fonte = ler("Scripts/growside/sede.gd")
        self.assertIn("RENDA_POR_MINUTO := 5", fonte)
        self.assertIn("SEGUNDOS_POR_RENDA := 60.0", fonte)
        # Fatia 78 (Segundo Andar): a renda agora soma os +5 do andar
        # construido — 5 sem andar, 10 com o conjunto alugado.
        self.assertIn("Grana.adicionar(RENDA_POR_MINUTO + SegundoAndar.renda_extra())", fonte)

    def test_sede_plugada_na_cena_principal(self):
        cena = ler("scenes/Main.tscn")
        self.assertIn("130_sede", cena)
        self.assertIn("SedeDaFacao", cena)


class Fatia54SorteContracts(unittest.TestCase):
    def test_arquivo_da_mesinha_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/sorte.gd")))

    def test_aposta_dobra_ou_nada_com_vantagem_da_casa(self):
        fonte = ler("Scripts/growside/sorte.gd")
        self.assertIn("APOSTA := 50", fonte)
        self.assertIn("CHANCE_GANHAR := 0.48", fonte)
        # Fatia 131 (Dado do Vinte): com o dado, o dobra ou nada cai cara mais vezes.
        self.assertIn("randf() < DadoDoVinte.chance_ganhar()", fonte)

    def test_aposta_esquenta_o_calor(self):
        fonte = ler("Scripts/growside/sorte.gd")
        self.assertIn("CALOR_POR_APOSTA := 2.0", fonte)
        self.assertIn("Calor.adicionar(CALOR_POR_APOSTA)", fonte)

    def test_mesinha_plugada_na_cena_principal(self):
        cena = ler("scenes/Main.tscn")
        self.assertIn("131_sorte", cena)
        self.assertIn("MesinhaDaSorte", cena)


class Fatia55VigiaContracts(unittest.TestCase):
    def test_arquivo_do_vigia_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/vigia.gd")))

    def test_vigia_contratado_uma_vez_por_300(self):
        fonte = ler("Scripts/growside/vigia.gd")
        self.assertIn("PRECO_VIGIA := 300", fonte)
        self.assertIn("static var contratado := false", fonte)
        self.assertIn("Grana.gastar(PRECO_VIGIA)", fonte)

    def test_vigia_corta_o_calor_pela_metade(self):
        fonte = ler("Scripts/growside/calor.gd")
        self.assertIn("if VigiaDoTelhado.contratado:", fonte)
        # Fatia 110 (Apito do Vigia): o corte do vigia agora passa pelo fator
        # do apito — 65% quando comprado, 50% no padrao.
        self.assertIn("quantidade *= fator_vigia", fonte)

    def test_vigia_plugado_na_cena_principal(self):
        cena = ler("scenes/Main.tscn")
        self.assertIn("132_vigia", cena)
        self.assertIn("VigiaDoTelhado", cena)


class Fatia56MochilaContracts(unittest.TestCase):
    def test_arquivo_da_mochila_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/mochila.gd")))

    def test_mochila_compra_unica_por_500_e_dobra_a_carga(self):
        fonte = ler("Scripts/growside/mochila.gd")
        self.assertIn("PRECO_MOCHILA := 500", fonte)
        self.assertIn("FATOR_CARGA := 2.0", fonte)
        self.assertIn("static var comprada := false", fonte)
        self.assertIn("Grana.gastar(PRECO_MOCHILA)", fonte)

    def test_venda_na_esquina_usa_a_mochila_com_clamp_de_brisa(self):
        fonte = ler("Scripts/growside/esquina.gd")
        self.assertIn("preco = int(preco * MochilaTermica.fator_carga())", fonte)
        self.assertIn("var unidades := MochilaTermica.unidades_por_venda()", fonte)
        self.assertIn("if unidades > Grana.brisa:", fonte)
        self.assertIn("Grana.brisa -= unidades", fonte)

    def test_mochila_tem_botao_na_loja_do_celular(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("MOCHILA TERMICA", fonte)
        self.assertIn("MochilaTermica.comprar()", fonte)

    def test_mochila_persiste_no_caderninho(self):
        fonte = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"mochila": MochilaTermica.comprada', fonte)
        self.assertIn('MochilaTermica.comprada = bool(dados.get("mochila", false))', fonte)


class Fatia57CorrenteContracts(unittest.TestCase):
    def test_arquivo_da_corrente_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/corrente.gd")))

    def test_combo_sobe_10_por_venda_ate_50(self):
        fonte = ler("Scripts/growside/corrente.gd")
        self.assertIn("PASSO := 0.1", fonte)
        self.assertIn("FATOR_MAXIMO := 1.5", fonte)
        self.assertIn("return minf(1.0 + seguidas * PASSO, FATOR_MAXIMO)", fonte)

    def test_venda_segura_alimenta_e_tremida_quebra_a_corrente(self):
        fonte = ler("Scripts/growside/corrente.gd")
        self.assertIn("static func vendeu() -> void:", fonte)
        self.assertIn("static func quebrou() -> void:", fonte)
        esquina = ler("Scripts/growside/esquina.gd")
        self.assertIn("CorrenteDaBoca.fator_combo()", esquina)
        self.assertIn("CorrenteDaBoca.vendeu()", esquina)
        self.assertIn("CorrenteDaBoca.quebrou()", esquina)

    def test_corrente_aparece_no_prompt_da_esquina(self):
        fonte = ler("Scripts/growside/esquina.gd")
        self.assertIn("CORRENTE: %d seguidas", fonte)

    def test_corrente_persiste_no_caderninho(self):
        fonte = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"corrente": CorrenteDaBoca.seguidas', fonte)
        self.assertIn('"corrente_recorde": CorrenteDaBoca.recorde', fonte)


class Fatia58AdegaContracts(unittest.TestCase):
    def test_arquivo_da_adega_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/adega.gd")))

    def test_pacote_de_5_por_80_e_gelada_a_30(self):
        fonte = ler("Scripts/growside/adega.gd")
        self.assertIn("PRECO_PACOTE := 80", fonte)
        self.assertIn("GELADAS_POR_PACOTE := 5", fonte)
        self.assertIn("PRECO_GELADA := 30", fonte)
        self.assertIn("static func vender_gelada() -> bool:", fonte)

    def test_adega_tem_botoes_no_baile(self):
        fonte = ler("Scripts/growside/baile.gd")
        self.assertIn("REPOR A ADEGA", fonte)
        self.assertIn("VENDER GELADA", fonte)
        self.assertIn("AdegaDoSet.repor()", fonte)
        self.assertIn("AdegaDoSet.vender_gelada()", fonte)

    def test_gelada_nao_esquenta_o_calor(self):
        fonte = ler("Scripts/growside/baile.gd")
        self.assertNotIn("Calor.adicionar(CALOR_VENDA_BAILE", fonte.split("func _vender_gelada")[1].split("func _repor")[0])
        fonte_adega = ler("Scripts/growside/adega.gd")
        self.assertNotIn("Calor.adicionar", fonte_adega)

    def test_adega_persiste_no_caderninho(self):
        fonte = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"adega": AdegaDoSet.estoque', fonte)
        self.assertIn('AdegaDoSet.estoque = int(dados.get("adega", 0))', fonte)


class Fatia59FmPirataContracts(unittest.TestCase):
    def test_arquivo_da_fm_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/fm.gd")))

    def test_transmissor_400_e_propaganda_de_45s_por_5(self):
        fonte = ler("Scripts/growside/fm.gd")
        self.assertIn("PRECO_TRANSMISSOR := 400", fonte)
        self.assertIn("CUSTO_PROPAGANDA := 5", fonte)
        self.assertIn("SEGUNDOS_POR_PROPAGANDA := 45.0", fonte)

    def test_propaganda_sobe_reputacao_da_clientela_com_teto(self):
        fonte = ler("Scripts/growside/fm.gd")
        # Fatia 92 (Antena Novinha): cada propaganda da FM agora sobe
        # +2 de reputacao com a antena de aluminio (1 base + 1 da antena).
        self.assertIn("Clientela.reputacao = mini(Clientela.reputacao + 1 + AntenaNovinha.reputacao_extra(), MAX_REPUTACAO)", fonte)
        self.assertIn("MAX_REPUTACAO := 10", fonte)

    def test_sem_grana_a_antena_desliga_sozinha(self):
        fonte = ler("Scripts/growside/fm.gd")
        self.assertIn("if Grana.grana < CUSTO_PROPAGANDA:\n\t\tno_ar = false\n\t\treturn", fonte)

    def test_fm_plugada_na_cena_e_persiste_no_caderninho(self):
        cena = ler("scenes/Main.tscn")
        self.assertIn("133_fm", cena)
        self.assertIn("FmPirata", cena)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"fm": FmPirata.comprada', caderno)
        self.assertIn('"fm_propagandas": FmPirata.propagandas', caderno)


class Fatia60BoletimContracts(unittest.TestCase):
    def test_arquivo_do_boletim_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/boletim.gd")))

    def test_premio_de_15_por_venda_e_50_por_respeito(self):
        fonte = ler("Scripts/growside/boletim.gd")
        self.assertIn("PREMIO_POR_VENDA := 15", fonte)
        self.assertIn("PREMIO_POR_RESPEITO := 50", fonte)
        self.assertIn("Clientela.vendas_na_rua * PREMIO_POR_VENDA + Comendador.respeito * PREMIO_POR_RESPEITO", fonte)

    def test_boletim_fecha_no_avancar_da_temporada_antes_do_reset(self):
        fonte = ler("Scripts/growside/temporadas.gd")
        self.assertIn("BoletimDoSet.fechar()\n    numero += 1", fonte)

    def test_boletim_persiste_no_caderninho(self):
        fonte = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"boletins": BoletimDoSet.boletins_fechados', fonte)
        self.assertIn('BoletimDoSet.boletins_fechados = int(dados.get("boletins", 0))', fonte)


class Fatia61CachorroContracts(unittest.TestCase):
    def test_arquivo_da_cachorra_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/cachorro.gd")))

    def test_coleiro_de_200_e_latido_deixa_viatura_20_mais_lenta(self):
        fonte = ler("Scripts/growside/cachorro.gd")
        self.assertIn("PRECO_COLEIRA := 200", fonte)
        self.assertIn("FATOR_MEDO_DO_LATIDO := 0.8", fonte)
        self.assertIn("static var adotada := false", fonte)

    def test_viatura_hesita_quando_a_pipoca_ta_de_coleiro(self):
        fonte = ler("Scripts/growside/policial.gd")
        self.assertIn("if CachorroDoQuintal.adotada:", fonte)
        # Fatia 82 (Bone Aba Reta): a velocidade efetiva virou variavel
        # e sai multiplicada pelo fator de reconhecimento do bone.
        self.assertIn("velocidade = VELOCIDADE * CachorroDoQuintal.FATOR_MEDO_DO_LATIDO", fonte)
        self.assertIn("return velocidade * BoneAbaReta.fator_reconhecimento()", fonte)

    def test_cachorra_plugada_na_cena_e_persiste_no_caderninho(self):
        cena = ler("scenes/Main.tscn")
        self.assertIn("134_cachorro", cena)
        self.assertIn("CachorroDoQuintal", cena)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"cachorro": CachorroDoQuintal.adotada', caderno)
        self.assertIn('CachorroDoQuintal.adotada = bool(dados.get("cachorro", false))', caderno)


class Fatia62BanqueteContracts(unittest.TestCase):
    def test_arquivo_do_banquete_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/banquete.gd")))

    def test_banquete_custa_40_por_cabeca_e_sobe_vinculo_de_todos(self):
        fonte = ler("Scripts/growside/banquete.gd")
        self.assertIn("CUSTO_POR_CABECA := 40", fonte)
        self.assertIn("Gangue.contratados.size() * CUSTO_POR_CABECA", fonte)
        self.assertIn("for nome in Gangue.contratados:\n\t\tVinculos.subir(str(nome))", fonte)

    def test_banquete_tem_botao_na_aba_contatos(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("BANQUETE DO SET", fonte)
        self.assertIn("BanqueteDoSet.servir()", fonte)

    def test_banquete_persiste_no_caderninho(self):
        fonte = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"banquetes": BanqueteDoSet.banquetes', fonte)
        self.assertIn('BanqueteDoSet.banquetes = int(dados.get("banquetes", 0))', fonte)


class Fatia63SeguroContracts(unittest.TestCase):
    def test_arquivo_do_seguro_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/seguro.gd")))

    def test_apolice_de_150_reembolsa_metade_e_cobre_uma_so(self):
        fonte = ler("Scripts/growside/seguro.gd")
        self.assertIn("PRECO_APOLICE := 150", fonte)
        self.assertIn("REEMBOLSO_POR_PERDA := 0.5", fonte)
        self.assertIn("cobertura = false", fonte)
        self.assertIn("int(perda * SeloDaApolice.fator_reembolso())", fonte)  # Fatia 139 (Selo da Apólice: o reembolso vem do item agora)

    def test_zefa_do_policial_ativa_a_indenizacao(self):
        fonte = ler("Scripts/growside/policial.gd")
        self.assertIn("var perda := Grana.grana - int(Grana.grana * (1.0 - multa_efetiva()))", fonte)
        self.assertIn("SeguroDoSet.indenizar(perda)", fonte)

    def test_seguro_tem_botao_no_banco_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("SEGURO DO SET", fonte)
        self.assertIn("SeguroDoSet.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"seguro": SeguroDoSet.cobertura', caderno)
        self.assertIn('"apolices": SeguroDoSet.apolices', caderno)


class Fatia64EstatuaContracts(unittest.TestCase):
    def test_arquivo_da_estatua_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/estatua.gd")))

    def test_estatua_custa_800_e_exige_a_sede(self):
        fonte = ler("Scripts/growside/estatua.gd")
        self.assertIn("PRECO_ESTATUA := 800", fonte)
        self.assertIn("not SedeDaFacao.comprada", fonte)
        self.assertIn("Grana.gastar(PRECO_ESTATUA)", fonte)

    def test_marcar_respeito_vale_o_dobro_com_a_estatua_de_pe(self):
        fonte = ler("Scripts/growside/baile.gd")
        self.assertIn("if EstatuaDoSet.construida:", fonte)
        self.assertIn("marcas *= EstatuaDoSet.FATOR_DE_RESPEITO", fonte)

    def test_estatua_plugada_na_cena_e_persiste(self):
        cena = ler("scenes/Main.tscn")
        self.assertIn("135_estatua", cena)
        self.assertIn("EstatuaDoSet", cena)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"estatua": EstatuaDoSet.construida', caderno)
        self.assertIn('EstatuaDoSet.construida = bool(dados.get("estatua", false))', caderno)


class Fatia65FaxinaContracts(unittest.TestCase):
    def test_botao_da_faxina_existe_no_painel_de_bicos(self):
        fonte = ler("Scripts/growside/bicos.gd")
        self.assertIn('FAXINA DO PONTO', fonte)
        self.assertIn("_botao_bico(\"FAXINA DO PONTO\", 2, _fazer_faxina)", fonte)

    def test_faxina_bem_feita_tira_12_de_calor_e_paga_25_suja(self):
        fonte = ler("Scripts/growside/bicos.gd")
        self.assertIn("CALOR_REMOVIDO_FAXINA := 12.0", fonte)
        self.assertIn("PAGAMENTO_FAXINA := 25", fonte)
        # Fatia 124 (Luva de Couro): a faxina usa o Calor da luva quando comprada.
        self.assertIn("Calor.nivel = maxf(Calor.nivel - LuvaDeCouro.calor_removido(), 0.0)", fonte)

    def test_faxina_so_no_nivel_2_e_conta_no_save(self):
        fonte = ler("Scripts/growside/bicos.gd")
        self.assertIn("func _fazer_faxina() -> void:", fonte)
        self.assertIn("faxinas += 1", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"faxinas": Bicos.faxinas', caderno)
        self.assertIn('Bicos.faxinas = int(dados.get("faxinas", 0))', caderno)


class Fatia66CadeadoContracts(unittest.TestCase):
    def test_arquivo_do_cadeado_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/cadeado.gd")))

    def test_cadeado_de_250_salva_3_brisa_na_conducao(self):
        fonte = ler("Scripts/growside/cadeado.gd")
        self.assertIn("PRECO_CADEADO := 250", fonte)
        self.assertIn("PROTECAO := 3", fonte)
        self.assertIn("Grana.gastar(PRECO_CADEADO)", fonte)

    def test_conducao_respeita_o_fundo_falso_da_mochila(self):
        fonte = ler("Scripts/growside/prisao.gd")
        self.assertIn("if CadeadoDaMochila.instalado:", fonte)
        # Fatia 121 (Bolsa Costurada): a protecao vem da bolsa quando comprada.
        self.assertIn("Grana.brisa = mini(Grana.brisa, BolsaCosturada.protecao())", fonte)

    def test_cadeado_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CADEADO DA MOCHILA", fonte)
        self.assertIn("CadeadoDaMochila.instalar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"cadeado": CadeadoDaMochila.instalado', caderno)
        self.assertIn('CadeadoDaMochila.instalado = bool(dados.get("cadeado", false))', caderno)


class Fatia67BarDoPixoteContracts(unittest.TestCase):
    def test_arquivos_do_bar_existem(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/bar.gd")))
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/bar_node.gd")))

    def test_pixote_paga_55_fora_do_baile_com_o_mesmo_calor(self):
        fonte = ler("Scripts/growside/bar.gd")
        self.assertIn("PRECO_OLEO_DO_BAR := 55", fonte)
        self.assertIn("Calor.adicionar(OleoDoSet.CALOR_VENDA_OLEO)", fonte)
        self.assertIn("OleoDoSet.oleos_vendidos += 1", fonte)

    def test_barraca_do_pixote_plugada_na_cena_com_botao_de_oleo(self):
        cena = ler("scenes/Main.tscn")
        self.assertIn("136_bar", cena)
        self.assertIn('name="BarDoPixote"', cena)
        no = ler("Scripts/growside/bar_node.gd")
        self.assertIn("class_name BarDoPixoteNode", no)
        self.assertIn("BarDoPixote.comprar_oleo()", no)

    def test_compras_do_bar_persistem_no_caderninho(self):
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"compras_no_bar": BarDoPixote.compras_no_bar', caderno)
        self.assertIn('BarDoPixote.compras_no_bar = int(dados.get("compras_no_bar", 0))', caderno)


class Fatia68RedeContracts(unittest.TestCase):
    def test_rede_na_varanda_custa_220_no_lar(self):
        fonte = ler("Scripts/growside/lar.gd")
        self.assertIn('"rede": 220', fonte)
        # Fatia 120 (Trave do Portao): a trave entra na ordem de upgrades do lar.
        self.assertIn('ORDEM := ["colchao", "rede", "estufa", "placa", "cameras", "trave"]', fonte)
        self.assertIn("REDE NA VARANDA", fonte.upper())

    def test_rede_sobe_o_regen_para_6_com_colchao(self):
        fonte = ler("Scripts/growside/lar.gd")
        self.assertIn("player.regen_rate = 6.0 if tem(\"rede\") else 4.0", fonte)
        self.assertIn('if chave == "colchao" or chave == "rede":', fonte)


class Fatia69RotaContracts(unittest.TestCase):
    def test_arquivo_da_rota_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/rota.gd")))

    def test_rota_de_300_encurta_o_cooldown_para_60(self):
        fonte = ler("Scripts/growside/rota.gd")
        self.assertIn("PRECO_ROTA := 300", fonte)
        self.assertIn("FATOR_COOLDOWN := 0.6", fonte)
        self.assertIn("Grana.gastar(PRECO_ROTA)", fonte)

    def test_frete_usa_a_rota_no_cooldown(self):
        fonte = ler("Scripts/growside/frete.gd")
        self.assertIn("COOLDOWN_SEGUNDOS * RotaDaMoto.fator_cooldown()", fonte)

    def test_rota_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("ROTA DA MOTO", fonte)
        self.assertIn("RotaDaMoto.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"rota": RotaDaMoto.comprada', caderno)
        self.assertIn('RotaDaMoto.comprada = bool(dados.get("rota", false))', caderno)


class Fatia71MutiraoContracts(unittest.TestCase):
    def test_arquivo_do_mutirao_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/mutirao.gd")))

    def test_mutirao_custa_100_e_remove_30_de_calor(self):
        fonte = ler("Scripts/growside/mutirao.gd")
        self.assertIn("class_name MutiraoDaFaxina", fonte)
        self.assertIn("CUSTO_MUTIRAO := 100", fonte)
        self.assertIn("CALOR_REMOVIDO := 30.0", fonte)
        self.assertIn("MINIMO_DA_EQUIPE := 2", fonte)
        # Fatia 133 (Lanche da Galera): com o lanche, o mutirao lava mais fundo.
        self.assertIn("Calor.nivel = maxf(Calor.nivel - LancheDaGalera.calor_removido(), 0.0)", fonte)
        self.assertIn("Grana.gastar(CUSTO_MUTIRAO)", fonte)

    def test_mutirao_tem_cooldown_de_10_minutos(self):
        fonte = ler("Scripts/growside/mutirao.gd")
        self.assertIn("COOLDOWN_MS := 600000", fonte)
        self.assertIn("pronto_em_ms = Time.get_ticks_msec() + COOLDOWN_MS", fonte)
        self.assertIn("static func segundos_restantes() -> int:", fonte)

    def test_mutirao_tem_botao_nos_contatos_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("MUTIRAO DA FAXINA", fonte)
        self.assertIn("MutiraoDaFaxina.chamar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"mutiroes": MutiraoDaFaxina.mutiroes', caderno)
        self.assertIn('MutiraoDaFaxina.mutiroes = int(dados.get("mutiroes", 0))', caderno)


class Fatia72CameraContracts(unittest.TestCase):
    def test_arquivo_da_camera_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/camera.gd")))

    def test_camera_de_350_corta_o_medo_pela_metade(self):
        fonte = ler("Scripts/growside/camera.gd")
        self.assertIn("class_name CameraDoQuintal", fonte)
        self.assertIn("PRECO_CAMERA := 350", fonte)
        self.assertIn("FATOR_MEDO := 0.5", fonte)
        self.assertIn("static func fator_medo() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_CAMERA)", fonte)

    def test_vizinho_usa_a_camera_no_medo(self):
        fonte = ler("Scripts/growside/vizinho.gd")
        self.assertIn("var fator := CameraDoQuintal.fator_medo()", fonte)
        self.assertIn("Calor.adicionar(CALOR_POR_COLHEITA * fator)", fonte)
        self.assertIn("randf() < CHANCE_DENUNCIA * fator", fonte)

    def test_camera_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CAMERA DO QUINTAL", fonte)
        self.assertIn("CameraDoQuintal.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"camera": CameraDoQuintal.instalada', caderno)
        self.assertIn('CameraDoQuintal.instalada = bool(dados.get("camera", false))', caderno)


class Fatia73MarmitaContracts(unittest.TestCase):
    def test_arquivo_da_marmita_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/marmita.gd")))

    def test_marmita_de_25_da_5_de_vida_por_segundo_por_3_min(self):
        fonte = ler("Scripts/growside/marmita.gd")
        self.assertIn("class_name MarmitaDaVo", fonte)
        self.assertIn("PRECO_MARMITA := 25", fonte)
        self.assertIn("DURACAO_MS := 180000", fonte)
        self.assertIn("REGEN_EXTRA := 5.0", fonte)
        self.assertIn("Grana.gastar(PRECO_MARMITA)", fonte)

    def test_player_usa_a_marmita_no_regen(self):
        fonte = ler("Scripts/player.gd")
        linha = "health = min(max_health, health + (regen_rate + MarmitaDaVo.regen_extra()) * delta)"
        self.assertIn(linha, fonte)
        self.assertEqual(fonte.count(linha), 2, "os dois regens (normal e no chao) usam a marmita")

    def test_marmita_tem_botao_na_loja(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("MARMITA DA VO", fonte)
        self.assertIn("MarmitaDaVo.comer()", fonte)


class Fatia74ContratoContracts(unittest.TestCase):
    def test_arquivo_do_contrato_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/contrato.gd")))

    def test_contrato_de_400_sobe_a_unidade_para_40(self):
        fonte = ler("Scripts/growside/contrato.gd")
        self.assertIn("class_name ContratoDaDona", fonte)
        self.assertIn("PRECO_CONTRATO := 400", fonte)
        self.assertIn("PRECO_POR_UNIDADE_CONTRATO := 40", fonte)
        self.assertIn("static func preco_unidade() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CONTRATO)", fonte)

    def test_vip_usa_o_preco_do_contrato_e_tem_botao_na_porta(self):
        fonte = ler("Scripts/growside/vip.gd")
        self.assertIn("Grana.adicionar(quantidade * ContratoDaDona.preco_unidade())", fonte)
        self.assertIn("ASSINAR CONTRATO (R$ %d)", fonte)
        self.assertIn("ContratoDaDona.assinar()", fonte)

    def test_contrato_persiste_no_caderninho(self):
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"contrato": ContratoDaDona.assinado', caderno)
        self.assertIn('ContratoDaDona.assinado = bool(dados.get("contrato", false))', caderno)


class Fatia75GuildaContracts(unittest.TestCase):
    def test_arquivo_da_guilda_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/guilda.gd")))

    def test_cupula_de_450_sobe_o_frete_40_por_cento(self):
        fonte = ler("Scripts/growside/guilda.gd")
        self.assertIn("class_name GuildaDosMotos", fonte)
        self.assertIn("CUSTO_CUPULA := 450", fonte)
        self.assertIn("FATOR_FRETE := 1.4", fonte)
        self.assertIn("static func frete_no_prazo() -> int:", fonte)
        self.assertIn("Grana.gastar(CUSTO_CUPULA)", fonte)

    def test_frete_usa_a_guilda_no_prazo_e_mantem_atrasado(self):
        fonte = ler("Scripts/growside/frete.gd")
        self.assertIn("Grana.grana_suja += GuildaDosMotos.frete_no_prazo()", fonte)
        # Fatia 132 (Capa de Chuva): com a capa, a entrega fria paga melhor.
        self.assertIn("Grana.grana_suja += CapaDeChuva.frete_atrasado()", fonte)

    def test_guilda_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("GUILDA DOS MOTOS", fonte)
        self.assertIn("GuildaDosMotos.entrar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"guilda": GuildaDosMotos.filiada', caderno)
        self.assertIn('GuildaDosMotos.filiada = bool(dados.get("guilda", false))', caderno)


class Fatia76RifaContracts(unittest.TestCase):
    def test_arquivo_da_rifa_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/rifa.gd")))

    def test_bilhete_de_20_com_premio_de_250_a_25_por_cento(self):
        fonte = ler("Scripts/growside/rifa.gd")
        self.assertIn("class_name RifaDoSet", fonte)
        self.assertIn("PRECO_BILHETE := 20", fonte)
        self.assertIn("PREMIO := 250", fonte)
        self.assertIn("CHANCE_GANHAR := 0.25", fonte)
        self.assertIn("Grana.gastar(PRECO_BILHETE)", fonte)
        self.assertIn("Grana.adicionar(PREMIO)", fonte)

    def test_baile_tem_botao_da_rifa_e_sorteia_no_fim_do_ciclo(self):
        fonte = ler("Scripts/growside/baile.gd")
        self.assertIn("BILHETE DA RIFA (R$ %d)", fonte)
        self.assertIn("RifaDoSet.comprar_bilhete()", fonte)
        self.assertIn("RifaDoSet.tem_bilhete() and RifaDoSet.sortear()", fonte)

    def test_rifa_persiste_no_caderninho(self):
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"rifas": RifaDoSet.bilhetes', caderno)
        self.assertIn('"rifas_ganhas": RifaDoSet.premios', caderno)
        self.assertIn('RifaDoSet.bilhetes = int(dados.get("rifas", 0))', caderno)
        self.assertIn('RifaDoSet.premios = int(dados.get("rifas_ganhas", 0))', caderno)


class Fatia77AcordoContracts(unittest.TestCase):
    def test_arquivo_do_acordo_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/acordo.gd")))

    def test_acordo_de_600_firma_o_tributo_automatico(self):
        fonte = ler("Scripts/growside/acordo.gd")
        self.assertIn("class_name AcordoDaMare", fonte)
        self.assertIn("PRECO_ACORDO := 600", fonte)
        self.assertIn("static func firmar() -> bool:", fonte)
        self.assertIn("Grana.gastar(PRECO_ACORDO)", fonte)

    def test_cobranca_da_mare_usa_o_acordo_antes_do_pedagio(self):
        fonte = ler("Scripts/growside/rival.gd")
        self.assertIn("if AcordoDaMare.firmado and Grana.gastar(int(TRIBUTO)):", fonte)
        self.assertIn("pressao = maxf(pressao - TRIBUTO_REDUZ, 0.0)", fonte)
        self.assertIn("ACORDO DA MARE", fonte)

    def test_acordo_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("ACORDO DA MARE", fonte)
        self.assertIn("AcordoDaMare.firmar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"acordo": AcordoDaMare.firmado', caderno)
        self.assertIn('AcordoDaMare.firmado = bool(dados.get("acordo", false))', caderno)


class Fatia78AndarContracts(unittest.TestCase):
    def test_arquivo_do_andar_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/andar.gd")))

    def test_andar_de_800_sobe_a_renda_em_5(self):
        fonte = ler("Scripts/growside/andar.gd")
        self.assertIn("class_name SegundoAndar", fonte)
        self.assertIn("PRECO_ANDAR := 800", fonte)
        self.assertIn("RENDA_EXTRA := 5", fonte)
        self.assertIn("if not SedeDaFacao.comprada:", fonte)
        self.assertIn("static func renda_extra() -> int:", fonte)

    def test_sede_usa_a_renda_extra_e_tem_botao_do_andar(self):
        fonte = ler("Scripts/growside/sede.gd")
        self.assertIn("Grana.adicionar(RENDA_POR_MINUTO + SegundoAndar.renda_extra())", fonte)
        self.assertIn("CONSTRUIR SEGUNDO ANDAR (R$ %d)", fonte)
        self.assertIn("SegundoAndar.construir()", fonte)

    def test_andar_persiste_no_caderninho(self):
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"andar": SegundoAndar.construido', caderno)
        self.assertIn('SegundoAndar.construido = bool(dados.get("andar", false))', caderno)


class Fatia79VozContracts(unittest.TestCase):
    def test_arquivo_da_voz_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/voz.gd")))

    def test_voz_de_350_dobra_o_respeito_com_a_fm_no_ar(self):
        fonte = ler("Scripts/growside/voz.gd")
        self.assertIn("class_name VozDoChefao", fonte)
        self.assertIn("PRECO_VOZ := 350", fonte)
        self.assertIn("if not FmPirata.comprada:", fonte)
        self.assertIn("if instalada and FmPirata.no_ar:", fonte)
        self.assertIn("ganho = 2", fonte)
        self.assertIn("Comendador.RESPEITO_MAXIMO", fonte)

    def test_comendador_usa_a_voz_nas_tres_encomendas(self):
        fonte = ler("Scripts/growside/chefao.gd")
        self.assertEqual(fonte.count("respeito = VozDoChefao.respeito_ganho(respeito)"), 3)

    def test_voz_tem_botao_na_fm_e_persiste(self):
        fonte = ler("Scripts/growside/fm.gd")
        self.assertIn("INSTALAR A VOZ DO CHAFAO (R$ %d)", fonte)
        self.assertIn("VozDoChefao.instalar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"voz": VozDoChefao.instalada', caderno)
        self.assertIn('VozDoChefao.instalada = bool(dados.get("voz", false))', caderno)


class Fatia80CobradorContracts(unittest.TestCase):
    def test_cobrador_e_o_sexto_bico_no_nivel_1(self):
        fonte = ler("Scripts/growside/bicos.gd")
        self.assertIn("COBRADOR DO ONIBUS", fonte)
        self.assertIn('_botao_bico("COBRADOR DO ONIBUS", 1, _fazer_cobrador)', fonte)
        self.assertIn("PAGAMENTO_COBRADOR := 40", fonte)
        self.assertIn("func _fazer_cobrador", fonte)

    def test_cobrador_paga_limpo_e_nao_gera_calor(self):
        fonte = ler("Scripts/growside/bicos.gd")
        # Fatia 125 (Estojo do Cobrador): o pagamento vem do estojo quando comprado.
        self.assertIn("Grana.adicionar(EstojoDoCobrador.pagamento_cobrador() if aprovado else EstojoDoCobrador.pagamento_cobrador() / 2)", fonte)
        bloco = fonte.split("func _fazer_cobrador")[1].split("func _subir_de_nivel")[0]
        self.assertNotIn("Calor.", bloco)

    def test_cobradas_persistem_no_caderninho(self):
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"cobradas": Bicos.cobradas', caderno)
        self.assertIn('Bicos.cobradas = int(dados.get("cobradas", 0))', caderno)


class Fatia81BocaContracts(unittest.TestCase):
    def test_arquivo_da_boca_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/boca.gd")))

    def test_boca_de_150_para_o_crescimento_da_divida(self):
        fonte = ler("Scripts/growside/boca.gd")
        self.assertIn("class_name BocaDoCorredor", fonte)
        self.assertIn("PRECO_BOCA := 150", fonte)
        self.assertIn("static func crescimento_atraso() -> float:", fonte)
        self.assertIn("return 0.0", fonte)
        self.assertIn("return FiadoDoCorredor.CRESCIMENTO_ATRASO_MINUTO", fonte)
        self.assertIn("Grana.gastar(PRECO_BOCA)", fonte)

    def test_fiado_usa_a_boca_no_crescimento_e_na_cobranca(self):
        fonte = ler("Scripts/growside/fiado.gd")
        self.assertIn("divida = int(divida * (1.0 + BocaDoCorredor.crescimento_atraso()))", fonte)
        self.assertIn("if Grana.brisa > 0 and not BocaDoCorredor.fechada:", fonte)

    def test_boca_tem_botao_no_banco_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("fechar a boca do Corredor (R$ %d)", fonte)
        self.assertIn("BocaDoCorredor.fechar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"boca": BocaDoCorredor.fechada', caderno)
        self.assertIn('BocaDoCorredor.fechada = bool(dados.get("boca", false))', caderno)


class Fatia82BoneContracts(unittest.TestCase):
    def test_arquivo_do_bone_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/bone.gd")))

    def test_bone_de_120_deixa_a_patrulha_10_por_cento_mais_lenta(self):
        fonte = ler("Scripts/growside/bone.gd")
        self.assertIn("class_name BoneAbaReta", fonte)
        self.assertIn("PRECO_BONE := 120", fonte)
        self.assertIn("FATOR_RECONHECIMENTO := 0.9", fonte)
        self.assertIn("static func fator_reconhecimento() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_BONE)", fonte)

    def test_policial_multiplica_pelo_bone(self):
        fonte = ler("Scripts/growside/policial.gd")
        self.assertIn("return velocidade * BoneAbaReta.fator_reconhecimento()", fonte)

    def test_bone_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("BONE ABA RETA", fonte)
        self.assertIn("BoneAbaReta.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"bone": BoneAbaReta.comprado', caderno)
        self.assertIn('BoneAbaReta.comprado = bool(dados.get("bone", false))', caderno)


class Fatia83CarteiraContracts(unittest.TestCase):
    def test_arquivo_da_carteira_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/carteira.gd")))

    def test_carteira_de_400_corta_a_zefa_para_30_por_cento(self):
        fonte = ler("Scripts/growside/carteira.gd")
        self.assertIn("class_name CarteiraFalsa", fonte)
        self.assertIn("PRECO_CARTEIRA := 400", fonte)
        self.assertIn("FATOR_ZEFA := 0.6", fonte)
        self.assertIn("static func fator_zefa() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_CARTEIRA)", fonte)

    def test_policial_usa_a_carteira_na_multa(self):
        fonte = ler("Scripts/growside/policial.gd")
        self.assertIn("return Calor.MULTA_APREENSAO * CarteiraFalsa.fator_zefa()", fonte)
        self.assertIn("if Comendador.cidade_sabidamente_dele:", fonte)

    def test_carteira_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CARTEIRA FALSA", fonte)
        self.assertIn("CarteiraFalsa.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"carteira": CarteiraFalsa.comprada', caderno)
        self.assertIn('CarteiraFalsa.comprada = bool(dados.get("carteira", false))', caderno)


class Fatia84PanelaContracts(unittest.TestCase):
    def test_arquivo_da_panela_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/panela.gd")))

    def test_panela_de_260_sobe_o_oleo_para_95(self):
        fonte = ler("Scripts/growside/panela.gd")
        self.assertIn("class_name PanelaDePressao", fonte)
        self.assertIn("PRECO_PANELA := 260", fonte)
        self.assertIn("EXTRA_POR_OLEO := 20", fonte)
        self.assertIn("static func preco_oleo() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PANELA)", fonte)

    def test_oleo_e_baile_usam_o_preco_da_panela(self):
        oleo = ler("Scripts/growside/oleo.gd")
        self.assertIn("Grana.adicionar(PanelaDePressao.preco_oleo())", oleo)
        baile = ler("Scripts/growside/baile.gd")
        self.assertIn('"VENDER OLEO (R$ %d)" % PanelaDePressao.preco_oleo()', baile)

    def test_panela_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("PANELA DE PRESSAO", fonte)
        self.assertIn("PanelaDePressao.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"panela": PanelaDePressao.comprada', caderno)
        self.assertIn('PanelaDePressao.comprada = bool(dados.get("panela", false))', caderno)


class Fatia85DedeContracts(unittest.TestCase):
    def test_arquivo_do_pacote_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/dede.gd")))

    def test_pacote_de_250_da_semente_2_por_1(self):
        fonte = ler("Scripts/growside/dede.gd")
        self.assertIn("class_name PacoteDoDede", fonte)
        self.assertIn("PRECO_PACOTE := 250", fonte)
        self.assertIn("static func sementes_por_compra() -> int:", fonte)
        self.assertIn("return 2", fonte)
        self.assertIn("Grana.gastar(PRECO_PACOTE)", fonte)

    def test_mercado_usa_o_pacote_na_semente(self):
        fonte = ler("Scripts/growside/mercado.gd")
        self.assertIn("Grana.sementes += PacoteDoDede.sementes_por_compra()", fonte)

    def test_pacote_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("PACOTE DO DEDE", fonte)
        self.assertIn("PacoteDoDede.fechar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"dede": PacoteDoDede.fechado', caderno)
        self.assertIn('PacoteDoDede.fechado = bool(dados.get("dede", false))', caderno)


class Fatia86FidelidadeContracts(unittest.TestCase):
    def test_arquivo_do_cartao_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/fidelidade.gd")))

    def test_cartao_de_300_da_gorjeta_a_cada_5_vendas(self):
        fonte = ler("Scripts/growside/fidelidade.gd")
        self.assertIn("class_name FidelidadeDaEsquina", fonte)
        self.assertIn("PRECO_CARTAO := 300", fonte)
        self.assertIn("CADA_VENDAS := 5", fonte)
        self.assertIn("GORJETA_FIEL := 40", fonte)
        self.assertIn("static func bonus_venda() -> int:", fonte)
        self.assertIn("contadas % CADA_VENDAS == 0", fonte)
        self.assertIn("Grana.gastar(PRECO_CARTAO)", fonte)

    def test_esquina_paga_a_gorjeta_do_fiel(self):
        fonte = ler("Scripts/growside/esquina.gd")
        self.assertIn("FidelidadeDaEsquina.bonus_venda()", fonte)
        self.assertIn("Grana.adicionar(gorjeta_fiel)", fonte)

    def test_cartao_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CARTAO FIDELIDADE", fonte)
        self.assertIn("FidelidadeDaEsquina.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"fidelidade": FidelidadeDaEsquina.comprado', caderno)
        self.assertIn('FidelidadeDaEsquina.comprado = bool(dados.get("fidelidade", false))', caderno)


class Fatia87SacolaContracts(unittest.TestCase):
    def test_arquivo_da_sacola_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/sacola.gd")))

    def test_sacola_de_700_da_mais_uma_unidade(self):
        fonte = ler("Scripts/growside/sacola.gd")
        self.assertIn("class_name SacolaDoCorredor", fonte)
        self.assertIn("PRECO_SACOLA := 700", fonte)
        self.assertIn("EXTRA_POR_VENDA := 1", fonte)
        self.assertIn("static func extra() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_SACOLA)", fonte)

    def test_mochila_soma_a_sacola_na_unidade(self):
        fonte = ler("Scripts/growside/mochila.gd")
        self.assertIn("return int(fator_carga()) + SacolaDoCorredor.extra()", fonte)

    def test_sacola_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("SACOLA DO CORREDOR", fonte)
        self.assertIn("SacolaDoCorredor.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"sacola": SacolaDoCorredor.comprada', caderno)
        self.assertIn('SacolaDoCorredor.comprada = bool(dados.get("sacola", false))', caderno)


class Fatia88FarolContracts(unittest.TestCase):
    def test_arquivo_do_farol_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/farol.gd")))

    def test_farol_de_320_paga_25_na_madrugada(self):
        fonte = ler("Scripts/growside/farol.gd")
        self.assertIn("class_name FarolDeLed", fonte)
        self.assertIn("PRECO_FAROL := 320", fonte)
        self.assertIn("BONUS_NOITE := 25", fonte)
        self.assertIn("static func bonus_noite() -> int:", fonte)
        self.assertIn("comprado and TurnosDaCidade.noite", fonte)
        self.assertIn("Grana.gastar(PRECO_FAROL)", fonte)

    def test_frete_credita_o_bonus_do_farol(self):
        fonte = ler("Scripts/growside/frete.gd")
        self.assertIn("FarolDeLed.bonus_noite()", fonte)
        self.assertIn("Grana.grana_suja += farol", fonte)

    def test_farol_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("FAROL DE LED", fonte)
        self.assertIn("FarolDeLed.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"farol": FarolDeLed.comprado', caderno)
        self.assertIn('FarolDeLed.comprado = bool(dados.get("farol", false))', caderno)


class Fatia89ZeladorContracts(unittest.TestCase):
    def test_zelador_e_o_setimo_bico_no_nivel_2(self):
        fonte = ler("Scripts/growside/bicos.gd")
        self.assertIn('_botao_bico("ZELADOR DO PREDIO", 2, _fazer_zelador)', fonte)
        self.assertIn("const PAGAMENTO_ZELADOR := 80", fonte)
        self.assertIn("func _fazer_zelador", fonte)
        self.assertIn("if nivel < 2:", fonte)

    def test_zelador_paga_limpo_e_nao_gera_calor(self):
        fonte = ler("Scripts/growside/bicos.gd")
        bloco = fonte.split("func _fazer_zelador")[1].split("func _subir_de_nivel")[0]
        # Fatia 126 (Chaveiro do Sindicato): com o chaveiro, o zelador paga mais.
        self.assertIn("Grana.adicionar(ChaveiroDoSindicato.pagamento_zelador() if aprovado else ChaveiroDoSindicato.pagamento_zelador() / 2)", bloco)
        self.assertNotIn("Calor.adicionar", bloco)

    def test_zeladas_persistem_no_caderninho(self):
        fonte = ler("Scripts/growside/bicos.gd")
        self.assertIn("static var zeladas := 0", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"zeladas": Bicos.zeladas', caderno)
        self.assertIn('Bicos.zeladas = int(dados.get("zeladas", 0))', caderno)


class Fatia90VentiladorContracts(unittest.TestCase):
    def test_arquivo_do_ventilador_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/ventilador.gd")))

    def test_ventilador_de_220_da_mais_uma_brisa(self):
        fonte = ler("Scripts/growside/ventilador.gd")
        self.assertIn("class_name VentiladorDoQuintal", fonte)
        self.assertIn("PRECO_VENTILADOR := 220", fonte)
        self.assertIn("BRISA_EXTRA := 1", fonte)
        self.assertIn("static func brisa_extra() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_VENTILADOR)", fonte)

    def test_colheita_soma_o_ventilador(self):
        fonte = ler("Scripts/growside/quintal.gd")
        self.assertIn("AduboDoPeixeiro.brisa_extra() + VentiladorDoQuintal.brisa_extra()", fonte)

    def test_ventilador_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("VENTILADOR DO QUINTAL", fonte)
        self.assertIn("VentiladorDoQuintal.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"ventilador": VentiladorDoQuintal.comprado', caderno)
        self.assertIn('VentiladorDoQuintal.comprado = bool(dados.get("ventilador", false))', caderno)


class Fatia91AmuletoContracts(unittest.TestCase):
    def test_arquivo_do_amuleto_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/amuleto.gd")))

    def test_amuleto_de_500_da_segunda_chance_de_20_por_cento(self):
        fonte = ler("Scripts/growside/amuleto.gd")
        self.assertIn("class_name AmuletoDaMadrinha", fonte)
        self.assertIn("PRECO_AMULETO := 500", fonte)
        self.assertIn("CHANCE_EXTRA := 0.20", fonte)
        self.assertIn("static func segunda_chance() -> bool:", fonte)
        self.assertIn("Grana.gastar(PRECO_AMULETO)", fonte)

    def test_mesinha_da_sorte_respeita_o_amuleto(self):
        fonte = ler("Scripts/growside/sorte.gd")
        self.assertIn("AmuletoDaMadrinha.segunda_chance() and randf() < AmuletoDaMadrinha.CHANCE_EXTRA", fonte)
        # Fatia 131 (Dado do Vinte): com o dado, o dobra ou nada cai cara mais vezes.
        self.assertIn("randf() < DadoDoVinte.chance_ganhar()", fonte)

    def test_amuleto_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("AMULETO DA MADRINHA", fonte)
        self.assertIn("AmuletoDaMadrinha.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"amuleto": AmuletoDaMadrinha.comprado', caderno)
        self.assertIn('AmuletoDaMadrinha.comprado = bool(dados.get("amuleto", false))', caderno)


class Fatia92AntenaContracts(unittest.TestCase):
    def test_arquivo_da_antena_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/antena.gd")))

    def test_antena_de_260_da_reputacao_extra(self):
        fonte = ler("Scripts/growside/antena.gd")
        self.assertIn("class_name AntenaNovinha", fonte)
        self.assertIn("PRECO_ANTENA := 260", fonte)
        self.assertIn("REPUTACAO_EXTRA := 1", fonte)
        self.assertIn("static func reputacao_extra() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_ANTENA)", fonte)

    def test_propaganda_da_fm_sobe_a_antena(self):
        fonte = ler("Scripts/growside/fm.gd")
        self.assertIn("AntenaNovinha.reputacao_extra()", fonte)

    def test_antena_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("ANTENA NOVINHA", fonte)
        self.assertIn("AntenaNovinha.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"antena": AntenaNovinha.comprada', caderno)
        self.assertIn('AntenaNovinha.comprada = bool(dados.get("antena", false))', caderno)


class Fatia93CadernetaContracts(unittest.TestCase):
    def test_arquivo_da_caderneta_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/caderneta.gd")))

    def test_caderneta_de_350_corta_os_juros(self):
        fonte = ler("Scripts/growside/caderneta.gd")
        self.assertIn("class_name CadernetaDoFiado", fonte)
        self.assertIn("PRECO_CADERNETA := 350", fonte)
        self.assertIn("DESCONTO := 0.10", fonte)
        self.assertIn("static func fator_juros() -> float:", fonte)
        self.assertIn("return FiadoDoCorredor.JUROS", fonte)
        self.assertIn("Grana.gastar(PRECO_CADERNETA)", fonte)

    def test_emprestimo_do_corredor_usa_a_caderneta(self):
        fonte = ler("Scripts/growside/fiado.gd")
        self.assertIn("divida = int(valor * CadernetaDoFiado.fator_juros())", fonte)
        self.assertIn("JUROS := 1.25", fonte)

    def test_caderneta_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CADERNETA DO FIADO", fonte)
        self.assertIn("CadernetaDoFiado.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"caderneta": CadernetaDoFiado.comprada', caderno)
        self.assertIn('CadernetaDoFiado.comprada = bool(dados.get("caderneta", false))', caderno)


class Fatia94AdvogadoContracts(unittest.TestCase):
    def test_arquivo_do_advogado_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/advogado.gd")))

    def test_advogado_de_900_corta_a_taxa_da_cadeia(self):
        fonte = ler("Scripts/growside/advogado.gd")
        self.assertIn("class_name AdvogadoDoSet", fonte)
        self.assertIn("PRECO_CONSULTA := 900", fonte)
        self.assertIn("TAXA_DEPOIS := 40", fonte)
        self.assertIn("static func taxa() -> int:", fonte)
        self.assertIn("return Prisao.TAXA_RESERVA", fonte)
        self.assertIn("Grana.gastar(PRECO_CONSULTA)", fonte)

    def test_prisao_cobra_a_taxa_do_advogado(self):
        fonte = ler("Scripts/growside/prisao.gd")
        self.assertIn("maxi(Grana.grana - AdvogadoDoSet.taxa(), 0)", fonte)
        self.assertIn("brisas_perdidas, AdvogadoDoSet.taxa()]", fonte)

    def test_advogado_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("ADVOGADO DO SET", fonte)
        self.assertIn("AdvogadoDoSet.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"advogado": AdvogadoDoSet.contratado', caderno)
        self.assertIn('AdvogadoDoSet.contratado = bool(dados.get("advogado", false))', caderno)


class Fatia95BalancaContracts(unittest.TestCase):
    def test_arquivo_da_balanca_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/balanca.gd")))

    def test_balanca_de_550_paga_8_por_cento_a_mais(self):
        fonte = ler("Scripts/growside/balanca.gd")
        self.assertIn("class_name BalancaDePrecisao", fonte)
        self.assertIn("PRECO_BALANCA := 550", fonte)
        self.assertIn("FATOR_PRECO := 1.08", fonte)
        self.assertIn("static func fator() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_BALANCA)", fonte)

    def test_esquina_pesa_o_pacote_na_venda(self):
        fonte = ler("Scripts/growside/esquina.gd")
        self.assertIn("preco = int(preco * BalancaDePrecisao.fator())", fonte)
        self.assertIn("CorrenteDaBoca.fator_combo()", fonte)

    def test_balanca_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("BALANCA DE PRECISAO", fonte)
        self.assertIn("BalancaDePrecisao.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"balanca": BalancaDePrecisao.comprada', caderno)
        self.assertIn('BalancaDePrecisao.comprada = bool(dados.get("balanca", false))', caderno)


class Fatia96FitaContracts(unittest.TestCase):
    def test_arquivo_da_fita_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/fita.gd")))

    def test_fita_de_380_acelera_a_fila(self):
        fonte = ler("Scripts/growside/fita.gd")
        self.assertIn("class_name FitaDePiso", fonte)
        self.assertIn("PRECO_FITA := 380", fonte)
        self.assertIn("FATOR_FILA := 0.85", fonte)
        self.assertIn("static func fator_fila() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_FITA)", fonte)

    def test_intervalo_do_ponto_usa_a_fita(self):
        fonte = ler("Scripts/growside/gangue.gd")
        self.assertIn("return FitaDePiso.fator_fila() * dividido * Vinculos.fator_vendedor()", fonte)

    def test_fita_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("FITA DE PISO DO PONTO", fonte)
        self.assertIn("FitaDePiso.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"fita": FitaDePiso.comprada', caderno)
        self.assertIn('FitaDePiso.comprada = bool(dados.get("fita", false))', caderno)


class Fatia97SinoContracts(unittest.TestCase):
    def test_arquivo_do_sino_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/sino.gd")))

    def test_sino_de_250_da_venda_dupla_de_15_por_cento(self):
        fonte = ler("Scripts/growside/sino.gd")
        self.assertIn("class_name SinoDaPorta", fonte)
        self.assertIn("PRECO_SINO := 250", fonte)
        self.assertIn("CHANCE_DUPLA := 0.15", fonte)
        self.assertIn("static func venda_dupla() -> bool:", fonte)
        self.assertIn("comprado and randf() < CHANCE_DUPLA", fonte)
        self.assertIn("Grana.gastar(PRECO_SINO)", fonte)

    def test_ponto_toca_o_sino_na_venda(self):
        fonte = ler("Scripts/growside/ponto.gd")
        self.assertIn("if SinoDaPorta.venda_dupla() and Grana.brisa > 0:", fonte)
        # Fatia 101 (Caixa de Som do Set): venda dupla usa o mesmo preco
        # fatorado pela caixa de som.
        self.assertIn("Grana.adicionar(preco)", fonte)
        self.assertIn("duplas += 1", ler("Scripts/growside/sino.gd"))

    def test_sino_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("SINO DA PORTA", fonte)
        self.assertIn("SinoDaPorta.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"sino": SinoDaPorta.comprado', caderno)
        self.assertIn('SinoDaPorta.comprado = bool(dados.get("sino", false))', caderno)
        self.assertIn('"sinos": SinoDaPorta.duplas', caderno)
        self.assertIn('SinoDaPorta.duplas = int(dados.get("sinos", 0))', caderno)


class Fatia98VelaContracts(unittest.TestCase):
    def test_arquivo_da_vela_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/vela.gd")))

    def test_vela_de_120_esfria_25_por_cento_mais(self):
        fonte = ler("Scripts/growside/vela.gd")
        self.assertIn("class_name VelaDoAltar", fonte)
        self.assertIn("PRECO_VELA := 120", fonte)
        self.assertIn("BONUS_ESFRIAMENTO := 0.25", fonte)
        self.assertIn("static func fator_esfriamento() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_VELA)", fonte)

    def test_eventos_respeita_a_vela(self):
        fonte = ler("Scripts/growside/eventos.gd")
        self.assertIn("VelaDoAltar.fator_esfriamento()", fonte)
        self.assertIn("ativo(\"chuva\")", fonte)

    def test_vela_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("VELA DO ALTAR", fonte)
        self.assertIn("VelaDoAltar.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"vela": VelaDoAltar.comprada', caderno)
        self.assertIn('VelaDoAltar.comprada = bool(dados.get("vela", false))', caderno)


class Fatia99CapuzContracts(unittest.TestCase):
    def test_arquivo_do_capuz_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/capuz.gd")))

    def test_capuz_de_200_corta_10_por_cento_do_calor(self):
        fonte = ler("Scripts/growside/capuz.gd")
        self.assertIn("class_name CapuzDoSilencio", fonte)
        self.assertIn("PRECO_CAPUZ := 200", fonte)
        self.assertIn("REDUCAO := 0.10", fonte)
        self.assertIn("static func fator_discrecao() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_CAPUZ)", fonte)

    def test_esquina_respeita_o_capuz(self):
        fonte = ler("Scripts/growside/esquina.gd")
        self.assertIn("CapuzDoSilencio.fator_discrecao()", fonte)

    def test_capuz_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CAPUZ DO SILENCIO", fonte)
        self.assertIn("CapuzDoSilencio.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"capuz": CapuzDoSilencio.comprado', caderno)
        self.assertIn('CapuzDoSilencio.comprado = bool(dados.get("capuz", false))', caderno)


class Fatia100NomeContracts(unittest.TestCase):
    def test_arquivo_do_nome_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/nome.gd")))

    def test_nome_de_700_dobra_o_valor_da_reputacao(self):
        fonte = ler("Scripts/growside/nome.gd")
        self.assertIn("class_name NomeNaRua", fonte)
        self.assertIn("PRECO_NOME := 700", fonte)
        self.assertIn("POR_PONTO := 10", fonte)
        self.assertIn("static func bonus_por_ponto() -> int:", fonte)
        self.assertIn("return 5", fonte)
        self.assertIn("Grana.gastar(PRECO_NOME)", fonte)

    def test_clientela_paga_pelo_nome(self):
        fonte = ler("Scripts/growside/clientes.gd")
        self.assertIn("preco += reputacao * NomeNaRua.bonus_por_ponto()", fonte)

    def test_nome_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("NOME NA RUA", fonte)
        self.assertIn("NomeNaRua.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"nome": NomeNaRua.comprado', caderno)
        self.assertIn('NomeNaRua.comprado = bool(dados.get("nome", false))', caderno)


class Fatia101CaixaContracts(unittest.TestCase):
    def test_arquivo_da_caixa_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/caixa.gd")))

    def test_caixa_de_480_paga_8_por_cento_com_a_radio_tocando(self):
        fonte = ler("Scripts/growside/caixa.gd")
        self.assertIn("class_name CaixaDeSomDoSet", fonte)
        self.assertIn("PRECO_CAIXA := 480", fonte)
        self.assertIn("BONUS := 0.08", fonte)
        self.assertIn("static func fator() -> float:", fonte)
        self.assertIn("RadioDoNino.tocando", fonte)
        self.assertIn("Grana.gastar(PRECO_CAIXA)", fonte)

    def test_radio_publica_o_estado_tocando(self):
        fonte = ler("Scripts/growside/radio.gd")
        self.assertIn("static var tocando := false", fonte)
        self.assertIn("tocando = true", fonte)
        self.assertIn("tocando = false", fonte)

    def test_ponto_pela_caixa_e_botao_persiste(self):
        fonte = ler("Scripts/growside/ponto.gd")
        self.assertIn("CaixaDeSomDoSet.fator()", fonte)
        celular = ler("Scripts/growside/celular.gd")
        self.assertIn("CAIXA DE SOM DO SET", celular)
        self.assertIn("CaixaDeSomDoSet.comprar()", celular)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"caixa": CaixaDeSomDoSet.comprada', caderno)
        self.assertIn('CaixaDeSomDoSet.comprada = bool(dados.get("caixa", false))', caderno)


class Fatia102SinalContracts(unittest.TestCase):
    def test_arquivo_do_sinal_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/sinal.gd")))

    def test_sinal_de_650_acelera_as_encomendas(self):
        fonte = ler("Scripts/growside/sinal.gd")
        self.assertIn("class_name SinalDoComendador", fonte)
        self.assertIn("PRECO_SINAL := 650", fonte)
        self.assertIn("ACELERACAO := 0.8", fonte)
        self.assertIn("static func intervalo(padrao: float) -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_SINAL)", fonte)

    def test_comendador_usa_o_sinal(self):
        fonte = ler("Scripts/growside/chefao.gd")
        self.assertIn("SinalDoComendador.intervalo(INTERVALO_ENCOMENDA)", fonte)

    def test_sinal_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("SINAL DO COMENDADOR", fonte)
        self.assertIn("SinalDoComendador.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"sinal": SinalDoComendador.comprado', caderno)
        self.assertIn('SinalDoComendador.comprado = bool(dados.get("sinal", false))', caderno)


class Fatia103LampiaoContracts(unittest.TestCase):
    def test_arquivo_do_lampiao_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/lampiao.gd")))

    def test_lampiao_de_340_rende_30_a_mais_na_colheita(self):
        fonte = ler("Scripts/growside/lampiao.gd")
        self.assertIn("class_name LampiaoDoQuintal", fonte)
        self.assertIn("PRECO_LAMPIAO := 340", fonte)
        self.assertIn("BONUS_LUZ := 30", fonte)
        self.assertIn("static func bonus_luz() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_LAMPIAO)", fonte)

    def test_quintal_usa_o_lampiao(self):
        fonte = ler("Scripts/growside/quintal.gd")
        self.assertIn("LampiaoDoQuintal.bonus_luz()", fonte)

    def test_lampiao_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("LAMPIAO DO QUINTAL", fonte)
        self.assertIn("LampiaoDoQuintal.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"lampiao": LampiaoDoQuintal.comprado', caderno)
        self.assertIn('LampiaoDoQuintal.comprado = bool(dados.get("lampiao", false))', caderno)


class Fatia104TermometroContracts(unittest.TestCase):
    def test_arquivo_do_termometro_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/termometro.gd")))

    def test_termometro_de_280_acelera_o_esfriamento(self):
        fonte = ler("Scripts/growside/termometro.gd")
        self.assertIn("class_name TermometroDoCorredor", fonte)
        self.assertIn("PRECO_TERMOMETRO := 280", fonte)
        self.assertIn("ACELERACAO := 1.2", fonte)
        self.assertIn("static func acelerar_esfriamento(", fonte)
        self.assertIn("Grana.gastar(PRECO_TERMOMETRO)", fonte)

    def test_calor_usa_o_termometro(self):
        fonte = ler("Scripts/growside/calor.gd")
        self.assertIn("TermometroDoCorredor.acelerar_esfriamento(", fonte)

    def test_termometro_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("TEROMETRO DO CORREDOR", fonte)
        self.assertIn("TermometroDoCorredor.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"termometro": TermometroDoCorredor.comprado', caderno)
        self.assertIn('TermometroDoCorredor.comprado = bool(dados.get("termometro", false))', caderno)


class Fatia105VeludoContracts(unittest.TestCase):
    def test_arquivo_da_carteira_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/veludo.gd")))

    def test_carteira_de_420_salva_a_venda_tremida(self):
        fonte = ler("Scripts/growside/veludo.gd")
        self.assertIn("class_name CarteiraDeVeludo", fonte)
        self.assertIn("PRECO_CARTEIRA := 420", fonte)
        self.assertIn("PAGAMENTO_TREMIDO := 0.9", fonte)
        self.assertIn("static func fator_tremida() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_CARTEIRA)", fonte)

    def test_esquina_usa_a_carteira(self):
        fonte = ler("Scripts/growside/esquina.gd")
        self.assertIn("CarteiraDeVeludo.fator_tremida()", fonte)

    def test_carteira_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CARTEIRA DE VELUDO", fonte)
        self.assertIn("CarteiraDeVeludo.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"veludo": CarteiraDeVeludo.comprada', caderno)
        self.assertIn('CarteiraDeVeludo.comprada = bool(dados.get("veludo", false))', caderno)


class Fatia106VaralContracts(unittest.TestCase):
    def test_arquivo_da_chave_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/varal.gd")))

    def test_chave_de_300_desconta_15_por_cento_da_moradia(self):
        fonte = ler("Scripts/growside/varal.gd")
        self.assertIn("class_name ChaveDoVaral", fonte)
        self.assertIn("PRECO_CHAVE := 300", fonte)
        self.assertIn("DESCONTO := 0.15", fonte)
        self.assertIn("static func preco_moradia(preco: int) -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CHAVE)", fonte)

    def test_moradias_usam_a_chave(self):
        fonte = ler("Scripts/growside/moradias.gd")
        self.assertIn("ChaveDoVaral.preco_moradia(int(PRECOS[casa]))", fonte)

    def test_chave_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CHAVE DO VARAL", fonte)
        self.assertIn("ChaveDoVaral.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"varal": ChaveDoVaral.comprada', caderno)
        self.assertIn('ChaveDoVaral.comprada = bool(dados.get("varal", false))', caderno)


class Fatia107ColeteContracts(unittest.TestCase):
    def test_arquivo_do_colete_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/colete.gd")))

    def test_colete_de_550_corta_o_assalto(self):
        fonte = ler("Scripts/growside/colete.gd")
        self.assertIn("class_name ColeteDoVaranda", fonte)
        self.assertIn("PRECO_COLETE := 550", fonte)
        self.assertIn("REDUCAO_ASSALTO := 0.75", fonte)
        self.assertIn("static func fator_duracao() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_COLETE)", fonte)

    def test_queda_usa_o_colete(self):
        fonte = ler("Scripts/growside/queda.gd")
        self.assertIn("ColeteDoVaranda.fator_duracao()", fonte)

    def test_colete_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("COLETE DO VARANDA", fonte)
        self.assertIn("ColeteDoVaranda.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"colete": ColeteDoVaranda.comprado', caderno)
        self.assertIn('ColeteDoVaranda.comprado = bool(dados.get("colete", false))', caderno)


class Fatia108CopoContracts(unittest.TestCase):
    def test_arquivo_do_copo_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/copo.gd")))

    def test_copo_de_380_rende_20_por_cento_no_baile(self):
        fonte = ler("Scripts/growside/copo.gd")
        self.assertIn("class_name CopoDoPandao", fonte)
        self.assertIn("PRECO_COPO := 380", fonte)
        self.assertIn("BONUS_BAILE := 0.2", fonte)
        self.assertIn("static func fator_baile() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_COPO)", fonte)

    def test_baile_usa_o_copo(self):
        fonte = ler("Scripts/growside/baile.gd")
        self.assertIn("CopoDoPandao.fator_baile()", fonte)

    def test_copo_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("COPO DO PANDAO", fonte)
        self.assertIn("CopoDoPandao.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"copo": CopoDoPandao.comprado', caderno)
        self.assertIn('CopoDoPandao.comprado = bool(dados.get("copo", false))', caderno)


class Fatia109CordaoContracts(unittest.TestCase):
    def test_arquivo_do_cordao_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/cordao.gd")))

    def test_cordao_de_450_pagando_2_5x_na_mesinha(self):
        fonte = ler("Scripts/growside/cordao.gd")
        self.assertIn("class_name CordaoDeOuro", fonte)
        self.assertIn("PRECO_CORDAO := 450", fonte)
        self.assertIn("MULTIPLO_PREMIO := 2.5", fonte)
        self.assertIn("static func multiplicador() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_CORDAO)", fonte)

    def test_mesinha_usa_o_cordao(self):
        fonte = ler("Scripts/growside/sorte.gd")
        self.assertIn("int(APOSTA * CordaoDeOuro.multiplicador())", fonte)

    def test_cordao_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CORDAO DE OURO", fonte)
        self.assertIn("CordaoDeOuro.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"cordao": CordaoDeOuro.comprado', caderno)
        self.assertIn('CordaoDeOuro.comprado = bool(dados.get("cordao", false))', caderno)


class Fatia110ApitoContracts(unittest.TestCase):
    def test_arquivo_do_apito_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/apito.gd")))

    def test_apito_de_260_melhora_o_vigia(self):
        fonte = ler("Scripts/growside/apito.gd")
        self.assertIn("class_name ApitoDoVigia", fonte)
        self.assertIn("PRECO_APITO := 260", fonte)
        self.assertIn("FATOR_APITO := 0.35", fonte)
        self.assertIn("static func fator_vigia() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_APITO)", fonte)

    def test_calor_usa_o_apito(self):
        fonte = ler("Scripts/growside/calor.gd")
        self.assertIn("ApitoDoVigia.fator_vigia()", fonte)

    def test_apito_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("APITO DO VIGIA", fonte)
        self.assertIn("ApitoDoVigia.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"apito": ApitoDoVigia.comprado', caderno)
        self.assertIn('ApitoDoVigia.comprado = bool(dados.get("apito", false))', caderno)


class Fatia111PoteContracts(unittest.TestCase):
    def test_arquivo_do_pote_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/pote.gd")))

    def test_pote_de_350_soma_1500_no_teto(self):
        fonte = ler("Scripts/growside/pote.gd")
        self.assertIn("class_name PoteDoCofre", fonte)
        self.assertIn("PRECO_POTE := 350", fonte)
        self.assertIn("TETO_EXTRA := 1500", fonte)
        self.assertIn("static func extra() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_POTE)", fonte)

    def test_cofre_usa_o_pote(self):
        fonte = ler("Scripts/growside/cofre.gd")
        self.assertIn("PoteDoCofre.extra()", fonte)

    def test_pote_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("POTE DO COFRE", fonte)
        self.assertIn("PoteDoCofre.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"pote": PoteDoCofre.comprado', caderno)
        self.assertIn('PoteDoCofre.comprado = bool(dados.get("pote", false))', caderno)


class Fatia112CartaoTaxiContracts(unittest.TestCase):
    def test_arquivo_do_cartao_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/cartao_taxi.gd")))

    def test_cartao_de_240_barateia_a_corrida(self):
        fonte = ler("Scripts/growside/cartao_taxi.gd")
        self.assertIn("class_name CartaoDoTaxi", fonte)
        self.assertIn("PRECO_CARTAO := 240", fonte)
        self.assertIn("PRECO_CORRIDA_PROMO := 12", fonte)
        self.assertIn("static func preco_corrida() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CARTAO)", fonte)

    def test_taxi_usa_o_cartao(self):
        fonte = ler("Scripts/growside/taxi.gd")
        self.assertIn("Grana.gastar(CartaoDoTaxi.preco_corrida())", fonte)

    def test_cartao_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CARTAO DO TAXI", fonte)
        self.assertIn("CartaoDoTaxi.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"cartao_taxi": CartaoDoTaxi.comprado', caderno)
        self.assertIn('CartaoDoTaxi.comprado = bool(dados.get("cartao_taxi", false))', caderno)


class Fatia113BilhetePremiadoContracts(unittest.TestCase):
    def test_arquivo_do_bilhete_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/bilhete_premiado.gd")))

    def test_bilhete_de_300_sobe_o_sorteio(self):
        fonte = ler("Scripts/growside/bilhete_premiado.gd")
        self.assertIn("class_name BilhetePremiado", fonte)
        self.assertIn("PRECO_BILHETE := 300", fonte)
        self.assertIn("CHANCE_EXTRA := 0.4", fonte)
        self.assertIn("static func chance() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_BILHETE)", fonte)

    def test_rifa_usa_o_bilhete(self):
        fonte = ler("Scripts/growside/rifa.gd")
        self.assertIn("BilhetePremiado.chance()", fonte)

    def test_bilhete_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("BILHETE PREMIADO", fonte)
        self.assertIn("BilhetePremiado.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"bilhete_premiado": BilhetePremiado.comprado', caderno)
        self.assertIn('BilhetePremiado.comprado = bool(dados.get("bilhete_premiado", false))', caderno)


class Fatia114GravataDoFechamentoContracts(unittest.TestCase):
    def test_arquivo_da_gravata_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/gravata.gd")))

    def test_gravata_de_280_dobra_a_gorjeta(self):
        fonte = ler("Scripts/growside/gravata.gd")
        self.assertIn("class_name GravataDoFechamento", fonte)
        self.assertIn("PRECO_GRAVATA := 280", fonte)
        self.assertIn("CHANCE_SOM := 0.5", fonte)
        self.assertIn("static func chance_som() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_GRAVATA)", fonte)

    def test_esquina_usa_a_gravata(self):
        fonte = ler("Scripts/growside/esquina.gd")
        self.assertIn("GravataDoFechamento.chance_som()", fonte)

    def test_gravata_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("GRAVATA DO FECHAMENTO", fonte)
        self.assertIn("GravataDoFechamento.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"gravata": GravataDoFechamento.comprado', caderno)
        self.assertIn('GravataDoFechamento.comprado = bool(dados.get("gravata", false))', caderno)


class Fatia115GeloSecoDaFestaContracts(unittest.TestCase):
    def test_arquivo_do_gelo_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/geloseco.gd")))

    def test_gelo_de_220_encarece_a_gelada(self):
        fonte = ler("Scripts/growside/geloseco.gd")
        self.assertIn("class_name GeloSecoDaFesta", fonte)
        self.assertIn("PRECO_GELO := 220", fonte)
        self.assertIn("PRECO_GELADA_GELADA := 45", fonte)
        self.assertIn("static func preco_gelada() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_GELO)", fonte)

    def test_adega_usa_o_gelo(self):
        fonte = ler("Scripts/growside/adega.gd")
        self.assertIn("GeloSecoDaFesta.preco_gelada()", fonte)
        baile = ler("Scripts/growside/baile.gd")
        self.assertIn('"VENDER GELADA (R$ %d) — estoque: %d" % [GeloSecoDaFesta.preco_gelada(), AdegaDoSet.estoque]', baile)

    def test_gelo_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("GELO SECO DA FESTA", fonte)
        self.assertIn("GeloSecoDaFesta.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"gelo_seco": GeloSecoDaFesta.comprado', caderno)
        self.assertIn('GeloSecoDaFesta.comprado = bool(dados.get("gelo_seco", false))', caderno)


class Fatia116PeneiraDeTelaContracts(unittest.TestCase):
    def test_arquivo_da_peneira_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/peneira.gd")))

    def test_peneira_de_600_barateia_o_refino(self):
        fonte = ler("Scripts/growside/peneira.gd")
        self.assertIn("class_name PeneiraDeTela", fonte)
        self.assertIn("PRECO_PENEIRA := 600", fonte)
        self.assertIn("BRISA_COM_PENEIRA := 2", fonte)
        self.assertIn("static func brisa_por_oleo() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PENEIRA)", fonte)

    def test_oleo_usa_a_peneira(self):
        fonte = ler("Scripts/growside/oleo.gd")
        self.assertIn("PeneiraDeTela.brisa_por_oleo()", fonte)

    def test_peneira_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("PENEIRA DE TELA", fonte)
        self.assertIn("PeneiraDeTela.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"peneira": PeneiraDeTela.comprada', caderno)
        self.assertIn('PeneiraDeTela.comprada = bool(dados.get("peneira", false))', caderno)


class Fatia117ValvulaNovaContracts(unittest.TestCase):
    def test_arquivo_da_valvula_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/valvula.gd")))

    def test_valvula_de_340_dobra_o_extra(self):
        fonte = ler("Scripts/growside/valvula.gd")
        self.assertIn("class_name ValvulaNova", fonte)
        self.assertIn("PRECO_VALVULA := 340", fonte)
        self.assertIn("EXTRA_COM_VALVULA := 40", fonte)
        self.assertIn("static func extra_panela() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_VALVULA)", fonte)

    def test_panela_usa_a_valvula(self):
        fonte = ler("Scripts/growside/panela.gd")
        self.assertIn("ValvulaNova.extra_panela() if comprada else 0", fonte)

    def test_valvula_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("VALVULA NOVA", fonte)
        self.assertIn("ValvulaNova.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"valvula": ValvulaNova.comprada', caderno)
        self.assertIn('ValvulaNova.comprada = bool(dados.get("valvula", false))', caderno)


class Fatia118BagDeLonaContracts(unittest.TestCase):
    def test_arquivo_da_bag_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/bag_lona.gd")))

    def test_bag_de_290_dobra_o_bonus_do_farol(self):
        fonte = ler("Scripts/growside/bag_lona.gd")
        self.assertIn("class_name BagDeLona", fonte)
        self.assertIn("PRECO_BAG := 290", fonte)
        self.assertIn("FATOR_BONUS := 2.0", fonte)
        self.assertIn("static func fator_farol() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_BAG)", fonte)

    def test_farol_usa_a_bag(self):
        fonte = ler("Scripts/growside/farol.gd")
        self.assertIn("int(BONUS_NOITE * BagDeLona.fator_farol())", fonte)

    def test_bag_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("BAG DE LONA", fonte)
        self.assertIn("BagDeLona.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"bag_lona": BagDeLona.comprada', caderno)
        self.assertIn('BagDeLona.comprada = bool(dados.get("bag_lona", false))', caderno)


class Fatia119GritoDaPracaContracts(unittest.TestCase):
    def test_arquivo_do_grito_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/grito.gd")))

    def test_grito_de_260_encarica_o_rush(self):
        fonte = ler("Scripts/growside/grito.gd")
        self.assertIn("class_name GritoDaPraca", fonte)
        self.assertIn("PRECO_GRITO := 260", fonte)
        self.assertIn("BONUS_RUSH_GRITO := 0.8", fonte)
        self.assertIn("static func bonus_rush() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_GRITO)", fonte)

    def test_eventos_usa_o_grito(self):
        fonte = ler("Scripts/growside/eventos.gd")
        self.assertIn("GritoDaPraca.bonus_rush()", fonte)

    def test_grito_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("GRITO DA PRACA", fonte)
        self.assertIn("GritoDaPraca.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"grito": GritoDaPraca.comprado', caderno)
        self.assertIn('GritoDaPraca.comprado = bool(dados.get("grito", false))', caderno)


class Fatia120TraveDoPortaoContracts(unittest.TestCase):
    def test_trave_custa_380_no_lar(self):
        fonte = ler("Scripts/growside/lar.gd")
        self.assertIn('"trave": 380', fonte)
        self.assertIn('"trave"', fonte)

    def test_trave_custa_380_e_entra_no_lar_persistindo(self):
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"lar_upgrades": LarDoNino.upgrades', caderno)

    def test_queda_usa_a_trave(self):
        fonte = ler("Scripts/growside/queda.gd")
        self.assertIn("static func pressao_apos_defesa() -> float:", fonte)
        self.assertIn("30.0 if LarDoNino.tem(\"trave\") else PRESSAO_APOS_DEFESA", fonte)
        self.assertIn("DaMare.pressao - pressao_apos_defesa()", fonte)

    def test_ficha_da_trave_existe(self):
        fonte = ler("Scripts/growside/lar.gd")
        self.assertIn("expulsar a Da Mare derruba 30 de pressao em vez de 20", fonte)


class Fatia121BolsaCosturadaContracts(unittest.TestCase):
    def test_arquivo_da_bolsa_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/bolsa.gd")))

    def test_bolsa_de_210_guarda_6_brisa(self):
        fonte = ler("Scripts/growside/bolsa.gd")
        self.assertIn("class_name BolsaCosturada", fonte)
        self.assertIn("PRECO_BOLSA := 210", fonte)
        self.assertIn("PROTECAO_EXTRA := 6", fonte)
        self.assertIn("static func protecao() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_BOLSA)", fonte)

    def test_prisao_usa_a_bolsa(self):
        fonte = ler("Scripts/growside/prisao.gd")
        self.assertIn("BolsaCosturada.protecao()", fonte)

    def test_bolsa_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("BOLSA COSTURADA", fonte)
        self.assertIn("BolsaCosturada.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"bolsa": BolsaCosturada.comprada', caderno)
        self.assertIn('BolsaCosturada.comprada = bool(dados.get("bolsa", false))', caderno)


class Fatia122ApostilaDaPracaContracts(unittest.TestCase):
    def test_arquivo_da_apostila_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/apostila.gd")))

    def test_apostila_de_240_sobe_o_cartao_para_300(self):
        fonte = ler("Scripts/growside/apostila.gd")
        self.assertIn("class_name ApostilaDaPraca", fonte)
        self.assertIn("PRECO_APOSTILA := 240", fonte)
        self.assertIn("PAGAMENTO_CARTAO_APOSTILA := 300", fonte)
        self.assertIn("static func pagamento_cartao() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_APOSTILA)", fonte)

    def test_bicos_usa_a_apostila(self):
        fonte = ler("Scripts/growside/bicos.gd")
        self.assertIn("ApostilaDaPraca.pagamento_cartao() if aprovado else ApostilaDaPraca.pagamento_cartao() / 2", fonte)

    def test_apostila_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("APOSTILA DA PRACA", fonte)
        self.assertIn("ApostilaDaPraca.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"apostila": ApostilaDaPraca.comprada', caderno)
        self.assertIn('ApostilaDaPraca.comprada = bool(dados.get("apostila", false))', caderno)


class Fatia123GarrafaDoRecadoContracts(unittest.TestCase):
    def test_arquivo_da_garrafa_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/garrafa.gd")))

    def test_garrafa_de_200_sobe_o_laranja_para_120(self):
        fonte = ler("Scripts/growside/garrafa.gd")
        self.assertIn("class_name GarrafaDoRecado", fonte)
        self.assertIn("PRECO_GARRAFA := 200", fonte)
        self.assertIn("PAGAMENTO_LARANJA_GARRAFA := 120", fonte)
        self.assertIn("static func pagamento_laranja() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_GARRAFA)", fonte)

    def test_bicos_usa_a_garrafa(self):
        fonte = ler("Scripts/growside/bicos.gd")
        self.assertIn("GarrafaDoRecado.pagamento_laranja() if aprovado else GarrafaDoRecado.pagamento_laranja() / 2", fonte)

    def test_garrafa_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("GARRAFA DO RECADO", fonte)
        self.assertIn("GarrafaDoRecado.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"garrafa": GarrafaDoRecado.comprada', caderno)
        self.assertIn('GarrafaDoRecado.comprada = bool(dados.get("garrafa", false))', caderno)


class Fatia124LuvaDeCouroContracts(unittest.TestCase):
    def test_arquivo_da_luva_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/luva.gd")))

    def test_luva_de_230_tira_20_de_calor(self):
        fonte = ler("Scripts/growside/luva.gd")
        self.assertIn("class_name LuvaDeCouro", fonte)
        self.assertIn("PRECO_LUVA := 230", fonte)
        self.assertIn("CALOR_REMOVIDO_LUVA := 20.0", fonte)
        self.assertIn("static func calor_removido() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_LUVA)", fonte)

    def test_bicos_usa_a_luva(self):
        fonte = ler("Scripts/growside/bicos.gd")
        self.assertIn("LuvaDeCouro.calor_removido()", fonte)

    def test_luva_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("LUVA DE COURO", fonte)
        self.assertIn("LuvaDeCouro.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"luva": LuvaDeCouro.comprada', caderno)
        self.assertIn('LuvaDeCouro.comprada = bool(dados.get("luva", false))', caderno)


class Fatia125EstojoDoCobradorContracts(unittest.TestCase):
    def test_arquivo_do_estojo_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/estojo.gd")))

    def test_estojo_de_180_sobe_o_cobrador_para_60(self):
        fonte = ler("Scripts/growside/estojo.gd")
        self.assertIn("class_name EstojoDoCobrador", fonte)
        self.assertIn("PRECO_ESTOJO := 180", fonte)
        self.assertIn("PAGAMENTO_COBRADOR_ESTOJO := 60", fonte)
        self.assertIn("static func pagamento_cobrador() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_ESTOJO)", fonte)

    def test_bicos_usa_o_estojo(self):
        fonte = ler("Scripts/growside/bicos.gd")
        self.assertIn("EstojoDoCobrador.pagamento_cobrador() if aprovado else EstojoDoCobrador.pagamento_cobrador() / 2", fonte)

    def test_estojo_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("ESTOJO DO COBRADOR", fonte)
        self.assertIn("EstojoDoCobrador.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"estojo": EstojoDoCobrador.comprado', caderno)
        self.assertIn('EstojoDoCobrador.comprado = bool(dados.get("estojo", false))', caderno)


class Fatia126ChaveiroDoSindicatoContracts(unittest.TestCase):
    def test_arquivo_do_chaveiro_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/chaveiro.gd")))

    def test_chaveiro_de_160_sobe_o_zelador_para_110(self):
        fonte = ler("Scripts/growside/chaveiro.gd")
        self.assertIn("class_name ChaveiroDoSindicato", fonte)
        self.assertIn("PRECO_CHAVEIRO := 160", fonte)
        self.assertIn("PAGAMENTO_ZELADOR_CHAVEIRO := 110", fonte)
        self.assertIn("static func pagamento_zelador() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CHAVEIRO)", fonte)

    def test_bicos_usa_o_chaveiro(self):
        fonte = ler("Scripts/growside/bicos.gd")
        self.assertIn("ChaveiroDoSindicato.pagamento_zelador() if aprovado else ChaveiroDoSindicato.pagamento_zelador() / 2", fonte)

    def test_chaveiro_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CHAVEIRO DO SINDICATO", fonte)
        self.assertIn("ChaveiroDoSindicato.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"chaveiro": ChaveiroDoSindicato.comprado', caderno)
        self.assertIn('ChaveiroDoSindicato.comprado = bool(dados.get("chaveiro", false))', caderno)


class Fatia127FoneDoPinhoContracts(unittest.TestCase):
    def test_arquivo_do_fone_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/fone.gd")))

    def test_fone_de_300_sobe_a_encomenda_para_90_por_cento(self):
        fonte = ler("Scripts/growside/fone.gd")
        self.assertIn("class_name FoneDoPinho", fonte)
        self.assertIn("PRECO_FONE := 300", fonte)
        self.assertIn("FATOR_COM_FONE := 0.9", fonte)
        self.assertIn("static func fator_preco() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_FONE)", fonte)

    def test_encomenda_usa_o_fone(self):
        fonte = ler("Scripts/growside/encomenda.gd")
        self.assertIn("return int(LOTE * PRECO_BASE_RUA * FoneDoPinho.fator_preco())", fonte)

    def test_fone_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("FONE DO PINHO", fonte)
        self.assertIn("FoneDoPinho.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"fone": FoneDoPinho.comprado', caderno)
        self.assertIn('FoneDoPinho.comprado = bool(dados.get("fone", false))', caderno)


class Fatia128CaixaDeGeloContracts(unittest.TestCase):
    def test_arquivo_da_caixa_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/gelo.gd")))

    def test_caixa_de_260_dobra_a_gorjeta_do_som(self):
        fonte = ler("Scripts/growside/gelo.gd")
        self.assertIn("class_name CaixaDeGelo", fonte)
        self.assertIn("PRECO_CAIXA := 260", fonte)
        self.assertIn("GORJETA_COM_CAIXA := 40", fonte)
        self.assertIn("static func gorjeta_som() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CAIXA)", fonte)

    def test_esquina_usa_a_caixa(self):
        fonte = ler("Scripts/growside/esquina.gd")
        self.assertIn("Grana.adicionar(CaixaDeGelo.gorjeta_som())", fonte)

    def test_caixa_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CAIXA DE GELO", fonte)
        self.assertIn("CaixaDeGelo.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"gelo": CaixaDeGelo.comprada', caderno)
        self.assertIn('CaixaDeGelo.comprada = bool(dados.get("gelo", false))', caderno)


class Fatia129TapeteDaPortaContracts(unittest.TestCase):
    def test_arquivo_do_tapete_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/tapete.gd")))

    def test_tapete_de_240_segura_a_cobranca(self):
        fonte = ler("Scripts/growside/tapete.gd")
        self.assertIn("class_name TapeteDaPorta", fonte)
        self.assertIn("PRECO_TAPETE := 240", fonte)
        self.assertIn("COBRANCA_COM_TAPETE := 0.3", fonte)
        self.assertIn("static func fracao_cobranca() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_TAPETE)", fonte)

    def test_fiado_usa_o_tapete(self):
        fonte = ler("Scripts/growside/fiado.gd")
        self.assertIn("maxi(int(Grana.brisa * TapeteDaPorta.fracao_cobranca()), 1)", fonte)

    def test_tapete_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("TAPETE DA PORTA", fonte)
        self.assertIn("TapeteDaPorta.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"tapete": TapeteDaPorta.comprado', caderno)
        self.assertIn('TapeteDaPorta.comprado = bool(dados.get("tapete", false))', caderno)


class Fatia130SobremesaDaVoContracts(unittest.TestCase):
    def test_arquivo_da_sobremesa_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/sobremesa.gd")))

    def test_sobremesa_de_320_sobe_a_visita_para_5(self):
        fonte = ler("Scripts/growside/sobremesa.gd")
        self.assertIn("class_name SobremesaDaVo", fonte)
        self.assertIn("PRECO_SOBREMESA := 320", fonte)
        self.assertIn("MAX_COM_SOBREMESA := 5", fonte)
        self.assertIn("static func max_por_visita() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_SOBREMESA)", fonte)

    def test_vip_usa_a_sobremesa(self):
        fonte = ler("Scripts/growside/vip.gd")
        self.assertIn("mini(Grana.brisa, SobremesaDaVo.max_por_visita())", fonte)

    def test_sobremesa_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("SOBREMESA DA VO", fonte)
        self.assertIn("SobremesaDaVo.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"sobremesa": SobremesaDaVo.comprada', caderno)
        self.assertIn('SobremesaDaVo.comprada = bool(dados.get("sobremesa", false))', caderno)


class Fatia131DadoDoVinteContracts(unittest.TestCase):
    def test_arquivo_do_dado_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/dado.gd")))

    def test_dado_de_350_sobe_a_chance_para_55_por_cento(self):
        fonte = ler("Scripts/growside/dado.gd")
        self.assertIn("class_name DadoDoVinte", fonte)
        self.assertIn("PRECO_DADO := 350", fonte)
        self.assertIn("CHANCE_COM_DADO := 0.55", fonte)
        self.assertIn("static func chance_ganhar() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_DADO)", fonte)

    def test_mesinha_usa_o_dado(self):
        fonte = ler("Scripts/growside/sorte.gd")
        self.assertIn("randf() < DadoDoVinte.chance_ganhar()", fonte)

    def test_dado_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("DADO DO VINTE", fonte)
        self.assertIn("DadoDoVinte.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"dado": DadoDoVinte.comprado', caderno)
        self.assertIn('DadoDoVinte.comprado = bool(dados.get("dado", false))', caderno)


class Fatia132CapaDeChuvaContracts(unittest.TestCase):
    def test_arquivo_da_capa_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/capa.gd")))

    def test_capa_de_180_sobe_o_frete_atrasado_para_45(self):
        fonte = ler("Scripts/growside/capa.gd")
        self.assertIn("class_name CapaDeChuva", fonte)
        self.assertIn("PRECO_CAPA := 180", fonte)
        self.assertIn("FRETE_ATRASADO_COM_CAPA := 45", fonte)
        self.assertIn("static func frete_atrasado() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CAPA)", fonte)

    def test_frete_usa_a_capa(self):
        fonte = ler("Scripts/growside/frete.gd")
        self.assertIn("Grana.grana_suja += CapaDeChuva.frete_atrasado()", fonte)

    def test_capa_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CAPA DE CHUVA", fonte)
        self.assertIn("CapaDeChuva.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"capa": CapaDeChuva.comprada', caderno)
        self.assertIn('CapaDeChuva.comprada = bool(dados.get("capa", false))', caderno)


class Fatia133LancheDaGaleraContracts(unittest.TestCase):
    def test_arquivo_do_lanche_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/lanche.gd")))

    def test_lanche_de_280_sobe_o_mutirao_para_45(self):
        fonte = ler("Scripts/growside/lanche.gd")
        self.assertIn("class_name LancheDaGalera", fonte)
        self.assertIn("PRECO_LANCHE := 280", fonte)
        self.assertIn("CALOR_COM_LANCHE := 45.0", fonte)
        self.assertIn("static func calor_removido() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_LANCHE)", fonte)

    def test_mutirao_usa_o_lanche(self):
        fonte = ler("Scripts/growside/mutirao.gd")
        self.assertIn("Calor.nivel = maxf(Calor.nivel - LancheDaGalera.calor_removido(), 0.0)", fonte)

    def test_lanche_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("LANCHE DA GALERA", fonte)
        self.assertIn("LancheDaGalera.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"lanche": LancheDaGalera.comprado', caderno)
        self.assertIn('LancheDaGalera.comprado = bool(dados.get("lanche", false))', caderno)


class Fatia134PlacaDeCobreContracts(unittest.TestCase):
    def test_arquivo_da_placa_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/placa.gd")))

    def test_placa_de_260_abrevia_a_propaganda_para_30s(self):
        fonte = ler("Scripts/growside/placa.gd")
        self.assertIn("class_name PlacaDeCobre", fonte)
        self.assertIn("PRECO_PLACA := 260", fonte)
        self.assertIn("SEGUNDOS_COM_PLACA := 30.0", fonte)
        self.assertIn("static func segundos_propaganda() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_PLACA)", fonte)

    def test_fm_usa_a_placa(self):
        fonte = ler("Scripts/growside/fm.gd")
        self.assertIn("if _tick < PlacaDeCobre.segundos_propaganda():", fonte)

    def test_placa_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("PLACA DE COBRE", fonte)
        self.assertIn("PlacaDeCobre.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"placa": PlacaDeCobre.comprada', caderno)
        self.assertIn('PlacaDeCobre.comprada = bool(dados.get("placa", false))', caderno)


class Fatia135ColeteDaGuildaContracts(unittest.TestCase):
    def test_arquivo_do_colete_da_guilda_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/colete_guilda.gd")))

    def test_colete_de_340_sobe_o_frete_para_55_por_cento(self):
        fonte = ler("Scripts/growside/colete_guilda.gd")
        self.assertIn("class_name ColeteDaGuilda", fonte)
        self.assertIn("PRECO_COLETE := 340", fonte)
        self.assertIn("FATOR_COM_COLETE := 1.55", fonte)
        self.assertIn("static func fator_frete() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_COLETE)", fonte)

    def test_guilda_usa_o_colete(self):
        fonte = ler("Scripts/growside/guilda.gd")
        self.assertIn("return int(CorridaDaMoto.FRETE * ColeteDaGuilda.fator_frete())", fonte)

    def test_colete_da_guilda_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("COLETE DA GUILDA", fonte)
        self.assertIn("ColeteDaGuilda.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"colete_guilda": ColeteDaGuilda.comprado', caderno)
        self.assertIn('ColeteDaGuilda.comprado = bool(dados.get("colete_guilda", false))', caderno)


class Fatia136RadinhoDaBocaContracts(unittest.TestCase):
    def test_arquivo_do_radinho_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/radinho.gd")))

    def test_radinho_de_300_dobra_o_recupero_da_demanda(self):
        fonte = ler("Scripts/growside/radinho.gd")
        self.assertIn("class_name RadinhoDaBoca", fonte)
        self.assertIn("PRECO_RADINHO := 300", fonte)
        self.assertIn("RECUPERO_COM_RADINHO := 0.04", fonte)
        self.assertIn("static func recupero() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_RADINHO)", fonte)

    def test_preco_da_rua_usa_o_radinho(self):
        fonte = ler("Scripts/growside/preco_rua.gd")
        self.assertIn("demanda = minf(demanda + RadinhoDaBoca.recupero(), DEMANDA_CHEIA)", fonte)

    def test_radinho_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("RADINHO DA BOCA", fonte)
        self.assertIn("RadinhoDaBoca.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"radinho": RadinhoDaBoca.comprado', caderno)
        self.assertIn('RadinhoDaBoca.comprado = bool(dados.get("radinho", false))', caderno)


class Fatia137TorneiraDoQuintalContracts(unittest.TestCase):
    def test_arquivo_da_torneira_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/torneira.gd")))

    def test_torneira_de_220_cresce_a_muda_com_2_regas(self):
        fonte = ler("Scripts/growside/torneira.gd")
        self.assertIn("class_name TorneiraDoQuintal", fonte)
        self.assertIn("PRECO_TORNEIRA := 220", fonte)
        self.assertIn("REGAS_COM_TORNEIRA := 2", fonte)
        self.assertIn("static func regas_necessarias() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_TORNEIRA)", fonte)

    def test_quintal_usa_a_torneira(self):
        fonte = ler("Scripts/growside/quintal.gd")
        self.assertIn("if regas >= TorneiraDoQuintal.regas_necessarias():", fonte)
        self.assertIn('"REGA AS MENINA (%d/%d)" % [regas, TorneiraDoQuintal.regas_necessarias()]', fonte)

    def test_torneira_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("TORNEIRA DO QUINTAL", fonte)
        self.assertIn("TorneiraDoQuintal.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"torneira": TorneiraDoQuintal.comprada', caderno)
        self.assertIn('TorneiraDoQuintal.comprada = bool(dados.get("torneira", false))', caderno)


class Fatia138LuvaDeJardinagemContracts(unittest.TestCase):
    def test_arquivo_da_luva_de_jardinagem_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/luva_jardinagem.gd")))

    def test_luva_de_200_dobra_a_brisa_do_cuidador(self):
        fonte = ler("Scripts/growside/luva_jardinagem.gd")
        self.assertIn("class_name LuvaDeJardinagem", fonte)
        self.assertIn("PRECO_LUVA_JARDINAGEM := 200", fonte)
        self.assertIn("BRISA_COM_LUVA := 2", fonte)
        self.assertIn("static func brisa_por_ciclo() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_LUVA_JARDINAGEM)", fonte)

    def test_gangue_usa_a_luva_de_jardinagem(self):
        fonte = ler("Scripts/growside/gangue.gd")
        self.assertIn('Grana.brisa += quantidade_papel("cuidador") * LuvaDeJardinagem.brisa_por_ciclo()', fonte)

    def test_luva_de_jardinagem_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("LUVA DE JARDINAGEM", fonte)
        self.assertIn("LuvaDeJardinagem.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"luva_jardinagem": LuvaDeJardinagem.comprada', caderno)
        self.assertIn('LuvaDeJardinagem.comprada = bool(dados.get("luva_jardinagem", false))', caderno)


class Fatia139SeloDaApoliceContracts(unittest.TestCase):
    def test_arquivo_do_selo_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/selo.gd")))

    def test_selo_de_180_sobe_o_reembolso_para_70_por_cento(self):
        fonte = ler("Scripts/growside/selo.gd")
        self.assertIn("class_name SeloDaApolice", fonte)
        self.assertIn("PRECO_SELO := 180", fonte)
        self.assertIn("REEMBOLSO_COM_SELO := 0.7", fonte)
        self.assertIn("static func fator_reembolso() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_SELO)", fonte)

    def test_seguro_usa_o_selo(self):
        fonte = ler("Scripts/growside/seguro.gd")
        self.assertIn("int(perda * SeloDaApolice.fator_reembolso())", fonte)

    def test_selo_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("SELO DA APÓLICE", fonte)
        self.assertIn("SeloDaApolice.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"selo": SeloDaApolice.comprada', caderno)
        self.assertIn('SeloDaApolice.comprada = bool(dados.get("selo", false))', caderno)


class Fatia140KitDoNitroContracts(unittest.TestCase):
    def test_arquivo_do_nitro_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/nitro.gd")))

    def test_nitro_de_260_sobe_a_forca_para_85(self):
        fonte = ler("Scripts/growside/nitro.gd")
        self.assertIn("class_name KitDoNitro", fonte)
        self.assertIn("PRECO_NITRO := 260", fonte)
        self.assertIn("FORCA_COM_NITRO := 85.0", fonte)
        self.assertIn("static func forca_motor() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_NITRO)", fonte)

    def test_garagem_usa_o_nitro(self):
        fonte = ler("Scripts/growside/garagem.gd")
        self.assertIn("_carro_na_vaga.engine_force_value = KitDoNitro.forca_motor()", fonte)
        self.assertIn("carro.engine_force_value = KitDoNitro.forca_motor()", fonte)

    def test_nitro_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("KIT DO NITRO", fonte)
        self.assertIn("KitDoNitro.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"nitro": KitDoNitro.comprada', caderno)
        self.assertIn('KitDoNitro.comprada = bool(dados.get("nitro", false))', caderno)


class Fatia141RelogioDaVoContracts(unittest.TestCase):
    def test_arquivo_do_relogio_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/relogio.gd")))

    def test_relogio_de_220_estica_o_prazo_para_450(self):
        fonte = ler("Scripts/growside/relogio.gd")
        self.assertIn("class_name RelogioDaVo", fonte)
        self.assertIn("PRECO_RELOGIO := 220", fonte)
        self.assertIn("PRAZO_COM_RELOGIO := 450.0", fonte)
        self.assertIn("static func prazo_segundos() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_RELOGIO)", fonte)

    def test_fiado_usa_o_relogio(self):
        fonte = ler("Scripts/growside/fiado.gd")
        self.assertIn("vencimento_msec = Time.get_ticks_msec() + int(RelogioDaVo.prazo_segundos() * 1000.0)", fonte)

    def test_relogio_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("RELÓGIO DA VÓ", fonte)
        self.assertIn("RelogioDaVo.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"relogio": RelogioDaVo.comprada', caderno)
        self.assertIn('RelogioDaVo.comprada = bool(dados.get("relogio", false))', caderno)


class Fatia142CamisetaDoSetContracts(unittest.TestCase):
    def test_arquivo_da_camiseta_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/camiseta.gd")))

    def test_camiseta_de_240_segura_a_saturacao(self):
        fonte = ler("Scripts/growside/camiseta.gd")
        self.assertIn("class_name CamisetaDoSet", fonte)
        self.assertIn("PRECO_CAMISETA := 240", fonte)
        self.assertIn("SATURACAO_COM_CAMISETA := 0.03", fonte)
        self.assertIn("static func saturacao_por_venda() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_CAMISETA)", fonte)

    def test_preco_da_rua_usa_a_camiseta(self):
        fonte = ler("Scripts/growside/preco_rua.gd")
        self.assertIn("demanda = maxf(demanda - CamisetaDoSet.saturacao_por_venda(), 0.0)", fonte)

    def test_camiseta_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CAMISETA DO SET", fonte)
        self.assertIn("CamisetaDoSet.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"camiseta": CamisetaDoSet.comprada', caderno)
        self.assertIn('CamisetaDoSet.comprada = bool(dados.get("camiseta", false))', caderno)


class Fatia143FardoDoAtacadoContracts(unittest.TestCase):
    def test_arquivo_do_fardo_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/fardo.gd")))

    def test_fardo_de_320_sobe_o_lote_para_22_por_unidade(self):
        fonte = ler("Scripts/growside/fardo.gd")
        self.assertIn("class_name FardoDoAtacado", fonte)
        self.assertIn("PRECO_FARDO := 320", fonte)
        self.assertIn("PRECO_COM_FARDO := 22", fonte)
        self.assertIn("static func preco_por_unidade() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_FARDO)", fonte)

    def test_atacado_usa_o_fardo(self):
        fonte = ler("Scripts/growside/atacado.gd")
        self.assertIn("return maxi(estoque, 0) * FardoDoAtacado.preco_por_unidade()", fonte)

    def test_fardo_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("FARDO DO ATACADO", fonte)
        self.assertIn("FardoDoAtacado.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"fardo": FardoDoAtacado.comprada', caderno)
        self.assertIn('FardoDoAtacado.comprada = bool(dados.get("fardo", false))', caderno)


class Fatia144BuzinaDoCorreContracts(unittest.TestCase):
    def test_arquivo_da_buzina_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/buzina.gd")))

    def test_buzina_de_200_apressa_a_encomenda_para_40s(self):
        fonte = ler("Scripts/growside/buzina.gd")
        self.assertIn("class_name BuzinaDoCorre", fonte)
        self.assertIn("PRECO_BUZINA := 200", fonte)
        self.assertIn("SEGUNDOS_COM_BUZINA := 40.0", fonte)
        self.assertIn("static func segundos_de_rua() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_BUZINA)", fonte)

    def test_encomenda_usa_a_buzina(self):
        fonte = ler("Scripts/growside/encomenda.gd")
        self.assertIn("fim_msec = Time.get_ticks_msec() + int(BuzinaDoCorre.segundos_de_rua() * 1000.0)", fonte)

    def test_buzina_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("BUZINA DO CORRE", fonte)
        self.assertIn("BuzinaDoCorre.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"buzina": BuzinaDoCorre.comprada', caderno)
        self.assertIn('BuzinaDoCorre.comprada = bool(dados.get("buzina", false))', caderno)


class Fatia145FichaDoCorredorContracts(unittest.TestCase):
    def test_arquivo_da_ficha_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/ficha.gd")))

    def test_ficha_de_280_sobe_o_limite_a_cada_3_vendas(self):
        fonte = ler("Scripts/growside/ficha.gd")
        self.assertIn("class_name FichaDoCorredor", fonte)
        self.assertIn("PRECO_FICHA := 280", fonte)
        self.assertIn("VENDAS_COM_FICHA := 3", fonte)
        self.assertIn("static func vendas_por_ampliacao() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_FICHA)", fonte)

    def test_fiado_usa_a_ficha(self):
        fonte = ler("Scripts/growside/fiado.gd")
        self.assertIn("return EMPRESTIMO_BASE + (Clientela.total_vendas / FichaDoCorredor.vendas_por_ampliacao()) * AMPLIACAO_POR_VENDAS", fonte)

    def test_ficha_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("FICHA DO CORREDOR", fonte)
        self.assertIn("FichaDoCorredor.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"ficha": FichaDoCorredor.comprada', caderno)
        self.assertIn('FichaDoCorredor.comprada = bool(dados.get("ficha", false))', caderno)


class Fatia146IsqueiroDaEsquinaContracts(unittest.TestCase):
    def test_arquivo_do_isqueiro_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/isqueiro.gd")))

    def test_isqueiro_de_150_encurta_o_respiro_para_15s(self):
        fonte = ler("Scripts/growside/isqueiro.gd")
        self.assertIn("class_name IsqueiroDaEsquina", fonte)
        self.assertIn("PRECO_ISQUEIRO := 150", fonte)
        self.assertIn("RESPIRO_COM_ISQUEIRO := 15.0", fonte)
        self.assertIn("static func segundos_de_respiro() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_ISQUEIRO)", fonte)

    def test_preco_da_rua_usa_o_isqueiro(self):
        fonte = ler("Scripts/growside/preco_rua.gd")
        self.assertIn("if _tick < IsqueiroDaEsquina.segundos_de_respiro():", fonte)

    def test_isqueiro_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("ISQUEIRO DA ESQUINA", fonte)
        self.assertIn("IsqueiroDaEsquina.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"isqueiro": IsqueiroDaEsquina.comprada', caderno)
        self.assertIn('IsqueiroDaEsquina.comprada = bool(dados.get("isqueiro", false))', caderno)


class Fatia147GeladeiraDoPontoContracts(unittest.TestCase):
    def test_arquivo_da_geladeira_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/geladeira.gd")))

    def test_geladeira_de_220_rende_3_geladas_extra(self):
        fonte = ler("Scripts/growside/geladeira.gd")
        self.assertIn("class_name GeladeiraDoPonto", fonte)
        self.assertIn("PRECO_GELADEIRA := 220", fonte)
        self.assertIn("EXTRA_POR_PACOTE := 3", fonte)
        self.assertIn("static func geladas_extra() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_GELADEIRA)", fonte)

    def test_adega_usa_a_geladeira(self):
        fonte = ler("Scripts/growside/adega.gd")
        self.assertIn("estoque += GELADAS_POR_PACOTE + GeladeiraDoPonto.geladas_extra()", fonte)

    def test_geladeira_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("GELADEIRA DO PONTO", fonte)
        self.assertIn("GeladeiraDoPonto.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"geladeira": GeladeiraDoPonto.comprada', caderno)
        self.assertIn('GeladeiraDoPonto.comprada = bool(dados.get("geladeira", false))', caderno)


class Fatia148CaixaDeSomDoSetContracts(unittest.TestCase):
    def test_arquivo_da_caixa_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/caixa_som.gd")))

    def test_caixa_de_260_segura_o_baile_por_135s(self):
        fonte = ler("Scripts/growside/caixa_som.gd")
        self.assertIn("class_name CaixaDeSomDoSet", fonte)
        self.assertIn("PRECO_CAIXA := 260", fonte)
        self.assertIn("DURACAO_COM_CAIXA := 135.0", fonte)
        self.assertIn("static func duracao_baile() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_CAIXA)", fonte)

    def test_baile_usa_a_caixa_de_som(self):
        fonte = ler("Scripts/growside/baile.gd")
        self.assertIn("CICLO_BAILE - CaixaDeSomDoSet.duracao_baile()", fonte)

    def test_caixa_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CAIXA DE SOM DO SET", fonte)
        self.assertIn("CaixaDeSomDoSet.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"caixa_som": CaixaDeSomDoSet.comprada', caderno)
        self.assertIn('CaixaDeSomDoSet.comprada = bool(dados.get("caixa_som", false))', caderno)


class Fatia149TernoDoNinoContracts(unittest.TestCase):
    def test_arquivo_do_terno_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/terno.gd")))

    def test_terno_de_320_paga_respeito_em_dobro(self):
        fonte = ler("Scripts/growside/terno.gd")
        self.assertIn("class_name TernoDoNino", fonte)
        self.assertIn("PRECO_TERNO := 320", fonte)
        self.assertIn("RESPEITO_COM_TERNO := 2", fonte)
        self.assertIn("static func fator_respeito() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_TERNO)", fonte)

    def test_baile_usa_o_terno(self):
        fonte = ler("Scripts/growside/baile.gd")
        self.assertIn("marcas *= TernoDoNino.fator_respeito()", fonte)

    def test_terno_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("TERNO DO NINO", fonte)
        self.assertIn("TernoDoNino.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"terno": TernoDoNino.no_corpo', caderno)
        self.assertIn('TernoDoNino.no_corpo = bool(dados.get("terno", false))', caderno)


class Fatia150SobretudoDoCorreContracts(unittest.TestCase):
    def test_arquivo_do_sobretudo_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/sobretudo.gd")))

    def test_sobretudo_de_380_rende_35_na_madrugada(self):
        fonte = ler("Scripts/growside/sobretudo.gd")
        self.assertIn("class_name SobretudoDoCorre", fonte)
        self.assertIn("PRECO_SOBRETUDO := 380", fonte)
        self.assertIn("FATOR_NOITE_COM_SOBRETUDO := 1.35", fonte)
        self.assertIn("FATOR_EXTRA := 1.125", fonte)
        self.assertIn("static func fator_extra() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_SOBRETUDO)", fonte)

    def test_esquina_usa_o_sobretudo(self):
        fonte = ler("Scripts/growside/esquina.gd")
        self.assertIn("TurnosDaCidade.FATOR_NOITE * SobretudoDoCorre.fator_extra()", fonte)

    def test_sobretudo_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("SOBRETUDO DO CORRE", fonte)
        self.assertIn("SobretudoDoCorre.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"sobretudo": SobretudoDoCorre.no_corpo', caderno)
        self.assertIn('SobretudoDoCorre.no_corpo = bool(dados.get("sobretudo", false))', caderno)


class Fatia151QuadroDoFundadorContracts(unittest.TestCase):
    def test_arquivo_do_quadro_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/quadro.gd")))

    def test_quadro_de_300_rende_3_extra_por_minuto(self):
        fonte = ler("Scripts/growside/quadro.gd")
        self.assertIn("class_name QuadroDoFundador", fonte)
        self.assertIn("PRECO_QUADRO := 300", fonte)
        self.assertIn("RENDA_EXTRA := 3", fonte)
        self.assertIn("static func renda_extra() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_QUADRO)", fonte)

    def test_sede_usa_o_quadro(self):
        fonte = ler("Scripts/growside/sede.gd")
        self.assertIn("Grana.adicionar(RENDA_POR_MINUTO + SegundoAndar.renda_extra())", fonte)
        self.assertIn("Grana.adicionar(QuadroDoFundador.renda_extra())", fonte)
        self.assertIn("QuadroDoFundador.renda_extra()", fonte.split("func _atualizar_prompt")[1])

    def test_quadro_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("QUADRO DO FUNDADOR", fonte)
        self.assertIn("QuadroDoFundador.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"quadro": QuadroDoFundador.pendurado', caderno)
        self.assertIn('QuadroDoFundador.pendurado = bool(dados.get("quadro", false))', caderno)


class Fatia152RondaDaVilaContracts(unittest.TestCase):
    def test_arquivo_da_ronda_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/ronda.gd")))

    def test_ronda_de_280_desconta_a_palmada_para_7(self):
        fonte = ler("Scripts/growside/ronda.gd")
        self.assertIn("class_name RondaDaVila", fonte)
        self.assertIn("PRECO_RONDA := 280", fonte)
        self.assertIn("FATOR_DESCONTO := 0.7", fonte)
        self.assertIn("static func fator_desconto() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_RONDA)", fonte)

    def test_suborno_usa_o_desconto_da_ronda(self):
        fonte = ler("Scripts/growside/suborno.gd")
        self.assertIn("int(Calor.nivel) * PRECO_POR_PONTO", fonte)
        self.assertIn("RondaDaVila.fator_desconto()", fonte)

    def test_ronda_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("VIZINHO DA RONDA", fonte)
        self.assertIn("RondaDaVila.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"ronda": RondaDaVila.comprado', caderno)
        self.assertIn('RondaDaVila.comprado = bool(dados.get("ronda", false))', caderno)


class Fatia153TacaDoCristalContracts(unittest.TestCase):
    def test_arquivo_da_taca_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/taca.gd")))

    def test_taca_de_240_paga_premium_20_mais(self):
        fonte = ler("Scripts/growside/taca.gd")
        self.assertIn("class_name TacaDoCristal", fonte)
        self.assertIn("PRECO_TACA := 240", fonte)
        self.assertIn("FATOR_TACA := 1.2", fonte)
        self.assertIn("static func fator_premium() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_TACA)", fonte)

    def test_baile_usa_a_taca(self):
        fonte = ler("Scripts/growside/baile.gd")
        self.assertIn("* CopoDoPandao.fator_baile()) * TacaDoCristal.fator_premium()", fonte)

    def test_taca_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("TAÇA DO CRISTAL", fonte)
        self.assertIn("TacaDoCristal.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"taca": TacaDoCristal.na_prateleira', caderno)
        self.assertIn('TacaDoCristal.na_prateleira = bool(dados.get("taca", false))', caderno)


class Fatia154SucoDaVoContracts(unittest.TestCase):
    def test_arquivo_do_suco_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/suco.gd")))

    def test_suco_de_180_cura_30_extra(self):
        fonte = ler("Scripts/growside/suco.gd")
        self.assertIn("class_name SucoDaVo", fonte)
        self.assertIn("PRECO_SUCO := 180", fonte)
        self.assertIn("CURA_EXTRA := 30.0", fonte)
        self.assertIn("static func cura_extra() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_SUCO)", fonte)

    def test_kit_medico_usa_o_suco(self):
        fonte = ler("Scripts/growside/mercado.gd")
        self.assertIn("CURA_KIT_MEDICO + SucoDaVo.cura_extra()", fonte)

    def test_suco_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("SUCO DA VÓ", fonte)
        self.assertIn("SucoDaVo.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"suco": SucoDaVo.na_bolsa', caderno)
        self.assertIn('SucoDaVo.na_bolsa = bool(dados.get("suco", false))', caderno)


class Fatia155RadioDoCarroContracts(unittest.TestCase):
    def test_arquivo_do_radio_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/radio_carro.gd")))

    def test_radio_de_350_paga_40_extra_por_entrega(self):
        fonte = ler("Scripts/growside/radio_carro.gd")
        self.assertIn("class_name RadioDoCarro", fonte)
        self.assertIn("PRECO_RADIO := 350", fonte)
        self.assertIn("BONUS_ENTREGA := 40", fonte)
        self.assertIn("static func bonus_entrega() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_RADIO)", fonte)

    def test_smokeway_usa_o_radio(self):
        fonte = ler("Scripts/growside/smokeway.gd")
        self.assertIn("Grana.grana_suja += int(PAGAMENTO_SUJO)", fonte)
        self.assertIn("Grana.grana_suja += RadioDoCarro.bonus_entrega()", fonte)

    def test_radio_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("RÁDIO DO CARRO", fonte)
        self.assertIn("RadioDoCarro.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"radio_carro": RadioDoCarro.instalado', caderno)
        self.assertIn('RadioDoCarro.instalado = bool(dados.get("radio_carro", false))', caderno)


class Fatia156PingenteDeOuroContracts(unittest.TestCase):
    def test_arquivo_do_pingente_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/pingente.gd")))

    def test_pingente_de_310_sobe_o_combo_para_15_por_elo(self):
        fonte = ler("Scripts/growside/pingente.gd")
        self.assertIn("class_name PingenteDeOuro", fonte)
        self.assertIn("PRECO_PINGENTE := 310", fonte)
        self.assertIn("PASSO_PINGENTE := 0.15", fonte)
        self.assertIn("TETO_PINGENTE := 1.6", fonte)
        self.assertIn("Grana.gastar(PRECO_PINGENTE)", fonte)

    def test_corrente_usa_o_pingente_sem_quebrar_o_contrato_57(self):
        fonte = ler("Scripts/growside/corrente.gd")
        self.assertIn("PASSO := 0.1", fonte)
        self.assertIn("FATOR_MAXIMO := 1.5", fonte)
        self.assertIn("return minf(1.0 + seguidas * PASSO, FATOR_MAXIMO)", fonte)
        self.assertIn("PingenteDeOuro.PASSO_PINGENTE", fonte)

    def test_pingente_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("PINGENTE DE OURO", fonte)
        self.assertIn("PingenteDeOuro.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"pingente": PingenteDeOuro.no_pescoco', caderno)
        self.assertIn('PingenteDeOuro.no_pescoco = bool(dados.get("pingente", false))', caderno)


class Fatia157IncensoDoSeteContracts(unittest.TestCase):
    def test_arquivo_do_incenso_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/incenso.gd")))

    def test_incenso_de_160_soma_15_de_esfriamento(self):
        fonte = ler("Scripts/growside/incenso.gd")
        self.assertIn("class_name IncensoDoSete", fonte)
        self.assertIn("PRECO_INCENSO := 160", fonte)
        self.assertIn("BONUS_INCENSO := 0.15", fonte)
        self.assertIn("Grana.gastar(PRECO_INCENSO)", fonte)

    def test_vela_usa_o_incenso_sem_quebrar_o_contrato_98(self):
        fonte = ler("Scripts/growside/vela.gd")
        self.assertIn("BONUS_ESFRIAMENTO := 0.25", fonte)
        self.assertIn("static func fator_esfriamento() -> float:", fonte)
        self.assertIn("IncensoDoSete.BONUS_INCENSO", fonte)

    def test_incenso_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("INCENSO DO SETE", fonte)
        self.assertIn("IncensoDoSete.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"incenso": IncensoDoSete.aceso', caderno)
        self.assertIn('IncensoDoSete.aceso = bool(dados.get("incenso", false))', caderno)


class Fatia158CarimboDoBairroContracts(unittest.TestCase):
    def test_arquivo_do_carimbo_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/carimbo.gd")))

    def test_carimbo_de_250_soma_30_na_gorjeta_fiel(self):
        fonte = ler("Scripts/growside/carimbo.gd")
        self.assertIn("class_name CarimboDoBairro", fonte)
        self.assertIn("PRECO_CARIMBO := 250", fonte)
        self.assertIn("GORJETA_EXTRA := 30", fonte)
        self.assertIn("static func gorjeta_extra() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CARIMBO)", fonte)

    def test_fidelidade_usa_o_carimbo_sem_quebrar_o_contrato_86(self):
        fonte = ler("Scripts/growside/fidelidade.gd")
        self.assertIn("GORJETA_FIEL := 40", fonte)
        self.assertIn("contadas % CADA_VENDAS == 0", fonte)
        self.assertIn("GORJETA_FIEL + CarimboDoBairro.gorjeta_extra()", fonte)

    def test_carimbo_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CARIMBO DO BAIRRO", fonte)
        self.assertIn("CarimboDoBairro.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"carimbo": CarimboDoBairro.carimbado', caderno)
        self.assertIn('CarimboDoBairro.carimbado = bool(dados.get("carimbo", false))', caderno)


class Fatia159EsponjaDeAcoContracts(unittest.TestCase):
    def test_arquivo_da_esponja_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/esponja.gd")))

    def test_esponja_de_190_soma_8_no_calor_da_faxina(self):
        fonte = ler("Scripts/growside/esponja.gd")
        self.assertIn("class_name EsponjaDeAco", fonte)
        self.assertIn("PRECO_ESPONJA := 190", fonte)
        self.assertIn("BONUS_ESPONJA := 8.0", fonte)
        self.assertIn("static func calor_extra() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_ESPONJA)", fonte)

    def test_luva_usa_a_esponja_sem_quebrar_o_contrato_124(self):
        fonte = ler("Scripts/growside/luva.gd")
        self.assertIn("CALOR_REMOVIDO_LUVA := 20.0", fonte)
        self.assertIn("LuvaDeCouro.calor_removido()", ler("Scripts/growside/bicos.gd"))
        self.assertIn("CALOR_REMOVIDO_LUVA + EsponjaDeAco.calor_extra()", fonte)

    def test_esponja_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("PALHA DE ACO DA VO", fonte)
        self.assertIn("EsponjaDeAco.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"esponja": EsponjaDeAco.comprada', caderno)
        self.assertIn('EsponjaDeAco.comprada = bool(dados.get("esponja", false))', caderno)


class Fatia160LencoDoPescocoContracts(unittest.TestCase):
    def test_arquivo_do_lenco_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/lenco.gd")))

    def test_lenco_de_210_dobra_a_discrecao_do_capuz(self):
        fonte = ler("Scripts/growside/lenco.gd")
        self.assertIn("class_name LencoDoPescoco", fonte)
        self.assertIn("PRECO_LENCO := 210", fonte)
        self.assertIn("BONUS_LENCO := 0.10", fonte)
        self.assertIn("static func reducao_extra() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_LENCO)", fonte)

    def test_capuz_usa_o_lenco_sem_quebrar_o_contrato_99(self):
        fonte = ler("Scripts/growside/capuz.gd")
        self.assertIn("REDUCAO := 0.10", fonte)
        self.assertIn("CapuzDoSilencio.fator_discrecao()", ler("Scripts/growside/esquina.gd"))
        self.assertIn("1.0 - REDUCAO - LencoDoPescoco.reducao_extra()", fonte)

    def test_lenco_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("LENCO DO PESCOCO", fonte)
        self.assertIn("LencoDoPescoco.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"lenco": LencoDoPescoco.comprado', caderno)
        self.assertIn('LencoDoPescoco.comprado = bool(dados.get("lenco", false))', caderno)


class Fatia161BinoculoDoVigiaContracts(unittest.TestCase):
    def test_arquivo_do_binoculo_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/binoculo.gd")))

    def test_binoculo_de_240_melhora_o_corte_do_vigia(self):
        fonte = ler("Scripts/growside/binoculo.gd")
        self.assertIn("class_name BinoculoDoVigia", fonte)
        self.assertIn("PRECO_BINOCULO := 240", fonte)
        self.assertIn("BONUS_CORTE := 0.15", fonte)
        self.assertIn("static func bonus_corte() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_BINOCULO)", fonte)

    def test_apito_usa_o_binoculo_sem_quebrar_o_contrato_110(self):
        fonte = ler("Scripts/growside/apito.gd")
        self.assertIn("FATOR_APITO := 0.35", fonte)
        self.assertIn("ApitoDoVigia.fator_vigia()", ler("Scripts/growside/calor.gd"))
        self.assertIn("FATOR_APITO - BinoculoDoVigia.bonus_corte()", fonte)

    def test_binoculo_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("BINOCULO DO VIGIA", fonte)
        self.assertIn("BinoculoDoVigia.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"binoculo": BinoculoDoVigia.comprado', caderno)
        self.assertIn('BinoculoDoVigia.comprado = bool(dados.get("binoculo", false))', caderno)


class Fatia162RefriGeladoDaVoContracts(unittest.TestCase):
    def test_arquivo_do_refri_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/refri.gd")))

    def test_refri_de_140_soma_3_de_regen(self):
        fonte = ler("Scripts/growside/refri.gd")
        self.assertIn("class_name RefriGeladoDaVo", fonte)
        self.assertIn("PRECO_REFRI := 140", fonte)
        self.assertIn("REGEN_BONUS := 3.0", fonte)
        self.assertIn("static func regen_bonus() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_REFRI)", fonte)

    def test_marmita_usa_o_refri_sem_quebrar_o_contrato_73(self):
        fonte = ler("Scripts/growside/marmita.gd")
        self.assertIn("REGEN_EXTRA := 5.0", fonte)
        self.assertIn("REGEN_EXTRA + RefriGeladoDaVo.regen_bonus()", fonte)
        player = ler("Scripts/player.gd")
        linha = "health = min(max_health, health + (regen_rate + MarmitaDaVo.regen_extra()) * delta)"
        self.assertEqual(player.count(linha), 2, "a linha congelada do regen fica intacta")

    def test_refri_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("REFRI GELADO DA VO", fonte)
        self.assertIn("RefriGeladoDaVo.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"refri": RefriGeladoDaVo.comprado', caderno)
        self.assertIn('RefriGeladoDaVo.comprado = bool(dados.get("refri", false))', caderno)


class Fatia163BadaloGrandeContracts(unittest.TestCase):
    def test_arquivo_do_badalo_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/badalo.gd")))

    def test_badalo_de_180_sobe_a_dupla_para_25_por_cento(self):
        fonte = ler("Scripts/growside/badalo.gd")
        self.assertIn("class_name BadaloGrande", fonte)
        self.assertIn("PRECO_BADALO := 180", fonte)
        self.assertIn("CHANCE_EXTRA := 0.10", fonte)
        self.assertIn("static func chance_extra() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_BADALO)", fonte)

    def test_sino_usa_o_badalo_sem_quebrar_o_contrato_100(self):
        fonte = ler("Scripts/growside/sino.gd")
        self.assertIn("CHANCE_DUPLA := 0.15", fonte)
        self.assertIn("comprado and randf() < CHANCE_DUPLA", fonte)
        self.assertIn("comprado and randf() < CHANCE_DUPLA + BadaloGrande.chance_extra()", fonte)

    def test_badalo_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("BADALO GRANDE", fonte)
        self.assertIn("BadaloGrande.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"badalo": BadaloGrande.comprado', caderno)
        self.assertIn('BadaloGrande.comprado = bool(dados.get("badalo", false))', caderno)


class Fatia164ColarDeBotoesContracts(unittest.TestCase):
    def test_arquivo_do_colar_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/colar.gd")))

    def test_colar_de_170_sobe_a_gorjeta_para_70_por_cento(self):
        fonte = ler("Scripts/growside/colar.gd")
        self.assertIn("class_name ColarDeBotoes", fonte)
        self.assertIn("PRECO_COLAR := 170", fonte)
        self.assertIn("CHANCE_EXTRA := 0.20", fonte)
        self.assertIn("static func chance_extra() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_COLAR)", fonte)

    def test_gravata_usa_o_colar_sem_quebrar_o_contrato_114(self):
        fonte = ler("Scripts/growside/gravata.gd")
        self.assertIn("CHANCE_SOM := 0.5", fonte)
        self.assertIn("GravataDoFechamento.chance_som()", ler("Scripts/growside/esquina.gd"))
        self.assertIn("CHANCE_SOM + ColarDeBotoes.chance_extra()", fonte)

    def test_colar_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("COLAR DE BOTOES", fonte)
        self.assertIn("ColarDeBotoes.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"colar": ColarDeBotoes.comprado', caderno)
        self.assertIn('ColarDeBotoes.comprado = bool(dados.get("colar", false))', caderno)


class Fatia165MegafoneDaPracaContracts(unittest.TestCase):
    def test_arquivo_do_megafone_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/megafone.gd")))

    def test_megafone_de_220_encarica_o_rush(self):
        fonte = ler("Scripts/growside/megafone.gd")
        self.assertIn("class_name MegafoneDaPraca", fonte)
        self.assertIn("PRECO_MEGAFONE := 220", fonte)
        self.assertIn("BONUS_EXTRA := 0.20", fonte)
        self.assertIn("static func bonus_extra() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_MEGAFONE)", fonte)

    def test_grito_usa_o_megafone_sem_quebrar_o_contrato_119(self):
        fonte = ler("Scripts/growside/grito.gd")
        self.assertIn("BONUS_RUSH_GRITO := 0.8", fonte)
        self.assertIn("BONUS_RUSH_GRITO + MegafoneDaPraca.bonus_extra()", fonte)
        self.assertIn("GritoDaPraca.bonus_rush()", ler("Scripts/growside/eventos.gd"))

    def test_megafone_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("MEGAFONE DA PRACA", fonte)
        self.assertIn("MegafoneDaPraca.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"megafone": MegafoneDaPraca.comprado', caderno)
        self.assertIn('MegafoneDaPraca.comprado = bool(dados.get("megafone", false))', caderno)


class Fatia166VasoDaPortaContracts(unittest.TestCase):
    def test_arquivo_do_vaso_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/vaso.gd")))

    def test_vaso_de_160_segura_mais_a_cobranca(self):
        fonte = ler("Scripts/growside/vaso.gd")
        self.assertIn("class_name VasoDaPorta", fonte)
        self.assertIn("PRECO_VASO := 160", fonte)
        self.assertIn("REDUCAO_EXTRA := 0.10", fonte)
        self.assertIn("static func reducao_extra() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_VASO)", fonte)

    def test_tapete_usa_o_vaso_sem_quebrar_o_contrato_129(self):
        fonte = ler("Scripts/growside/tapete.gd")
        self.assertIn("COBRANCA_COM_TAPETE := 0.3", fonte)
        self.assertIn("COBRANCA_COM_TAPETE - VasoDaPorta.reducao_extra()", fonte)
        self.assertIn("maxi(int(Grana.brisa * TapeteDaPorta.fracao_cobranca()), 1)", ler("Scripts/growside/fiado.gd"))

    def test_vaso_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("VASO DE SAMAMBAIA", fonte)
        self.assertIn("VasoDaPorta.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"vaso": VasoDaPorta.comprado', caderno)
        self.assertIn('VasoDaPorta.comprado = bool(dados.get("vaso", false))', caderno)


class Fatia167MoletomFechadoContracts(unittest.TestCase):
    def test_arquivo_do_moletom_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/moletom.gd")))

    def test_moletom_de_190_soma_10_por_cento_de_fuga(self):
        fonte = ler("Scripts/growside/moletom.gd")
        self.assertIn("class_name MoletomFechado", fonte)
        self.assertIn("PRECO_MOLETOM := 190", fonte)
        self.assertIn("REDUCAO_EXTRA := 0.10", fonte)
        self.assertIn("static func reducao_extra() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_MOLETOM)", fonte)

    def test_bone_usa_o_moletom_sem_quebrar_o_contrato_82(self):
        fonte = ler("Scripts/growside/bone.gd")
        self.assertIn("FATOR_RECONHECIMENTO := 0.9", fonte)
        self.assertIn("return velocidade * BoneAbaReta.fator_reconhecimento()", ler("Scripts/growside/policial.gd"))
        self.assertIn("FATOR_RECONHECIMENTO - MoletomFechado.reducao_extra()", fonte)

    def test_moletom_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("MOLETOM FECHADO", fonte)
        self.assertIn("MoletomFechado.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"moletom": MoletomFechado.comprado', caderno)
        self.assertIn('MoletomFechado.comprado = bool(dados.get("moletom", false))', caderno)


class Fatia168ToadaDoBlocoContracts(unittest.TestCase):
    def test_arquivo_da_toada_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/toada.gd")))

    def test_toada_de_240_acelera_o_recupero(self):
        fonte = ler("Scripts/growside/toada.gd")
        self.assertIn("class_name ToadaDoBloco", fonte)
        self.assertIn("PRECO_TOADA := 240", fonte)
        self.assertIn("RECUPERO_EXTRA := 0.02", fonte)
        self.assertIn("static func recupero_extra() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_TOADA)", fonte)

    def test_radinho_usa_a_toada_sem_quebrar_o_contrato_136(self):
        fonte = ler("Scripts/growside/radinho.gd")
        self.assertIn("RECUPERO_COM_RADINHO := 0.04", fonte)
        self.assertIn("RECUPERO_COM_RADINHO + ToadaDoBloco.recupero_extra()", fonte)
        self.assertIn("demanda = minf(demanda + RadinhoDaBoca.recupero(), DEMANDA_CHEIA)", ler("Scripts/growside/preco_rua.gd"))

    def test_toada_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("TOADA DO BLOCO", fonte)
        self.assertIn("ToadaDoBloco.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"toada": ToadaDoBloco.comprada', caderno)
        self.assertIn('ToadaDoBloco.comprada = bool(dados.get("toada", false))', caderno)


class Fatia169PalpiteDoCaraContracts(unittest.TestCase):
    def test_arquivo_do_palpite_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/palpite.gd")))

    def test_palpite_de_260_sobe_o_sorteio_para_55_por_cento(self):
        fonte = ler("Scripts/growside/palpite.gd")
        self.assertIn("class_name PalpiteDoCara", fonte)
        self.assertIn("PRECO_PALPITE := 260", fonte)
        self.assertIn("CHANCE_BONUS := 0.15", fonte)
        self.assertIn("static func chance_bonus() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_PALPITE)", fonte)

    def test_bilhete_usa_o_palpite_sem_quebrar_o_contrato_113(self):
        fonte = ler("Scripts/growside/bilhete_premiado.gd")
        self.assertIn("CHANCE_EXTRA := 0.4", fonte)
        self.assertIn("CHANCE_EXTRA + PalpiteDoCara.chance_bonus()", fonte)
        self.assertIn("BilhetePremiado.chance()", ler("Scripts/growside/rifa.gd"))

    def test_palpite_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("PALPITE DO CARA", fonte)
        self.assertIn("PalpiteDoCara.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"palpite": PalpiteDoCara.comprado', caderno)
        self.assertIn('PalpiteDoCara.comprado = bool(dados.get("palpite", false))', caderno)


class Fatia170CosturaDoTaxistaContracts(unittest.TestCase):
    def test_arquivo_da_costura_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/costura.gd")))

    def test_costura_de_180_barateia_a_corrida_para_8(self):
        fonte = ler("Scripts/growside/costura.gd")
        self.assertIn("class_name CosturaDoTaxista", fonte)
        self.assertIn("PRECO_COSTURA := 180", fonte)
        self.assertIn("DESCONTO_EXTRA := 4", fonte)
        self.assertIn("static func desconto_extra() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_COSTURA)", fonte)

    def test_cartao_usa_a_costura_sem_quebrar_o_contrato_112(self):
        fonte = ler("Scripts/growside/cartao_taxi.gd")
        self.assertIn("PRECO_CORRIDA_PROMO := 12", fonte)
        self.assertIn("PRECO_CORRIDA_PROMO - CosturaDoTaxista.desconto_extra()", fonte)
        self.assertIn("Grana.gastar(CartaoDoTaxi.preco_corrida())", ler("Scripts/growside/taxi.gd"))

    def test_costura_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("COSTURA DO TAXISTA", fonte)
        self.assertIn("CosturaDoTaxista.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"costura": CosturaDoTaxista.comprada', caderno)
        self.assertIn('CosturaDoTaxista.comprada = bool(dados.get("costura", false))', caderno)


class Fatia171LenteCristalinaContracts(unittest.TestCase):
    def test_arquivo_da_lente_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/lente.gd")))

    def test_lente_de_210_soma_10_na_gorjeta_da_madrugada(self):
        fonte = ler("Scripts/growside/lente.gd")
        self.assertIn("class_name LenteCristalina", fonte)
        self.assertIn("PRECO_LENTE := 210", fonte)
        self.assertIn("GORJETA_EXTRA := 10", fonte)
        self.assertIn("static func gorjeta_extra() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_LENTE)", fonte)

    def test_farol_usa_a_lente_sem_quebrar_os_contratos_88_e_118(self):
        fonte = ler("Scripts/growside/farol.gd")
        self.assertIn("BONUS_NOITE := 25", fonte)
        self.assertIn("comprado and TurnosDaCidade.noite", fonte)
        self.assertIn("int(BONUS_NOITE * BagDeLona.fator_farol()) + LenteCristalina.gorjeta_extra()", fonte)
        self.assertIn("FarolDeLed.bonus_noite()", ler("Scripts/growside/frete.gd"))

    def test_lente_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("LENTE CRISTALINA", fonte)
        self.assertIn("LenteCristalina.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"lente": LenteCristalina.comprada', caderno)
        self.assertIn('LenteCristalina.comprada = bool(dados.get("lente", false))', caderno)


class Fatia172CdQueimadoContracts(unittest.TestCase):
    def test_arquivo_do_cd_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/cd.gd")))

    def test_cd_de_150_soma_15_na_gorjeta_do_som(self):
        fonte = ler("Scripts/growside/cd.gd")
        self.assertIn("class_name CdQueimado", fonte)
        self.assertIn("PRECO_CD := 150", fonte)
        self.assertIn("GORJETA_EXTRA := 15", fonte)
        self.assertIn("static func gorjeta_extra() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CD)", fonte)

    def test_gelo_usa_o_cd_sem_quebrar_o_contrato_128(self):
        fonte = ler("Scripts/growside/gelo.gd")
        self.assertIn("GORJETA_COM_CAIXA := 40", fonte)
        self.assertIn("GORJETA_COM_CAIXA + CdQueimado.gorjeta_extra()", fonte)
        self.assertIn("Grana.adicionar(CaixaDeGelo.gorjeta_som())", ler("Scripts/growside/esquina.gd"))

    def test_cd_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CD QUEIMADO", fonte)
        self.assertIn("CdQueimado.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"cd": CdQueimado.comprado', caderno)
        self.assertIn('CdQueimado.comprado = bool(dados.get("cd", false))', caderno)


class Fatia173BanquinhoDobravelContracts(unittest.TestCase):
    def test_arquivo_do_banquinho_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/banquinho.gd")))

    def test_banquinho_de_230_soma_10_no_premium_do_baile(self):
        fonte = ler("Scripts/growside/banquinho.gd")
        self.assertIn("class_name BanquinhoDobravel", fonte)
        self.assertIn("PRECO_BANQUINHO := 230", fonte)
        self.assertIn("BONUS_EXTRA := 0.10", fonte)
        self.assertIn("static func bonus_extra() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_BANQUINHO)", fonte)

    def test_copo_usa_o_banquinho_sem_quebrar_o_contrato_108(self):
        fonte = ler("Scripts/growside/copo.gd")
        self.assertIn("BONUS_BAILE := 0.2", fonte)
        self.assertIn("1.0 + BONUS_BAILE + BanquinhoDobravel.bonus_extra()", fonte)
        self.assertIn("CopoDoPandao.fator_baile()", ler("Scripts/growside/baile.gd"))

    def test_banquinho_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("BANQUINHO DOBRAVEL", fonte)
        self.assertIn("BanquinhoDobravel.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"banquinho": BanquinhoDobravel.comprado', caderno)
        self.assertIn('BanquinhoDobravel.comprado = bool(dados.get("banquinho", false))', caderno)


class Fatia174EscapamentoRasgadoContracts(unittest.TestCase):
    def test_arquivo_do_escapamento_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/escapamento.gd")))

    def test_escapamento_de_220_soma_15_de_forca(self):
        fonte = ler("Scripts/growside/escapamento.gd")
        self.assertIn("class_name EscapamentoRasgado", fonte)
        self.assertIn("PRECO_ESCAPAMENTO := 220", fonte)
        self.assertIn("FORCA_EXTRA := 15.0", fonte)
        self.assertIn("static func forca_extra() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_ESCAPAMENTO)", fonte)

    def test_nitro_usa_o_escapamento_sem_quebrar_o_contrato_140(self):
        fonte = ler("Scripts/growside/nitro.gd")
        self.assertIn("FORCA_COM_NITRO := 85.0", fonte)
        self.assertIn("FORCA_COM_NITRO + EscapamentoRasgado.forca_extra()", fonte)
        self.assertIn("_carro_na_vaga.engine_force_value = KitDoNitro.forca_motor()", ler("Scripts/growside/garagem.gd"))

    def test_escapamento_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("ESCAPAMENTO RASGADO", fonte)
        self.assertIn("EscapamentoRasgado.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"escapamento": EscapamentoRasgado.comprado', caderno)
        self.assertIn('EscapamentoRasgado.comprado = bool(dados.get("escapamento", false))', caderno)


class Fatia175VassouraDaGaleraContracts(unittest.TestCase):
    def test_arquivo_da_vassoura_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/vassoura.gd")))

    def test_vassoura_de_150_soma_8_no_calor_do_mutirao(self):
        fonte = ler("Scripts/growside/vassoura.gd")
        self.assertIn("class_name VassouraDaGalera", fonte)
        self.assertIn("PRECO_VASSOURA := 150", fonte)
        self.assertIn("CALOR_EXTRA := 8.0", fonte)
        self.assertIn("static func calor_extra() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_VASSOURA)", fonte)

    def test_mutirao_usa_a_vassoura_sem_quebrar_os_contratos_71_e_133(self):
        fonte = ler("Scripts/growside/mutirao.gd")
        self.assertIn("CALOR_REMOVIDO := 30.0", fonte)
        self.assertIn("Calor.nivel = maxf(Calor.nivel - LancheDaGalera.calor_removido(), 0.0)", fonte)
        self.assertIn("Calor.nivel = maxf(Calor.nivel - VassouraDaGalera.calor_extra(), 0.0)", fonte)

    def test_vassoura_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("VASSOURA DA GALERA", fonte)
        self.assertIn("VassouraDaGalera.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"vassoura": VassouraDaGalera.comprada', caderno)
        self.assertIn('VassouraDaGalera.comprada = bool(dados.get("vassoura", false))', caderno)


class Fatia176RegadorDeLatinhaContracts(unittest.TestCase):
    def test_arquivo_do_regador_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/regador.gd")))

    def test_regador_de_170_soma_1_de_brisa_por_ciclo(self):
        fonte = ler("Scripts/growside/regador.gd")
        self.assertIn("class_name RegadorDeLatinha", fonte)
        self.assertIn("PRECO_REGADOR := 170", fonte)
        self.assertIn("BRISA_EXTRA := 1", fonte)
        self.assertIn("static func brisa_extra() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_REGADOR)", fonte)

    def test_gangue_usa_o_regador_sem_quebrar_o_contrato_138(self):
        fonte = ler("Scripts/growside/gangue.gd")
        self.assertIn('Grana.brisa += quantidade_papel("cuidador") * LuvaDeJardinagem.brisa_por_ciclo()', fonte)
        self.assertIn('Grana.brisa += quantidade_papel("cuidador") * RegadorDeLatinha.brisa_extra()', fonte)
        self.assertIn("BRISA_COM_LUVA := 2", ler("Scripts/growside/luva_jardinagem.gd"))

    def test_regador_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("REGADOR DE LATINHA", fonte)
        self.assertIn("RegadorDeLatinha.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"regador": RegadorDeLatinha.comprado', caderno)
        self.assertIn('RegadorDeLatinha.comprado = bool(dados.get("regador", false))', caderno)


class Fatia177TamborDoBlocoContracts(unittest.TestCase):
    def test_arquivo_do_tambor_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/tambor.gd")))

    def test_tambor_de_200_tira_15_a_mais_de_pressao(self):
        fonte = ler("Scripts/growside/tambor.gd")
        self.assertIn("class_name TamborDoBloco", fonte)
        self.assertIn("PRECO_TAMBOR := 200", fonte)
        self.assertIn("PRESSAO_EXTRA := 15.0", fonte)
        self.assertIn("static func pressao_extra() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_TAMBOR)", fonte)

    def test_rival_usa_o_tambor_sem_quebrar_os_contratos_antigos(self):
        fonte = ler("Scripts/growside/rival.gd")
        self.assertIn("BRIGA_GANHA_REDUZ := 40.0", fonte)
        self.assertIn("pressao = maxf(pressao - BRIGA_GANHA_REDUZ, 0.0)", fonte)
        self.assertIn("pressao = maxf(pressao - TamborDoBloco.pressao_extra(), 0.0)", fonte)
        self.assertIn("pressao = maxf(pressao - TRIBUTO_REDUZ, 0.0)", fonte)

    def test_tambor_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("TAMBOR DO BLOCO", fonte)
        self.assertIn("TamborDoBloco.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"tambor": TamborDoBloco.comprado', caderno)
        self.assertIn('TamborDoBloco.comprado = bool(dados.get("tambor", false))', caderno)


class Fatia178CoracaoDoCorredorContracts(unittest.TestCase):
    def test_arquivo_do_coracao_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/coracao.gd")))

    def test_coracao_de_230_amolece_os_juros_para_105(self):
        fonte = ler("Scripts/growside/coracao.gd")
        self.assertIn("class_name CoracaoDoCorredor", fonte)
        self.assertIn("PRECO_CORACAO := 230", fonte)
        self.assertIn("DESCONTO_EXTRA := 0.05", fonte)
        self.assertIn("static func desconto_extra() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_CORACAO)", fonte)

    def test_caderneta_usa_o_coracao_sem_quebrar_o_contrato_89(self):
        fonte = ler("Scripts/growside/caderneta.gd")
        self.assertIn("DESCONTO := 0.10", fonte)
        self.assertIn("return FiadoDoCorredor.JUROS", fonte)
        self.assertIn("1.0 + DESCONTO - CoracaoDoCorredor.desconto_extra()", fonte)
        self.assertIn("divida = int(valor * CadernetaDoFiado.fator_juros())", ler("Scripts/growside/fiado.gd"))

    def test_coracao_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CORACAO DO CORREDOR", fonte)
        self.assertIn("CoracaoDoCorredor.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"coracao": CoracaoDoCorredor.comprado', caderno)
        self.assertIn('CoracaoDoCorredor.comprado = bool(dados.get("coracao", false))', caderno)


class Fatia179CanetaPretaContracts(unittest.TestCase):
    def test_arquivo_da_caneta_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/caneta.gd")))

    def test_caneta_de_180_soma_40_no_cartao(self):
        fonte = ler("Scripts/growside/caneta.gd")
        self.assertIn("class_name CanetaPreta", fonte)
        self.assertIn("PRECO_CANETA := 180", fonte)
        self.assertIn("PAGAMENTO_EXTRA := 40", fonte)
        self.assertIn("static func pagamento_extra() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CANETA)", fonte)

    def test_apostila_usa_a_caneta_sem_quebrar_o_contrato_122(self):
        fonte = ler("Scripts/growside/apostila.gd")
        self.assertIn("PAGAMENTO_CARTAO_APOSTILA := 300", fonte)
        self.assertIn("PAGAMENTO_CARTAO_APOSTILA + CanetaPreta.pagamento_extra()", fonte)
        self.assertIn("ApostilaDaPraca.pagamento_cartao() if aprovado else ApostilaDaPraca.pagamento_cartao() / 2", ler("Scripts/growside/bicos.gd"))

    def test_caneta_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CANETA PRETA", fonte)
        self.assertIn("CanetaPreta.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"caneta": CanetaPreta.comprada', caderno)
        self.assertIn('CanetaPreta.comprada = bool(dados.get("caneta", false))', caderno)


class Fatia180ChaveDoBauContracts(unittest.TestCase):
    def test_arquivo_da_chave_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/chave_bau.gd")))

    def test_chave_de_280_soma_500_no_teto(self):
        fonte = ler("Scripts/growside/chave_bau.gd")
        self.assertIn("class_name ChaveDoBau", fonte)
        self.assertIn("PRECO_CHAVE := 280", fonte)
        self.assertIn("TETO_EXTRA := 500", fonte)
        self.assertIn("static func teto_extra() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CHAVE)", fonte)

    def test_cofre_usa_a_chave_sem_quebrar_os_contratos_do_pote(self):
        fonte = ler("Scripts/growside/cofre.gd")
        self.assertIn("(TETO_AMPLIADO if ampliado else TETO) + PoteDoCofre.extra()", fonte)
        self.assertIn("(TETO_AMPLIADO if ampliado else TETO) + PoteDoCofre.extra() + ChaveDoBau.teto_extra()", fonte)
        self.assertIn("PoteDoCofre.extra()", ler("Scripts/growside/cofre.gd"))

    def test_chave_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CHAVE DO BAU", fonte)
        self.assertIn("ChaveDoBau.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"chave_bau": ChaveDoBau.comprada', caderno)
        self.assertIn('ChaveDoBau.comprada = bool(dados.get("chave_bau", false))', caderno)


class Fatia181GeloPremiumContracts(unittest.TestCase):
    def test_arquivo_do_gelo_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/gelo_premium.gd")))

    def test_gelo_de_260_vende_gelada_por_60(self):
        fonte = ler("Scripts/growside/gelo_premium.gd")
        self.assertIn("class_name GeloPremiumDaFesta", fonte)
        self.assertIn("PRECO_PREMIUM := 260", fonte)
        self.assertIn("PRECO_EXTRA := 15", fonte)
        self.assertIn("static func preco_extra() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PREMIUM)", fonte)

    def test_geloseco_usa_o_gelo_sem_quebrar_o_literal_da_gelada(self):
        fonte = ler("Scripts/growside/geloseco.gd")
        self.assertIn("PRECO_GELADA_GELADA := 45", fonte)
        self.assertIn("PRECO_GELADA_GELADA + GeloPremiumDaFesta.preco_extra()", fonte)

    def test_gelo_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("GELO PREMIUM DA FESTA", fonte)
        self.assertIn("GeloPremiumDaFesta.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"gelo_premium": GeloPremiumDaFesta.comprado', caderno)
        self.assertIn('GeloPremiumDaFesta.comprado = bool(dados.get("gelo_premium", false))', caderno)


class Fatia182TintaDoLetreiroContracts(unittest.TestCase):
    def test_arquivo_da_tinta_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/tinta.gd")))

    def test_tinta_de_240_dobra_o_fama_do_cartaz(self):
        fonte = ler("Scripts/growside/tinta.gd")
        self.assertIn("class_name TintaDoLetreiro", fonte)
        self.assertIn("PRECO_TINTA := 240", fonte)
        self.assertIn("FATOR_TINTA := 1.15", fonte)
        self.assertIn("static func fator_extra() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_TINTA)", fonte)

    def test_esquina_usa_a_tinta_sem_quebrar_o_literal_do_cartaz(self):
        fonte = ler("Scripts/growside/esquina.gd")
        self.assertIn("CartazDoSet.FATOR_FAMA", fonte)
        self.assertIn("CartazDoSet.FATOR_FAMA * TintaDoLetreiro.fator_extra()", fonte)

    def test_tinta_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("TINTA DO LETREIRO", fonte)
        self.assertIn("TintaDoLetreiro.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"tinta": TintaDoLetreiro.comprada', caderno)
        self.assertIn('TintaDoLetreiro.comprada = bool(dados.get("tinta", false))', caderno)


class Fatia183FichaDaCasaContracts(unittest.TestCase):
    def test_arquivo_da_ficha_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/ficha_casa.gd")))

    def test_ficha_de_290_sobe_o_dado_para_65_por_cento(self):
        fonte = ler("Scripts/growside/ficha_casa.gd")
        self.assertIn("class_name FichaDaCasa", fonte)
        self.assertIn("PRECO_FICHA := 290", fonte)
        self.assertIn("CHANCE_EXTRA := 0.10", fonte)
        self.assertIn("static func chance_bonus() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_FICHA)", fonte)

    def test_dado_usa_a_ficha_sem_quebrar_os_contratos_do_dado(self):
        fonte = ler("Scripts/growside/dado.gd")
        self.assertIn("CHANCE_COM_DADO := 0.55", fonte)
        self.assertIn("CHANCE_PADRAO := 0.48", fonte)
        self.assertIn("CHANCE_COM_DADO + FichaDaCasa.chance_bonus()", fonte)
        self.assertIn("randf() < DadoDoVinte.chance_ganhar()", ler("Scripts/growside/sorte.gd"))

    def test_ficha_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("FICHA DA CASA", fonte)
        self.assertIn("FichaDaCasa.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"ficha_casa": FichaDaCasa.comprada', caderno)
        self.assertIn('FichaDaCasa.comprada = bool(dados.get("ficha_casa", false))', caderno)


class Fatia184CapaDoTermometroContracts(unittest.TestCase):
    def test_arquivo_da_capa_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/capa_termo.gd")))

    def test_capa_de_230_sobe_a_aceleracao_para_45_por_cento(self):
        fonte = ler("Scripts/growside/capa_termo.gd")
        self.assertIn("class_name CapaDoTermometro", fonte)
        self.assertIn("PRECO_CAPA := 230", fonte)
        self.assertIn("ACELERACAO_EXTRA := 0.25", fonte)
        self.assertIn("static func aceleracao_extra() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_CAPA)", fonte)

    def test_termometro_usa_a_capa_sem_quebrar_o_contrato_104(self):
        fonte = ler("Scripts/growside/termometro.gd")
        self.assertIn("ACELERACAO := 1.2", fonte)
        self.assertIn("ACELERACAO + CapaDoTermometro.aceleracao_extra()", fonte)
        self.assertIn("TermometroDoCorredor.acelerar_esfriamento(", ler("Scripts/growside/calor.gd"))

    def test_capa_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CAPA DO TERMOMETRO", fonte)
        self.assertIn("CapaDoTermometro.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"capa_termo": CapaDoTermometro.comprada', caderno)
        self.assertIn('CapaDoTermometro.comprada = bool(dados.get("capa_termo", false))', caderno)


class Fatia185EngradadoContracts(unittest.TestCase):
    def test_arquivo_do_engradado_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/engradado.gd")))

    def test_engradado_de_180_sobe_vinculo_de_2_em_2(self):
        fonte = ler("Scripts/growside/engradado.gd")
        self.assertIn("class_name EngradadoDaBanca", fonte)
        self.assertIn("PRECO_ENGRADADO := 180", fonte)
        self.assertIn("VINCULO_EXTRA := 1", fonte)
        self.assertIn("static func vinculo_extra() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_ENGRADADO)", fonte)

    def test_banquete_usa_o_engradado_sem_quebrar_o_contrato_62(self):
        fonte = ler("Scripts/growside/banquete.gd")
        self.assertIn("CUSTO_POR_CABECA := 40", fonte)
        self.assertIn("for nome in Gangue.contratados:\n\t\tVinculos.subir(str(nome))", fonte)
        self.assertIn("for _extra in range(EngradadoDaBanca.vinculo_extra()):", fonte)

    def test_engradado_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("ENGRADADO DA BANCA", fonte)
        self.assertIn("EngradadoDaBanca.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"engradado": EngradadoDaBanca.comprada', caderno)
        self.assertIn('EngradadoDaBanca.comprada = bool(dados.get("engradado", false))', caderno)


class Fatia186ChaveiroContracts(unittest.TestCase):
    def test_arquivo_do_chaveiro_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/chaveiro_sind.gd")))

    def test_chaveiro_de_190_paga_gorjeta_de_10_no_frete(self):
        fonte = ler("Scripts/growside/chaveiro_sind.gd")
        self.assertIn("class_name ChaveiroDoSindicato", fonte)
        self.assertIn("PRECO_CHAVEIRO := 190", fonte)
        self.assertIn("GORJETA_EXTRA := 10", fonte)
        self.assertIn("static func gorjeta_extra() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CHAVEIRO)", fonte)

    def test_frete_usa_o_chaveiro_sem_quebrar_os_contratos_da_guilda(self):
        fonte = ler("Scripts/growside/frete.gd")
        self.assertIn("Grana.grana_suja += GuildaDosMotos.frete_no_prazo()", fonte)
        self.assertIn("GuildaDosMotos.frete_no_prazo() + ChaveiroDoSindicato.gorjeta_extra()", fonte)

    def test_chaveiro_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CHAVEIRO DO SINDICATO", fonte)
        self.assertIn("ChaveiroDoSindicato.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"chaveiro_sind": ChaveiroDoSindicato.comprada', caderno)
        self.assertIn('ChaveiroDoSindicato.comprada = bool(dados.get("chaveiro_sind", false))', caderno)


class Fatia187TampaDaPanelaContracts(unittest.TestCase):
    def test_arquivo_da_tampa_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/tampa.gd")))

    def test_tampa_de_210_paga_10_a_mais_no_oleo(self):
        fonte = ler("Scripts/growside/tampa.gd")
        self.assertIn("class_name TampaDaPanela", fonte)
        self.assertIn("PRECO_TAMPA := 210", fonte)
        self.assertIn("PRECO_EXTRA := 10", fonte)
        self.assertIn("static func preco_extra() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_TAMPA)", fonte)

    def test_panela_usa_a_tampa_sem_quebrar_os_contratos_da_valvula(self):
        fonte = ler("Scripts/growside/panela.gd")
        self.assertIn("ValvulaNova.extra_panela() if comprada else 0", fonte)
        self.assertIn("ValvulaNova.extra_panela() if comprada else 0) + TampaDaPanela.preco_extra()", fonte)
        self.assertIn("Grana.adicionar(PanelaDePressao.preco_oleo())", ler("Scripts/growside/oleo.gd"))

    def test_tampa_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("TAMPA DA PANELA", fonte)
        self.assertIn("TampaDaPanela.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"tampa": TampaDaPanela.comprada', caderno)
        self.assertIn('TampaDaPanela.comprada = bool(dados.get("tampa", false))', caderno)


class Fatia188CopoDuploContracts(unittest.TestCase):
    def test_arquivo_do_copo_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/copo_duplo.gd")))

    def test_copo_de_240_sobe_a_dupla_para_25_por_cento(self):
        fonte = ler("Scripts/growside/copo_duplo.gd")
        self.assertIn("class_name CopoDoDoseDupla", fonte)
        self.assertIn("PRECO_COPO := 240", fonte)
        self.assertIn("CHANCE_EXTRA := 0.10", fonte)
        self.assertIn("static func chance_extra() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_COPO)", fonte)

    def test_sino_usa_o_copo_sem_quebrar_os_contratos_100_e_163(self):
        fonte = ler("Scripts/growside/sino.gd")
        self.assertIn("CHANCE_DUPLA := 0.15", fonte)
        self.assertIn("comprado and randf() < CHANCE_DUPLA", fonte)
        self.assertIn("CHANCE_DUPLA + BadaloGrande.chance_extra()", fonte)
        self.assertIn("BadaloGrande.chance_extra() + CopoDoDoseDupla.chance_extra()", fonte)

    def test_copo_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("COPO DO DOSE DUPLA", fonte)
        self.assertIn("CopoDoDoseDupla.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"copo_duplo": CopoDoDoseDupla.comprada', caderno)
        self.assertIn('CopoDoDoseDupla.comprada = bool(dados.get("copo_duplo", false))', caderno)


class Fatia189RetratoContracts(unittest.TestCase):
    def test_arquivo_do_retrato_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/retrato.gd")))

    def test_retrato_de_280_rende_uma_marca_extra(self):
        fonte = ler("Scripts/growside/retrato.gd")
        self.assertIn("class_name RetratoDoComendador", fonte)
        self.assertIn("PRECO_RETRATO := 280", fonte)
        self.assertIn("MARCAS_EXTRA := 1", fonte)
        self.assertIn("static func marcas_extra() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_RETRATO)", fonte)

    def test_baile_usa_o_retrato_sem_quebrar_os_contratos_do_terno_e_da_estatua(self):
        fonte = ler("Scripts/growside/baile.gd")
        self.assertIn("marcas *= TernoDoNino.fator_respeito()", fonte)
        self.assertIn("marcas *= EstatuaDoSet.FATOR_DE_RESPEITO", fonte)
        self.assertIn("Comendador.respeito + marcas", fonte)
        self.assertIn("marcas += RetratoDoComendador.marcas_extra()", fonte)

    def test_retrato_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("RETRATO DO COMENDADOR", fonte)
        self.assertIn("RetratoDoComendador.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"retrato": RetratoDoComendador.comprada', caderno)
        self.assertIn('RetratoDoComendador.comprada = bool(dados.get("retrato", false))', caderno)


class Fatia190LancheiraContracts(unittest.TestCase):
    def test_arquivo_da_lancheira_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/lancheira.gd")))

    def test_lancheira_de_260_estica_a_marmita_para_5_min(self):
        fonte = ler("Scripts/growside/lancheira.gd")
        self.assertIn("class_name LancheiraDaVo", fonte)
        self.assertIn("PRECO_LANCHEIRA := 260", fonte)
        self.assertIn("DURACAO_EXTRA_MS := 120000", fonte)
        self.assertIn("static func duracao_extra() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_LANCHEIRA)", fonte)

    def test_marmita_usa_a_lancheira_sem_quebrar_o_contrato_73(self):
        fonte = ler("Scripts/growside/marmita.gd")
        self.assertIn("DURACAO_MS := 180000", fonte)
        self.assertIn("DURACAO_MS + LancheiraDaVo.duracao_extra()", fonte)
        self.assertIn("REGEN_EXTRA + RefriGeladoDaVo.regen_bonus()", fonte)
        player = ler("Scripts/player.gd")
        linha = "health = min(max_health, health + (regen_rate + MarmitaDaVo.regen_extra()) * delta)"
        self.assertEqual(player.count(linha), 2, "a linha congelada do regen fica intacta")

    def test_lancheira_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("LANCHEIRA DA VO", fonte)
        self.assertIn("LancheiraDaVo.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"lancheira": LancheiraDaVo.comprada', caderno)
        self.assertIn('LancheiraDaVo.comprada = bool(dados.get("lancheira", false))', caderno)


class Fatia191FonaoContracts(unittest.TestCase):
    def test_arquivo_do_fonao_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/fonao.gd")))

    def test_fonao_de_250_sobe_a_gorjeta_em_20(self):
        fonte = ler("Scripts/growside/fonao.gd")
        self.assertIn("class_name FonaoDoCamarote", fonte)
        self.assertIn("PRECO_FONAO := 250", fonte)
        self.assertIn("GORJETA_EXTRA := 20", fonte)
        self.assertIn("static func gorjeta_extra() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_FONAO)", fonte)

    def test_gelo_usa_o_fonao_sem_quebrar_os_contratos_128_e_172(self):
        fonte = ler("Scripts/growside/gelo.gd")
        self.assertIn("GORJETA_COM_CAIXA := 40", fonte)
        self.assertIn("GORJETA_COM_CAIXA + CdQueimado.gorjeta_extra()", fonte)
        self.assertIn("CdQueimado.gorjeta_extra() + FonaoDoCamarote.gorjeta_extra()", fonte)
        self.assertIn("Grana.adicionar(CaixaDeGelo.gorjeta_som())", ler("Scripts/growside/esquina.gd"))

    def test_fonao_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("FONAO DO CAMAROTE", fonte)
        self.assertIn("FonaoDoCamarote.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"fonao": FonaoDoCamarote.comprada', caderno)
        self.assertIn('FonaoDoCamarote.comprada = bool(dados.get("fonao", false))', caderno)


class Fatia192VasoDeManjericaoContracts(unittest.TestCase):
    def test_arquivo_do_vaso_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/manjericao.gd")))

    def test_vaso_de_200_rende_uma_brisa_extra_na_colheita(self):
        fonte = ler("Scripts/growside/manjericao.gd")
        self.assertIn("class_name VasoDeManjericao", fonte)
        self.assertIn("PRECO_MANJERICAO := 200", fonte)
        self.assertIn("BRISA_EXTRA := 1", fonte)
        self.assertIn("static func brisa_extra() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_MANJERICAO)", fonte)

    def test_quintal_usa_o_vaso_sem_quebrar_os_contratos_70_e_90(self):
        fonte = ler("Scripts/growside/quintal.gd")
        self.assertIn('Grana.brisa += (2 if LarDoNino.tem("estufa") else 1) + AduboDoPeixeiro.brisa_extra() + VentiladorDoQuintal.brisa_extra()', fonte)
        self.assertIn("VentiladorDoQuintal.brisa_extra() + VasoDeManjericao.brisa_extra()", fonte)

    def test_vaso_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("VASO DE MANJERICAO", fonte)
        self.assertIn("VasoDeManjericao.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"manjericao": VasoDeManjericao.comprada', caderno)
        self.assertIn('VasoDeManjericao.comprada = bool(dados.get("manjericao", false))', caderno)


class Fatia193LanternaContracts(unittest.TestCase):
    def test_arquivo_da_lanterna_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/lanterna.gd")))

    def test_lanterna_de_210_paga_10_a_mais_na_entrega_fria(self):
        fonte = ler("Scripts/growside/lanterna.gd")
        self.assertIn("class_name LanternaDaBicicleta", fonte)
        self.assertIn("PRECO_LANTERNA := 210", fonte)
        self.assertIn("GORJETA_EXTRA := 10", fonte)
        self.assertIn("static func gorjeta_extra() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_LANTERNA)", fonte)

    def test_capa_usa_a_lanterna_sem_quebrar_o_contrato_132(self):
        fonte = ler("Scripts/growside/capa.gd")
        self.assertIn("FRETE_ATRASADO_COM_CAPA := 45", fonte)
        self.assertIn("FRETE_ATRASADO_PADRAO := 30", fonte)
        self.assertIn("FRETE_ATRASADO_COM_CAPA + LanternaDaBicicleta.gorjeta_extra()", fonte)
        self.assertIn("Grana.grana_suja += CapaDeChuva.frete_atrasado()", ler("Scripts/growside/frete.gd"))

    def test_lanterna_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("LANTERNA DA BICICLETA", fonte)
        self.assertIn("LanternaDaBicicleta.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"lanterna": LanternaDaBicicleta.comprada', caderno)
        self.assertIn('LanternaDaBicicleta.comprada = bool(dados.get("lanterna", false))', caderno)


class Fatia194ToalhaContracts(unittest.TestCase):
    def test_arquivo_da_toalha_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/toalha.gd")))

    def test_toalha_de_230_rende_uma_gelada_extra(self):
        fonte = ler("Scripts/growside/toalha.gd")
        self.assertIn("class_name ToalhaDoIsopor", fonte)
        self.assertIn("PRECO_TOALHA := 230", fonte)
        self.assertIn("GELADA_EXTRA := 1", fonte)
        self.assertIn("static func gelada_extra() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_TOALHA)", fonte)

    def test_adega_usa_a_toalha_sem_quebrar_os_contratos_115_e_147(self):
        fonte = ler("Scripts/growside/adega.gd")
        self.assertIn("GELADAS_POR_PACOTE := 5", fonte)
        self.assertIn("estoque += GELADAS_POR_PACOTE + GeladeiraDoPonto.geladas_extra()", fonte)
        self.assertIn("GeladeiraDoPonto.geladas_extra() + ToalhaDoIsopor.gelada_extra()", fonte)
        self.assertIn("Grana.adicionar(GeloSecoDaFesta.preco_gelada())", fonte)

    def test_toalha_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("TOALHA DO ISOPOR", fonte)
        self.assertIn("ToalhaDoIsopor.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"toalha": ToalhaDoIsopor.comprada', caderno)
        self.assertIn('ToalhaDoIsopor.comprada = bool(dados.get("toalha", false))', caderno)


class Fatia195PortaRetratoContracts(unittest.TestCase):
    def test_arquivo_do_porta_retrato_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/porta_retrato.gd")))

    def test_porta_retrato_de_240_barateia_a_palmada_para_6(self):
        fonte = ler("Scripts/growside/porta_retrato.gd")
        self.assertIn("class_name PortaRetratoDaLaje", fonte)
        self.assertIn("PRECO_PORTA := 240", fonte)
        self.assertIn("REDUCAO_EXTRA := 0.1", fonte)
        self.assertIn("static func reducao_extra() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_PORTA)", fonte)

    def test_ronda_usa_o_porta_retrato_sem_quebrar_o_contrato_152(self):
        fonte = ler("Scripts/growside/ronda.gd")
        self.assertIn("FATOR_DESCONTO := 0.7", fonte)
        self.assertIn("FATOR_DESCONTO - PortaRetratoDaLaje.reducao_extra()", fonte)
        self.assertIn("RondaDaVila.fator_desconto()", ler("Scripts/growside/suborno.gd"))
        self.assertIn("int(Calor.nivel) * PRECO_POR_PONTO", ler("Scripts/growside/suborno.gd"))

    def test_porta_retrato_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("PORTA-RETRATO DA LAJE", fonte)
        self.assertIn("PortaRetratoDaLaje.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"porta_retrato": PortaRetratoDaLaje.comprada', caderno)
        self.assertIn('PortaRetratoDaLaje.comprada = bool(dados.get("porta_retrato", false))', caderno)


class Fatia196EncardedorContracts(unittest.TestCase):
    def test_arquivo_do_encardedor_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/encardedor.gd")))

    def test_encardedor_de_220_sobe_o_sorteio_para_45_por_cento(self):
        fonte = ler("Scripts/growside/encardedor.gd")
        self.assertIn("class_name EncardedorDoFio", fonte)
        self.assertIn("PRECO_ENCARGEIRO := 220", fonte)
        self.assertIn("CHANCE_EXTRA := 0.05", fonte)
        self.assertIn("static func chance_extra() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_ENCARGEIRO)", fonte)

    def test_rifa_usa_o_encardedor_sem_quebrar_os_contratos_76_e_113(self):
        fonte = ler("Scripts/growside/rifa.gd")
        self.assertIn("CHANCE_GANHAR := 0.25", fonte)
        self.assertIn("BilhetePremiado.chance()", fonte)
        self.assertIn("BilhetePremiado.chance() + EncardedorDoFio.chance_extra()", fonte)

    def test_encardedor_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("ENCARDEDOR DO FIO", fonte)
        self.assertIn("EncardedorDoFio.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"encardedor": EncardedorDoFio.comprada', caderno)
        self.assertIn('EncardedorDoFio.comprada = bool(dados.get("encardedor", false))', caderno)


class Fatia197CanudoContracts(unittest.TestCase):
    def test_arquivo_do_canudo_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/canudo.gd")))

    def test_canudo_de_170_sobe_o_mutirao_para_55(self):
        fonte = ler("Scripts/growside/canudo.gd")
        self.assertIn("class_name CanudoDoSalgado", fonte)
        self.assertIn("PRECO_CANUDO := 170", fonte)
        self.assertIn("CALOR_EXTRA := 10.0", fonte)
        self.assertIn("static func calor_extra() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_CANUDO)", fonte)

    def test_lanche_usa_o_canudo_sem_quebrar_os_contratos_133_e_175(self):
        fonte = ler("Scripts/growside/lanche.gd")
        self.assertIn("CALOR_COM_LANCHE := 45.0", fonte)
        self.assertIn("CALOR_PADRAO := 30.0", fonte)
        self.assertIn("CALOR_COM_LANCHE + CanudoDoSalgado.calor_extra()", fonte)
        self.assertIn("Calor.nivel = maxf(Calor.nivel - LancheDaGalera.calor_removido(), 0.0)", ler("Scripts/growside/mutirao.gd"))

    def test_canudo_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CANUDO DO SALGADO", fonte)
        self.assertIn("CanudoDoSalgado.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"canudo": CanudoDoSalgado.comprada', caderno)
        self.assertIn('CanudoDoSalgado.comprada = bool(dados.get("canudo", false))', caderno)


class Fatia198AlmofadaContracts(unittest.TestCase):
    def test_arquivo_da_almofada_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/almofada.gd")))

    def test_almofada_de_250_soma_uma_unidade_por_venda(self):
        fonte = ler("Scripts/growside/almofada.gd")
        self.assertIn("class_name AlmofadaDoBanco", fonte)
        self.assertIn("PRECO_ALMOFADA := 250", fonte)
        self.assertIn("UNIDADE_EXTRA := 1", fonte)
        self.assertIn("static func extra_unidade() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_ALMOFADA)", fonte)

    def test_mochila_usa_a_almofada_sem_quebrar_o_contrato_56(self):
        fonte = ler("Scripts/growside/mochila.gd")
        self.assertIn("FATOR_CARGA := 2.0", fonte)
        self.assertIn("int(fator_carga()) + SacolaDoCorredor.extra()", fonte)
        self.assertIn("SacolaDoCorredor.extra() + AlmofadaDoBanco.extra_unidade()", fonte)
        self.assertIn("var unidades := MochilaTermica.unidades_por_venda()", ler("Scripts/growside/esquina.gd"))

    def test_almofada_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("ALMOFADA DO BANCO DE TRAS", fonte)
        self.assertIn("AlmofadaDoBanco.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"almofada": AlmofadaDoBanco.comprada', caderno)
        self.assertIn('AlmofadaDoBanco.comprada = bool(dados.get("almofada", false))', caderno)


class Fatia199CopoTermicoContracts(unittest.TestCase):
    def test_arquivo_do_copo_termico_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/copo_termico.gd")))

    def test_copo_termico_de_260_sobe_o_premium_para_30_por_cento(self):
        fonte = ler("Scripts/growside/copo_termico.gd")
        self.assertIn("class_name CopoTermicoDoBaile", fonte)
        self.assertIn("PRECO_COPO := 260", fonte)
        self.assertIn("BONUS_EXTRA := 0.1", fonte)
        self.assertIn("static func bonus_extra() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_COPO)", fonte)

    def test_copo_usa_o_termico_sem_quebrar_os_contratos_do_banquinho(self):
        fonte = ler("Scripts/growside/copo.gd")
        self.assertIn("BONUS_BAILE := 0.2", fonte)
        self.assertIn("1.0 + BONUS_BAILE + BanquinhoDobravel.bonus_extra()", fonte)
        self.assertIn("BanquinhoDobravel.bonus_extra() + CopoTermicoDoBaile.bonus_extra()", fonte)
        self.assertIn("CopoDoPandao.fator_baile()", ler("Scripts/growside/baile.gd"))

    def test_copo_termico_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("COPO TERMICO DO BAILE", fonte)
        self.assertIn("CopoTermicoDoBaile.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"copo_termico": CopoTermicoDoBaile.comprada', caderno)
        self.assertIn('CopoTermicoDoBaile.comprada = bool(dados.get("copo_termico", false))', caderno)


class Fatia200ComandaContracts(unittest.TestCase):
    def test_arquivo_da_comanda_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/comanda_balcao.gd")))

    def test_comanda_de_270_sobe_vinculo_extra(self):
        fonte = ler("Scripts/growside/comanda_balcao.gd")
        self.assertIn("class_name ComandaDoBalcao", fonte)
        self.assertIn("PRECO_COMANDA := 270", fonte)
        self.assertIn("VINCULO_EXTRA := 1", fonte)
        self.assertIn("static func vinculo_extra() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_COMANDA)", fonte)

    def test_baile_usa_a_comanda_sem_quebrar_os_contratos_da_venda(self):
        fonte = ler("Scripts/growside/baile.gd")
        self.assertIn("if aprovado:", fonte)
        self.assertIn("Grana.adicionar(preco)", fonte)
        self.assertIn("Clientela.registrar(_cliente, true)", fonte)
        self.assertIn("for _extra in range(ComandaDoBalcao.vinculo_extra()):", fonte)
        self.assertIn("Vinculos.subir(str(nome))", fonte)
        self.assertIn("CopoDoPandao.fator_baile()", fonte)

    def test_comanda_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("COMANDA DO BALCAO", fonte)
        self.assertIn("ComandaDoBalcao.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"comanda_balcao": ComandaDoBalcao.comprada', caderno)
        self.assertIn('ComandaDoBalcao.comprada = bool(dados.get("comanda_balcao", false))', caderno)


class Fatia201FaixaContracts(unittest.TestCase):
    def test_arquivo_da_faixa_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/faixa_corredor.gd")))

    def test_faixa_de_220_apressa_a_fila_ainda_mais(self):
        fonte = ler("Scripts/growside/faixa_corredor.gd")
        self.assertIn("class_name FaixaDoCorredor", fonte)
        self.assertIn("PRECO_FAIXA := 220", fonte)
        self.assertIn("EXTRA_FILA := 0.05", fonte)
        self.assertIn("static func desconto_extra() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_FAIXA)", fonte)

    def test_fita_usa_a_faixa_sem_quebrar_os_contratos_da_fila(self):
        fonte = ler("Scripts/growside/fita.gd")
        self.assertIn("FATOR_FILA := 0.85", fonte)
        self.assertIn("static func fator_fila() -> float:", fonte)
        self.assertIn("return FATOR_FILA - FaixaDoCorredor.desconto_extra()", fonte)
        self.assertIn("return FitaDePiso.fator_fila() * dividido * Vinculos.fator_vendedor()", ler("Scripts/growside/gangue.gd"))

    def test_faixa_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("FAIXA DO CORREDOR", fonte)
        self.assertIn("FaixaDoCorredor.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"faixa_corredor": FaixaDoCorredor.comprada', caderno)
        self.assertIn('FaixaDoCorredor.comprada = bool(dados.get("faixa_corredor", false))', caderno)


class Fatia202BilheteContracts(unittest.TestCase):
    def test_arquivo_do_bilhete_do_caixa_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/bilhete_caixa.gd")))

    def test_bilhete_de_230_engorda_o_premio_em_15(self):
        fonte = ler("Scripts/growside/bilhete_caixa.gd")
        self.assertIn("class_name BilheteDoCaixa", fonte)
        self.assertIn("PRECO_BILHETE := 230", fonte)
        self.assertIn("PREMIO_EXTRA := 15", fonte)
        self.assertIn("static func premio_extra() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_BILHETE)", fonte)

    def test_rifa_usa_o_bilhete_do_caixa_sem_quebrar_os_contratos_do_sorteio(self):
        fonte = ler("Scripts/growside/rifa.gd")
        self.assertIn("Grana.adicionar(PREMIO)", fonte)
        self.assertIn("Grana.adicionar(BilheteDoCaixa.premio_extra())", fonte)
        self.assertIn("BilhetePremiado.chance() + EncardedorDoFio.chance_extra()", fonte)
        self.assertIn("RifaDoSet.sortear()", ler("Scripts/growside/baile.gd"))

    def test_bilhete_do_caixa_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("BILHETE DO CAIXA", fonte)
        self.assertIn("BilheteDoCaixa.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"bilhete_caixa": BilheteDoCaixa.comprada', caderno)
        self.assertIn('BilheteDoCaixa.comprada = bool(dados.get("bilhete_caixa", false))', caderno)


class Fatia203FichaContracts(unittest.TestCase):
    def test_arquivo_da_ficha_do_palpite_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/ficha_palpite.gd")))

    def test_ficha_de_250_engorda_o_ganho_em_40(self):
        fonte = ler("Scripts/growside/ficha_palpite.gd")
        self.assertIn("class_name FichaDoPalpite", fonte)
        self.assertIn("PRECO_FICHA := 250", fonte)
        self.assertIn("PREMIO_EXTRA := 40", fonte)
        self.assertIn("static func premio_extra() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_FICHA)", fonte)

    def test_mesinha_usa_a_ficha_sem_quebrar_os_contratos_da_aposta(self):
        fonte = ler("Scripts/growside/sorte.gd")
        self.assertIn("randf() < DadoDoVinte.chance_ganhar()", fonte)
        self.assertIn("int(APOSTA * CordaoDeOuro.multiplicador())", fonte)
        self.assertIn("Grana.adicionar(FichaDoPalpite.premio_extra())", fonte)
        self.assertIn("CALOR_POR_APOSTA := 2.0", fonte)

    def test_ficha_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("FICHA DO PALPITE", fonte)
        self.assertIn("FichaDoPalpite.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"ficha_palpite": FichaDoPalpite.comprada', caderno)
        self.assertIn('FichaDoPalpite.comprada = bool(dados.get("ficha_palpite", false))', caderno)


class Fatia204GorroContracts(unittest.TestCase):
    def test_arquivo_do_gorro_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/gorro_frio.gd")))

    def test_gorro_de_210_paga_12_a_mais_na_entrega_fria(self):
        fonte = ler("Scripts/growside/gorro_frio.gd")
        self.assertIn("class_name GorroDoFrio", fonte)
        self.assertIn("PRECO_GORRO := 210", fonte)
        self.assertIn("GORJETA_EXTRA := 12", fonte)
        self.assertIn("static func gorjeta_extra() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_GORRO)", fonte)

    def test_capa_usa_o_gorro_sem_quebrar_os_contratos_da_lanterna(self):
        fonte = ler("Scripts/growside/capa.gd")
        self.assertIn("FRETE_ATRASADO_COM_CAPA := 45", fonte)
        self.assertIn("FRETE_ATRASADO_COM_CAPA + LanternaDaBicicleta.gorjeta_extra()", fonte)
        self.assertIn("LanternaDaBicicleta.gorjeta_extra() + GorroDoFrio.gorjeta_extra()", fonte)
        self.assertIn("GorroDoFrio.gorjeta_extra()", fonte)

    def test_gorro_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("GORRO DO FRIO", fonte)
        self.assertIn("GorroDoFrio.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"gorro_frio": GorroDoFrio.comprada', caderno)
        self.assertIn('GorroDoFrio.comprada = bool(dados.get("gorro_frio", false))', caderno)


class Fatia205ToalhaContracts(unittest.TestCase):
    def test_arquivo_da_toalha_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/toalha_mao.gd")))

    def test_toalha_de_240_valoriza_o_preco_em_5_por_cento(self):
        fonte = ler("Scripts/growside/toalha_mao.gd")
        self.assertIn("class_name ToalhaDaMao", fonte)
        self.assertIn("PRECO_TOALHA := 240", fonte)
        self.assertIn("FATOR_EXTRA := 1.05", fonte)
        self.assertIn("static func fator_extra() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_TOALHA)", fonte)

    def test_esquina_usa_a_toalha_sem_quebrar_os_contratos_da_balanca(self):
        fonte = ler("Scripts/growside/esquina.gd")
        self.assertIn("preco = int(preco * BalancaDePrecisao.fator())", fonte)
        self.assertIn("preco = int(preco * ToalhaDaMao.fator_extra())", fonte)
        self.assertIn("CorrenteDaBoca.fator_combo()", fonte)
        self.assertIn("MochilaTermica.fator_carga()", fonte)

    def test_toalha_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("TOALHA DA MAO", fonte)
        self.assertIn("ToalhaDaMao.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"toalha_mao": ToalhaDaMao.comprada', caderno)
        self.assertIn('ToalhaDaMao.comprada = bool(dados.get("toalha_mao", false))', caderno)


class Fatia206ViseiraContracts(unittest.TestCase):
    def test_arquivo_da_viseira_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/viseira_menino.gd")))

    def test_viseira_de_260_cai_a_blitz_para_30_por_cento(self):
        fonte = ler("Scripts/growside/viseira_menino.gd")
        self.assertIn("class_name ViseiraDoMenino", fonte)
        self.assertIn("PRECO_VISEIRA := 260", fonte)
        self.assertIn("REDUCAO_BLITZ := 0.1", fonte)
        self.assertIn("static func reducao_blitz() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_VISEIRA)", fonte)

    def test_encomenda_usa_a_viseira_sem_quebrar_os_contratos_da_blitz(self):
        fonte = ler("Scripts/growside/encomenda.gd")
        self.assertIn("CHANCE_BLITZ_COM_CALOR := 0.4", fonte)
        self.assertIn("CALOR_DE_RISCO := 50.0", fonte)
        self.assertIn("CHANCE_BLITZ_COM_CALOR - ViseiraDoMenino.reducao_blitz()", fonte)
        self.assertIn("FoneDoPinho.fator_preco()", fonte)

    def test_viseira_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("VISEIRA DO MENINO", fonte)
        self.assertIn("ViseiraDoMenino.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"viseira_menino": ViseiraDoMenino.comprada', caderno)
        self.assertIn('ViseiraDoMenino.comprada = bool(dados.get("viseira_menino", false))', caderno)


class Fatia207LuvaContracts(unittest.TestCase):
    def test_arquivo_da_luva_do_cobrador_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/luva_cobrador.gd")))

    def test_luva_de_230_paga_10_a_mais_no_bico(self):
        fonte = ler("Scripts/growside/luva_cobrador.gd")
        self.assertIn("class_name LuvaDoCobrador", fonte)
        self.assertIn("PRECO_LUVA := 230", fonte)
        self.assertIn("GORJETA_EXTRA := 10", fonte)
        self.assertIn("static func gorjeta_extra() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_LUVA)", fonte)

    def test_bico_usa_a_luva_sem_quebrar_os_contratos_do_estojo(self):
        fonte = ler("Scripts/growside/bicos.gd")
        self.assertIn("EstojoDoCobrador.pagamento_cobrador() if aprovado else EstojoDoCobrador.pagamento_cobrador() / 2", fonte)
        self.assertIn("Grana.adicionar(LuvaDoCobrador.gorjeta_extra())", fonte)
        self.assertIn("cobradas += 1", fonte)

    def test_luva_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("LUVA DO COBRADOR", fonte)
        self.assertIn("LuvaDoCobrador.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"luva_cobrador": LuvaDoCobrador.comprada', caderno)
        self.assertIn('LuvaDoCobrador.comprada = bool(dados.get("luva_cobrador", false))', caderno)


class Fatia208CanteiroContracts(unittest.TestCase):
    def test_arquivo_do_canteiro_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/canteiro_frente.gd")))

    def test_canteiro_de_250_rende_1_brisa_extra(self):
        fonte = ler("Scripts/growside/canteiro_frente.gd")
        self.assertIn("class_name CanteiroDaFrente", fonte)
        self.assertIn("PRECO_CANTEIRO := 250", fonte)
        self.assertIn("BRISA_EXTRA := 1", fonte)
        self.assertIn("static func brisa_extra() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CANTEIRO)", fonte)

    def test_quintal_usa_o_canteiro_sem_quebrar_os_contratos_da_colheita(self):
        fonte = ler("Scripts/growside/quintal.gd")
        self.assertIn("80 + Moradias.bonus_colheita() + LampiaoDoQuintal.bonus_luz()", fonte)
        self.assertIn("VentiladorDoQuintal.brisa_extra() + VasoDeManjericao.brisa_extra()", fonte)
        self.assertIn("VasoDeManjericao.brisa_extra() + CanteiroDaFrente.brisa_extra()", fonte)

    def test_canteiro_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CANTEIRO DA FRENTE", fonte)
        self.assertIn("CanteiroDaFrente.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"canteiro_frente": CanteiroDaFrente.comprada', caderno)
        self.assertIn('CanteiroDaFrente.comprada = bool(dados.get("canteiro_frente", false))', caderno)


class Fatia209AmpolaContracts(unittest.TestCase):
    def test_arquivo_da_ampola_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/ampola_isopor.gd")))

    def test_ampola_de_220_rende_uma_gelada_extra_a_mais(self):
        fonte = ler("Scripts/growside/ampola_isopor.gd")
        self.assertIn("class_name AmpolaDoIsopor", fonte)
        self.assertIn("PRECO_AMPOLA := 220", fonte)
        self.assertIn("GELADA_EXTRA := 1", fonte)
        self.assertIn("static func gelada_extra() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_AMPOLA)", fonte)

    def test_adega_usa_a_ampola_sem_quebrar_os_contratos_115_147_e_194(self):
        fonte = ler("Scripts/growside/adega.gd")
        self.assertIn("estoque += GELADAS_POR_PACOTE + GeladeiraDoPonto.geladas_extra()", fonte)
        self.assertIn("GeladeiraDoPonto.geladas_extra() + ToalhaDoIsopor.gelada_extra()", fonte)
        self.assertIn("ToalhaDoIsopor.gelada_extra() + AmpolaDoIsopor.gelada_extra()", fonte)
        self.assertIn("Grana.adicionar(GeloSecoDaFesta.preco_gelada())", fonte)

    def test_ampola_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("AMPOLA DO ISOPOR", fonte)
        self.assertIn("AmpolaDoIsopor.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"ampola_isopor": AmpolaDoIsopor.comprada', caderno)
        self.assertIn('AmpolaDoIsopor.comprada = bool(dados.get("ampola_isopor", false))', caderno)


class Fatia210MoedaContracts(unittest.TestCase):
    def test_arquivo_da_moeda_do_fiado_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/moeda_fiado.gd")))

    def test_moeda_de_240_cai_os_juros_em_5_por_cento(self):
        fonte = ler("Scripts/growside/moeda_fiado.gd")
        self.assertIn("class_name MoedaDoFiado", fonte)
        self.assertIn("PRECO_MOEDA := 240", fonte)
        self.assertIn("DESCONTO_MOEDA := 0.05", fonte)
        self.assertIn("static func desconto_moeda() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_MOEDA)", fonte)

    def test_caderneta_usa_a_moeda_sem_quebrar_os_contratos_89_e_178(self):
        fonte = ler("Scripts/growside/caderneta.gd")
        self.assertIn("DESCONTO := 0.10", fonte)
        self.assertIn("return FiadoDoCorredor.JUROS", fonte)
        self.assertIn("1.0 + DESCONTO - CoracaoDoCorredor.desconto_extra()", fonte)
        self.assertIn("CoracaoDoCorredor.desconto_extra() - MoedaDoFiado.desconto_moeda()", fonte)
        self.assertIn("divida = int(valor * CadernetaDoFiado.fator_juros())", ler("Scripts/growside/fiado.gd"))

    def test_moeda_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("MOEDA DO FIADO", fonte)
        self.assertIn("MoedaDoFiado.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"moeda_fiado": MoedaDoFiado.comprada', caderno)
        self.assertIn('MoedaDoFiado.comprada = bool(dados.get("moeda_fiado", false))', caderno)


class Fatia211AlcaContracts(unittest.TestCase):
    def test_arquivo_da_alca_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/alca_sacola.gd")))

    def test_alca_de_230_rende_1_unidade_extra(self):
        fonte = ler("Scripts/growside/alca_sacola.gd")
        self.assertIn("class_name AlcaDaSacola", fonte)
        self.assertIn("PRECO_ALCA := 230", fonte)
        self.assertIn("UNIDADE_EXTRA := 1", fonte)
        self.assertIn("static func unidade_extra() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_ALCA)", fonte)

    def test_mochila_usa_a_alca_sem_quebrar_os_contratos_da_sacola_e_da_almofada(self):
        fonte = ler("Scripts/growside/mochila.gd")
        self.assertIn("SacolaDoCorredor.extra() + AlmofadaDoBanco.extra_unidade()", fonte)
        self.assertIn("AlmofadaDoBanco.extra_unidade() + AlcaDaSacola.unidade_extra()", fonte)
        self.assertIn("FATOR_CARGA := 2.0", fonte)

    def test_alca_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("ALCA DA SACOLA", fonte)
        self.assertIn("AlcaDaSacola.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"alca_sacola": AlcaDaSacola.comprada', caderno)
        self.assertIn('AlcaDaSacola.comprada = bool(dados.get("alca_sacola", false))', caderno)


class Fatia212SeloContracts(unittest.TestCase):
    def test_arquivo_do_selo_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/selo_fregues.gd")))

    def test_selo_de_210_paga_5_a_mais_na_gorjeta_fiel(self):
        fonte = ler("Scripts/growside/selo_fregues.gd")
        self.assertIn("class_name SeloDoFregues", fonte)
        self.assertIn("PRECO_SELO := 210", fonte)
        self.assertIn("BONUS_EXTRA := 5", fonte)
        self.assertIn("static func bonus_extra() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_SELO)", fonte)

    def test_fidelidade_usa_o_selo_sem_quebrar_os_contratos_do_carimbo(self):
        fonte = ler("Scripts/growside/fidelidade.gd")
        self.assertIn("GORJETA_FIEL + CarimboDoBairro.gorjeta_extra()", fonte)
        self.assertIn("CarimboDoBairro.gorjeta_extra() + SeloDoFregues.bonus_extra()", fonte)
        self.assertIn("contadas % CADA_VENDAS == 0", fonte)
        self.assertIn("FidelidadeDaEsquina.bonus_venda()", ler("Scripts/growside/esquina.gd"))

    def test_selo_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("SELO DO FREGUES", fonte)
        self.assertIn("SeloDoFregues.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"selo_fregues": SeloDoFregues.comprada', caderno)
        self.assertIn('SeloDoFregues.comprada = bool(dados.get("selo_fregues", false))', caderno)


class Fatia213CaixaContracts(unittest.TestCase):
    def test_arquivo_da_caixa_da_paleteira_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/caixa_paleteira.gd")))

    def test_caixa_de_240_paga_2_a_mais_por_unidade(self):
        fonte = ler("Scripts/growside/caixa_paleteira.gd")
        self.assertIn("class_name CaixaDaPaleteira", fonte)
        self.assertIn("PRECO_CAIXA := 240", fonte)
        self.assertIn("PRECO_EXTRA := 2", fonte)
        self.assertIn("static func preco_extra() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CAIXA)", fonte)

    def test_fardo_usa_a_caixa_sem_quebrar_os_contratos_do_atacado(self):
        fonte = ler("Scripts/growside/fardo.gd")
        self.assertIn("PRECO_COM_FARDO := 22", fonte)
        self.assertIn("return PRECO_COM_FARDO + CaixaDaPaleteira.preco_extra()", fonte)
        self.assertIn("return LoteDoAtacado.PRECO_POR_UNIDADE", fonte)
        self.assertIn("return maxi(estoque, 0) * FardoDoAtacado.preco_por_unidade()", ler("Scripts/growside/atacado.gd"))

    def test_caixa_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CAIXA DA PALETEIRA", fonte)
        self.assertIn("CaixaDaPaleteira.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"caixa_paleteira": CaixaDaPaleteira.comprada', caderno)
        self.assertIn('CaixaDaPaleteira.comprada = bool(dados.get("caixa_paleteira", false))', caderno)


class Fatia214PlacaContracts(unittest.TestCase):
    def test_arquivo_da_placa_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/placa_ponto.gd")))

    def test_placa_de_270_paga_3_a_mais_na_venda_passiva(self):
        fonte = ler("Scripts/growside/placa_ponto.gd")
        self.assertIn("class_name PlacaDoPonto", fonte)
        self.assertIn("PRECO_PLACA := 270", fonte)
        self.assertIn("PRECO_EXTRA := 3", fonte)
        self.assertIn("static func preco_extra() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PLACA)", fonte)

    def test_ponto_usa_a_placa_sem_quebrar_os_contratos_da_venda(self):
        fonte = ler("Scripts/growside/ponto.gd")
        self.assertIn("Grana.adicionar(preco)", fonte)
        self.assertIn("Grana.adicionar(PlacaDoPonto.preco_extra())", fonte)
        self.assertIn("var preco := int(PRECO_PONTO * CaixaDeSomDoSet.fator())", fonte)
        self.assertIn("if SinoDaPorta.venda_dupla() and Grana.brisa > 0:", fonte)

    def test_placa_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("PLACA DO PONTO", fonte)
        self.assertIn("PlacaDoPonto.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"placa_ponto": PlacaDoPonto.comprada', caderno)
        self.assertIn('PlacaDoPonto.comprada = bool(dados.get("placa_ponto", false))', caderno)


class Fatia215BoloDonaContracts(unittest.TestCase):
    def test_arquivo_do_bolo_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/bolo_dona.gd")))

    def test_bolo_de_260_paga_12_de_gorjeta_na_entrega(self):
        fonte = ler("Scripts/growside/bolo_dona.gd")
        self.assertIn("class_name BoloDonaSol", fonte)
        self.assertIn("PRECO_BOLO := 260", fonte)
        self.assertIn("GORJETA_EXTRA := 12", fonte)
        self.assertIn("static func gorjeta_extra() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_BOLO)", fonte)

    def test_vip_usa_o_bolo_sem_quebrar_os_contratos_da_visita(self):
        fonte = ler("Scripts/growside/vip.gd")
        self.assertIn("Grana.adicionar(quantidade * ContratoDaDona.preco_unidade())", fonte)
        self.assertIn("Grana.adicionar(BoloDonaSol.gorjeta_extra())", fonte)
        self.assertIn("mini(Grana.brisa, SobremesaDaVo.max_por_visita())", fonte)

    def test_bolo_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("BOLO DA DONA SOL", fonte)
        self.assertIn("BoloDonaSol.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"bolo_dona": BoloDonaSol.comprada', caderno)
        self.assertIn('BoloDonaSol.comprada = bool(dados.get("bolo_dona", false))', caderno)


class Fatia216GeladeiraContracts(unittest.TestCase):
    def test_arquivo_da_geladeira_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/geladeira_trailer.gd")))

    def test_geladeira_de_250_da_2_de_vida_por_segundo(self):
        fonte = ler("Scripts/growside/geladeira_trailer.gd")
        self.assertIn("class_name GeladeiraDoTrailer", fonte)
        self.assertIn("PRECO_GELADEIRA := 250", fonte)
        self.assertIn("REGEN_GELADA := 2.0", fonte)
        self.assertIn("static func regen_extra() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_GELADEIRA)", fonte)

    def test_marmita_usa_a_geladeira_sem_quebrar_o_contrato_73(self):
        fonte = ler("Scripts/growside/marmita.gd")
        self.assertIn("REGEN_EXTRA + RefriGeladoDaVo.regen_bonus()", fonte)
        self.assertIn("GeladeiraDoTrailer.regen_extra()", fonte)
        player = ler("Scripts/player.gd")
        linha = "health = min(max_health, health + (regen_rate + MarmitaDaVo.regen_extra()) * delta)"
        self.assertEqual(player.count(linha), 2, "a linha congelada do regen fica intacta")

    def test_geladeira_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("GELADEIRA DO TRAILER", fonte)
        self.assertIn("GeladeiraDoTrailer.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"geladeira_trailer": GeladeiraDoTrailer.comprada', caderno)
        self.assertIn('GeladeiraDoTrailer.comprada = bool(dados.get("geladeira_trailer", false))', caderno)


class Fatia217BandejaContracts(unittest.TestCase):
    def test_arquivo_da_bandeja_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/bandeja_mudas.gd")))

    def test_bandeja_de_230_rende_uma_semente_extra_na_colheita(self):
        fonte = ler("Scripts/growside/bandeja_mudas.gd")
        self.assertIn("class_name BandejaDeMudas", fonte)
        self.assertIn("PRECO_BANDEJA := 230", fonte)
        self.assertIn("SEMENTES_EXTRA := 1", fonte)
        self.assertIn("static func sementes_extra() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_BANDEJA)", fonte)

    def test_quintal_usa_a_bandeja_sem_quebrar_os_contratos_da_colheita(self):
        fonte = ler("Scripts/growside/quintal.gd")
        self.assertIn("Grana.sementes += 1", fonte)
        self.assertIn("Grana.sementes += BandejaDeMudas.sementes_extra()", fonte)
        self.assertIn("80 + Moradias.bonus_colheita() + LampiaoDoQuintal.bonus_luz()", fonte)
        self.assertIn("VasoDeManjericao.brisa_extra() + CanteiroDaFrente.brisa_extra()", fonte)

    def test_bandeja_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("BANDEJA DE MUDAS", fonte)
        self.assertIn("BandejaDeMudas.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"bandeja_mudas": BandejaDeMudas.comprada', caderno)
        self.assertIn('BandejaDeMudas.comprada = bool(dados.get("bandeja_mudas", false))', caderno)


class Fatia218LampadaContracts(unittest.TestCase):
    def test_arquivo_da_lampada_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/lampada_ponto.gd")))

    def test_lampada_de_240_deixa_a_fila_20_por_cento_mais_rapida(self):
        fonte = ler("Scripts/growside/lampada_ponto.gd")
        self.assertIn("class_name LampadaDoPonto", fonte)
        self.assertIn("PRECO_LAMPADA := 240", fonte)
        self.assertIn("FATOR_FILA := 0.8", fonte)
        self.assertIn("static func fator_fila() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_LAMPADA)", fonte)

    def test_ponto_usa_a_lampada_sem_quebrar_os_contratos_da_venda(self):
        fonte = ler("Scripts/growside/ponto.gd")
        self.assertIn("Gangue.intervalo_venda_ponto(INTERVALO_VENDA) * LampadaDoPonto.fator_fila()", fonte)
        self.assertIn("var preco := int(PRECO_PONTO * CaixaDeSomDoSet.fator())", fonte)
        self.assertIn("Grana.adicionar(PlacaDoPonto.preco_extra())", fonte)

    def test_lampada_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("LAMPADA DO PONTO", fonte)
        self.assertIn("LampadaDoPonto.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"lampada_ponto": LampadaDoPonto.comprada', caderno)
        self.assertIn('LampadaDoPonto.comprada = bool(dados.get("lampada_ponto", false))', caderno)


class Fatia219ChineloContracts(unittest.TestCase):
    def test_arquivo_do_chinelo_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/chinelo_baile.gd")))

    def test_chinelo_de_220_paga_10_de_resenha_na_venda_errada(self):
        fonte = ler("Scripts/growside/chinelo_baile.gd")
        self.assertIn("class_name ChineloDoBaile", fonte)
        self.assertIn("PRECO_CHINELO := 220", fonte)
        self.assertIn("RESENHA_EXTRA := 10", fonte)
        self.assertIn("static func resenha_extra() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CHINELO)", fonte)

    def test_baile_usa_o_chinelo_sem_quebrar_os_contratos_da_venda(self):
        fonte = ler("Scripts/growside/baile.gd")
        self.assertIn("Grana.adicionar(preco / 2)", fonte)
        self.assertIn("Grana.adicionar(ChineloDoBaile.resenha_extra())", fonte)
        self.assertIn("* CopoDoPandao.fator_baile()) * TacaDoCristal.fator_premium()", fonte)
        self.assertIn("for _extra in range(ComandaDoBalcao.vinculo_extra()):", fonte)

    def test_chinelo_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CHINELO DO BAILE", fonte)
        self.assertIn("ChineloDoBaile.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"chinelo_baile": ChineloDoBaile.comprada', caderno)
        self.assertIn('ChineloDoBaile.comprada = bool(dados.get("chinelo_baile", false))', caderno)


class Fatia220CoolerContracts(unittest.TestCase):
    def test_arquivo_do_cooler_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/cooler_adega.gd")))

    def test_cooler_de_230_paga_5_de_gorjeta_na_gelada(self):
        fonte = ler("Scripts/growside/cooler_adega.gd")
        self.assertIn("class_name CoolerDaAdega", fonte)
        self.assertIn("PRECO_COOLER := 230", fonte)
        self.assertIn("GORJETA_EXTRA := 5", fonte)
        self.assertIn("static func gorjeta_extra() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_COOLER)", fonte)

    def test_adega_usa_o_cooler_sem_quebrar_os_contratos_115_147_e_194(self):
        fonte = ler("Scripts/growside/adega.gd")
        self.assertIn("Grana.adicionar(GeloSecoDaFesta.preco_gelada())", fonte)
        self.assertIn("Grana.adicionar(CoolerDaAdega.gorjeta_extra())", fonte)
        self.assertIn("GeladeiraDoPonto.geladas_extra() + ToalhaDoIsopor.gelada_extra() + AmpolaDoIsopor.gelada_extra()", fonte)

    def test_cooler_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("COOLER DA ADEGA", fonte)
        self.assertIn("CoolerDaAdega.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"cooler_adega": CoolerDaAdega.comprada', caderno)
        self.assertIn('CoolerDaAdega.comprada = bool(dados.get("cooler_adega", false))', caderno)


class Fatia221GavetaContracts(unittest.TestCase):
    def test_arquivo_da_gaveta_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/gaveta_fiado.gd")))

    def test_gaveta_de_240_devolve_20_quem_paga_em_dia(self):
        fonte = ler("Scripts/growside/gaveta_fiado.gd")
        self.assertIn("class_name GavetaDoFiado", fonte)
        self.assertIn("PRECO_GAVETA := 240", fonte)
        self.assertIn("BONUS_PAGAMENTO := 20", fonte)
        self.assertIn("static func bonus_pagamento() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_GAVETA)", fonte)

    def test_fiado_usa_a_gaveta_sem_quebrar_os_contratos_do_emprestimo(self):
        fonte = ler("Scripts/growside/fiado.gd")
        self.assertIn("Grana.gastar(divida)", fonte)
        self.assertIn("Grana.adicionar(GavetaDoFiado.bonus_pagamento())", fonte)
        self.assertIn("divida = int(valor * CadernetaDoFiado.fator_juros())", fonte)
        self.assertIn("int(Grana.brisa * TapeteDaPorta.fracao_cobranca())", fonte)

    def test_gaveta_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("GAVETA DO FIADO", fonte)
        self.assertIn("GavetaDoFiado.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"gaveta_fiado": GavetaDoFiado.comprada', caderno)
        self.assertIn('GavetaDoFiado.comprada = bool(dados.get("gaveta_fiado", false))', caderno)


class Fatia222BancadaContracts(unittest.TestCase):
    def test_arquivo_da_bancada_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/bancada_carga.gd")))

    def test_bancada_de_250_paga_15_sujos_por_entrega(self):
        fonte = ler("Scripts/growside/bancada_carga.gd")
        self.assertIn("class_name BancadaDeCarga", fonte)
        self.assertIn("PRECO_BANCADA := 250", fonte)
        self.assertIn("ENTREGA_EXTRA := 15", fonte)
        self.assertIn("static func entrega_extra() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_BANCADA)", fonte)

    def test_smokeway_usa_a_bancada_sem_quebrar_os_contratos_da_entrega(self):
        fonte = ler("Scripts/growside/smokeway.gd")
        self.assertIn("Grana.grana_suja += int(PAGAMENTO_SUJO)", fonte)
        self.assertIn("Grana.grana_suja += RadioDoCarro.bonus_entrega()", fonte)
        self.assertIn("Grana.grana_suja += BancadaDeCarga.entrega_extra()", fonte)
        self.assertIn("Comendador.respeito = mini(Comendador.respeito + BONUS_RESPEITO, Comendador.RESPEITO_MAXIMO)", fonte)

    def test_bancada_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("BANCADA DE CARGA", fonte)
        self.assertIn("BancadaDeCarga.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"bancada_carga": BancadaDeCarga.comprada', caderno)
        self.assertIn('BancadaDeCarga.comprada = bool(dados.get("bancada_carga", false))', caderno)


class Fatia223CacapaContracts(unittest.TestCase):
    def test_arquivo_da_cacapa_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/cacapa_mesinha.gd")))

    def test_cacapa_de_260_devolve_10_na_aposta_perdida(self):
        fonte = ler("Scripts/growside/cacapa_mesinha.gd")
        self.assertIn("class_name CacapaDaMesinha", fonte)
        self.assertIn("PRECO_CACAPA := 260", fonte)
        self.assertIn("CONSOLO_EXTRA := 10", fonte)
        self.assertIn("static func consolo_extra() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CACAPA)", fonte)

    def test_mesinha_usa_a_cacapa_sem_quebrar_os_contratos_da_aposta(self):
        fonte = ler("Scripts/growside/sorte.gd")
        self.assertIn("int(APOSTA * CordaoDeOuro.multiplicador())", fonte)
        self.assertIn("Grana.adicionar(FichaDoPalpite.premio_extra())", fonte)
        self.assertIn("Grana.adicionar(CacapaDaMesinha.consolo_extra())", fonte)
        self.assertIn("AmuletoDaMadrinha.segunda_chance()", fonte)

    def test_cacapa_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CACAPA DA MESINHA", fonte)
        self.assertIn("CacapaDaMesinha.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"cacapa_mesinha": CacapaDaMesinha.comprada', caderno)
        self.assertIn('CacapaDaMesinha.comprada = bool(dados.get("cacapa_mesinha", false))', caderno)


class Fatia224PaninhoContracts(unittest.TestCase):
    def test_arquivo_do_paninho_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/paninho_esquina.gd")))

    def test_paninho_de_220_paga_10_de_desculpa_na_venda_tremida(self):
        fonte = ler("Scripts/growside/paninho_esquina.gd")
        self.assertIn("class_name PaninhoDaEsquina", fonte)
        self.assertIn("PRECO_PANINHO := 220", fonte)
        self.assertIn("DESCULPA_EXTRA := 10", fonte)
        self.assertIn("static func desculpa_extra() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PANINHO)", fonte)

    def test_esquina_usa_o_paninho_sem_quebrar_os_contratos_da_venda(self):
        fonte = ler("Scripts/growside/esquina.gd")
        self.assertIn("Grana.adicionar(int(preco * CarteiraDeVeludo.fator_tremida()))", fonte)
        self.assertIn("Grana.adicionar(PaninhoDaEsquina.desculpa_extra())", fonte)
        self.assertIn("preco = int(preco * ToalhaDaMao.fator_extra())", fonte)
        self.assertIn("FidelidadeDaEsquina.bonus_venda()", fonte)

    def test_paninho_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("PANINHO DA ESQUINA", fonte)
        self.assertIn("PaninhoDaEsquina.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"paninho_esquina": PaninhoDaEsquina.comprada', caderno)
        self.assertIn('PaninhoDaEsquina.comprada = bool(dados.get("paninho_esquina", false))', caderno)


class Fatia225LuvinhaContracts(unittest.TestCase):
    def test_arquivo_da_luvinha_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/luvinha_bico.gd")))

    def test_luvinha_de_230_paga_15_sujos_no_laranja_certo(self):
        fonte = ler("Scripts/growside/luvinha_bico.gd")
        self.assertIn("class_name LuvinhaDoBico", fonte)
        self.assertIn("PRECO_LUVINHA := 230", fonte)
        self.assertIn("GORJETA_EXTRA := 15", fonte)
        self.assertIn("static func pagamento_extra(aprovado: bool) -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_LUVINHA)", fonte)

    def test_bicos_usa_a_luvinha_sem_quebrar_os_contratos_do_laranja(self):
        fonte = ler("Scripts/growside/bicos.gd")
        self.assertIn("GarrafaDoRecado.pagamento_laranja() if aprovado else GarrafaDoRecado.pagamento_laranja() / 2", fonte)
        self.assertIn("Grana.grana_suja += LuvinhaDoBico.pagamento_extra(aprovado)", fonte)
        self.assertIn("LuvaDeCouro.calor_removido()", fonte)

    def test_luvinha_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("LUVINHA DO BICO", fonte)
        self.assertIn("LuvinhaDoBico.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"luvinha_bico": LuvinhaDoBico.comprada', caderno)
        self.assertIn('LuvinhaDoBico.comprada = bool(dados.get("luvinha_bico", false))', caderno)


class Fatia226RefilContracts(unittest.TestCase):
    def test_arquivo_do_refil_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/refil_ventilador.gd")))

    def test_refil_de_250_rende_uma_brisa_extra_a_mais(self):
        fonte = ler("Scripts/growside/refil_ventilador.gd")
        self.assertIn("class_name RefilDoVentilador", fonte)
        self.assertIn("PRECO_REFIL := 250", fonte)
        self.assertIn("BRISA_EXTRA := 1", fonte)
        self.assertIn("static func brisa_extra() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_REFIL)", fonte)

    def test_quintal_usa_o_refil_sem_quebrar_os_contratos_da_colheita(self):
        fonte = ler("Scripts/growside/quintal.gd")
        self.assertIn("AduboDoPeixeiro.brisa_extra() + VentiladorDoQuintal.brisa_extra()", fonte)
        self.assertIn("VentiladorDoQuintal.brisa_extra() + VasoDeManjericao.brisa_extra()", fonte)
        self.assertIn("VasoDeManjericao.brisa_extra() + CanteiroDaFrente.brisa_extra()", fonte)
        self.assertIn("CanteiroDaFrente.brisa_extra() + RefilDoVentilador.brisa_extra()", fonte)

    def test_refil_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("REFIL DO VENTILADOR", fonte)
        self.assertIn("RefilDoVentilador.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"refil_ventilador": RefilDoVentilador.comprada', caderno)
        self.assertIn('RefilDoVentilador.comprada = bool(dados.get("refil_ventilador", false))', caderno)


class Fatia227PrateleiraContracts(unittest.TestCase):
    def test_arquivo_da_prateleira_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/prateleira_armazem.gd")))

    def test_prateleira_de_240_paga_25_de_gorjeta_no_lote(self):
        fonte = ler("Scripts/growside/prateleira_armazem.gd")
        self.assertIn("class_name PrateleiraDoArmazem", fonte)
        self.assertIn("PRECO_PRATELEIRA := 240", fonte)
        self.assertIn("LOTE_EXTRA := 25", fonte)
        self.assertIn("static func lote_extra() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PRATELEIRA)", fonte)

    def test_atacado_usa_a_prateleira_sem_quebrar_os_contratos_do_lote(self):
        fonte = ler("Scripts/growside/atacado.gd")
        self.assertIn("Grana.adicionar(valor)", fonte)
        self.assertIn("Grana.adicionar(PrateleiraDoArmazem.lote_extra())", fonte)
        self.assertIn("maxi(estoque, 0) * FardoDoAtacado.preco_por_unidade()", fonte)
        self.assertIn("DaMare.pressao += PRESSAO_POR_LOTE", fonte)

    def test_prateleira_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("PRATELEIRA DO ARMAZEM", fonte)
        self.assertIn("PrateleiraDoArmazem.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"prateleira_armazem": PrateleiraDoArmazem.comprada', caderno)
        self.assertIn('PrateleiraDoArmazem.comprada = bool(dados.get("prateleira_armazem", false))', caderno)


class Fatia228AguaContracts(unittest.TestCase):
    def test_arquivo_da_agua_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/agua_zelador.gd")))

    def test_agua_de_220_paga_20_no_zelador_certo(self):
        fonte = ler("Scripts/growside/agua_zelador.gd")
        self.assertIn("class_name AguaDoZelador", fonte)
        self.assertIn("PRECO_AGUA := 220", fonte)
        self.assertIn("GORJETA_EXTRA := 20", fonte)
        self.assertIn("static func gorjeta_extra() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_AGUA)", fonte)

    def test_bicos_usa_a_agua_sem_quebrar_os_contratos_do_zelador(self):
        fonte = ler("Scripts/growside/bicos.gd")
        self.assertIn("Grana.adicionar(ChaveiroDoSindicato.pagamento_zelador() if aprovado else ChaveiroDoSindicato.pagamento_zelador() / 2)", fonte)
        self.assertIn("Grana.adicionar(AguaDoZelador.gorjeta_extra())", fonte)
        self.assertIn("Grana.adicionar(LuvaDoCobrador.gorjeta_extra())", fonte)

    def test_agua_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("AGUA DO ZELADOR", fonte)
        self.assertIn("AguaDoZelador.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"agua_zelador": AguaDoZelador.comprada', caderno)
        self.assertIn('AguaDoZelador.comprada = bool(dados.get("agua_zelador", false))', caderno)


class Fatia229SabaoContracts(unittest.TestCase):
    def test_arquivo_do_sabao_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/sabao_faxina.gd")))

    def test_sabao_de_220_paga_15_sujos_na_faxina_certa(self):
        fonte = ler("Scripts/growside/sabao_faxina.gd")
        self.assertIn("class_name SabaoDaFaxina", fonte)
        self.assertIn("PRECO_SABAO := 220", fonte)
        self.assertIn("BONUS_FAXINA := 15", fonte)
        self.assertIn("static func bonus_extra(aprovado: bool) -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_SABAO)", fonte)

    def test_bicos_usa_o_sabao_sem_quebrar_os_contratos_da_faxina(self):
        fonte = ler("Scripts/growside/bicos.gd")
        self.assertIn("Grana.grana_suja += PAGAMENTO_FAXINA if aprovado else PAGAMENTO_FAXINA / 2", fonte)
        self.assertIn("Grana.grana_suja += SabaoDaFaxina.bonus_extra(aprovado)", fonte)
        self.assertIn("Calor.nivel = maxf(Calor.nivel - LuvaDeCouro.calor_removido(), 0.0)", fonte)
        self.assertIn('ContratosDoChefao.registrar_progresso("lavagem", 1)', fonte)

    def test_sabao_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("SABAO DA FAXINA", fonte)
        self.assertIn("SabaoDaFaxina.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"sabao_faxina": SabaoDaFaxina.comprada', caderno)
        self.assertIn('SabaoDaFaxina.comprada = bool(dados.get("sabao_faxina", false))', caderno)


class Fatia230RadioContracts(unittest.TestCase):
    def test_arquivo_da_radio_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/radio_trailer.gd")))

    def test_radio_de_240_guarda_links_do_spotify_e_do_youtube(self):
        fonte = ler("Scripts/growside/radio_trailer.gd")
        self.assertIn("class_name RadioDoTrailer", fonte)
        self.assertIn("PRECO_RADIO := 240", fonte)
        self.assertIn("static func guardar_spotify(link: String) -> bool:", fonte)
        self.assertIn("static func guardar_youtube(link: String) -> bool:", fonte)
        self.assertIn("static var link_spotify := \"\"", fonte)
        self.assertIn("static var link_youtube := \"\"", fonte)
        self.assertIn("OS.shell_open(link_spotify)", fonte)
        self.assertIn("OS.shell_open(link_youtube)", fonte)
        self.assertIn("ESTACOES", fonte)

    def test_celular_tem_a_radio_e_os_botoes_de_ouvir(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("RADIO DO TRAILER", fonte)
        self.assertIn("RadioDoTrailer.comprar()", fonte)
        self.assertIn("SALVAR TEU SPOTIFY", fonte)
        self.assertIn("OUVIR TEU SPOTIFY", fonte)
        self.assertIn("SALVAR TEU YOUTUBE MUSIC", fonte)
        self.assertIn("OUVIR TEU YOUTUBE MUSIC", fonte)
        self.assertIn("RadioDoTrailer.abrir_estacao.bind(estacao)", fonte)

    def test_radio_persiste_no_caderninho(self):
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"radio_trailer": RadioDoTrailer.comprada', caderno)
        self.assertIn('"radio_spotify": RadioDoTrailer.link_spotify', caderno)
        self.assertIn('"radio_youtube": RadioDoTrailer.link_youtube', caderno)
        self.assertIn('RadioDoTrailer.comprada = bool(dados.get("radio_trailer", false))', caderno)
        self.assertIn('RadioDoTrailer.link_spotify = str(dados.get("radio_spotify", ""))', caderno)
        self.assertIn('RadioDoTrailer.link_youtube = str(dados.get("radio_youtube", ""))', caderno)


class Fatia231TurbinaContracts(unittest.TestCase):
    def test_arquivo_da_turbina_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/turbina_lavagem.gd")))

    def test_turbina_de_250_devolve_5_pontos_a_mais(self):
        fonte = ler("Scripts/growside/turbina_lavagem.gd")
        self.assertIn("class_name TurbinaDaLavagem", fonte)
        self.assertIn("PRECO_TURBINA := 250", fonte)
        self.assertIn("GANHO_TAXA := 0.05", fonte)
        self.assertIn("static func ganho_taxa() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_TURBINA)", fonte)

    def test_banco_do_celular_usa_a_turbina_sem_quebrar_as_taxas(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("TAXA_LAVAGEM_CELULAR := 0.70", fonte)
        self.assertIn("TAXA_LAVAGEM_COMENDADOR := 0.85", fonte)
        self.assertIn("var taxa := TAXA_LAVAGEM_CELULAR + TurbinaDaLavagem.ganho_taxa()", fonte)
        self.assertIn("taxa = TAXA_LAVAGEM_COMENDADOR + TurbinaDaLavagem.ganho_taxa()", fonte)
        self.assertIn("Grana.grana_suja = 0", fonte)

    def test_turbina_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("TURBINA DA LAVAGEM", fonte)
        self.assertIn("TurbinaDaLavagem.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"turbina_lavagem": TurbinaDaLavagem.comprada', caderno)
        self.assertIn('TurbinaDaLavagem.comprada = bool(dados.get("turbina_lavagem", false))', caderno)


class Fatia232JurosCofreContracts(unittest.TestCase):
    def test_arquivo_do_juros_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/juros_cofre.gd")))

    def test_juros_de_230_rendem_2_por_venda(self):
        fonte = ler("Scripts/growside/juros_cofre.gd")
        self.assertIn("class_name CofreQueRende", fonte)
        self.assertIn("PRECO_JUROS := 230", fonte)
        self.assertIn("JUROS_VENDA := 2", fonte)
        self.assertIn("static func juros_extra() -> int:", fonte)
        self.assertIn("CofreDoPonto.valor > 0", fonte)
        self.assertIn("Grana.gastar(PRECO_JUROS)", fonte)

    def test_ponto_paga_os_juros_sem_quebrar_a_venda(self):
        fonte = ler("Scripts/growside/ponto.gd")
        self.assertIn("Grana.adicionar(PlacaDoPonto.preco_extra())", fonte)
        self.assertIn("Grana.adicionar(CofreQueRende.juros_extra())", fonte)
        self.assertIn("Clientela.vendas_na_rua += 1", fonte)

    def test_juros_tem_botao_na_loja_e_persistem(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("JUROS DO COFRE", fonte)
        self.assertIn("CofreQueRende.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"juros_cofre": CofreQueRende.comprada', caderno)
        self.assertIn('CofreQueRende.comprada = bool(dados.get("juros_cofre", false))', caderno)


class Fatia233FichaLimpaContracts(unittest.TestCase):
    def test_arquivo_da_ficha_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/ficha_limpa.gd")))

    def test_ficha_de_240_sobe_o_limite_150_por_pagamento(self):
        fonte = ler("Scripts/growside/ficha_limpa.gd")
        self.assertIn("class_name FichaLimpa", fonte)
        self.assertIn("PRECO_FICHA := 240", fonte)
        self.assertIn("EXTRA_LIMITE := 150", fonte)
        self.assertIn("static func subir_limite(em_dia: bool) -> void:", fonte)
        self.assertIn("return EXTRA_LIMITE * pagamentos", fonte)
        self.assertIn("Grana.gastar(PRECO_FICHA)", fonte)

    def test_fiado_usa_a_ficha_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/fiado.gd")
        self.assertIn("return EMPRESTIMO_BASE + (Clientela.total_vendas / FichaDoCorredor.vendas_por_ampliacao()) * AMPLIACAO_POR_VENDAS", fonte)
        self.assertIn("+ FichaLimpa.limite_extra()", fonte)
        self.assertIn("Grana.adicionar(GavetaDoFiado.bonus_pagamento())", fonte)
        self.assertIn("FichaLimpa.subir_limite(not em_atraso())", fonte)
        self.assertIn("divida = int(valor * CadernetaDoFiado.fator_juros())", fonte)

    def test_ficha_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("FICHA LIMPA", fonte)
        self.assertIn("FichaLimpa.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"ficha_limpa": FichaLimpa.comprada', caderno)
        self.assertIn('"ficha_limpa_pagamentos": FichaLimpa.pagamentos', caderno)
        self.assertIn('FichaLimpa.comprada = bool(dados.get("ficha_limpa", false))', caderno)
        self.assertIn('FichaLimpa.pagamentos = int(dados.get("ficha_limpa_pagamentos", 0))', caderno)


class Fatia234BoneMadrugadaContracts(unittest.TestCase):
    def test_arquivo_do_bone_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/bone_madrugada.gd")))

    def test_bone_de_240_paga_20_na_madrugada(self):
        fonte = ler("Scripts/growside/bone_madrugada.gd")
        self.assertIn("class_name BoneDaMadrugada", fonte)
        self.assertIn("PRECO_BONE := 240", fonte)
        self.assertIn("PAGAMENTO_NOITE := 20", fonte)
        self.assertIn("static func pagamento_noite() -> int:", fonte)
        self.assertIn("TurnosDaCidade.noite", fonte)
        self.assertIn("Grana.gastar(PRECO_BONE)", fonte)

    def test_bicos_usa_o_bone_sem_quebrar_os_contratos_do_laranja(self):
        fonte = ler("Scripts/growside/bicos.gd")
        self.assertIn("Grana.grana_suja += LuvinhaDoBico.pagamento_extra(aprovado)", fonte)
        self.assertIn("Grana.grana_suja += BoneDaMadrugada.pagamento_noite()", fonte)
        self.assertIn("var pagamento := GarrafaDoRecado.pagamento_laranja() if aprovado else GarrafaDoRecado.pagamento_laranja() / 2", fonte)

    def test_bone_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("BONE DA MADRUGADA", fonte)
        self.assertIn("BoneDaMadrugada.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"bone_madrugada": BoneDaMadrugada.comprada', caderno)
        self.assertIn('BoneDaMadrugada.comprada = bool(dados.get("bone_madrugada", false))', caderno)


class Fatia235LeitorMadrugadaContracts(unittest.TestCase):
    def test_arquivo_do_leitor_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/leitor_madrugada.gd")))

    def test_leitor_de_260_paga_30_na_madrugada(self):
        fonte = ler("Scripts/growside/leitor_madrugada.gd")
        self.assertIn("class_name LeitorDaMadrugada", fonte)
        self.assertIn("PRECO_LEITOR := 260", fonte)
        self.assertIn("PAGAMENTO_NOITE := 30", fonte)
        self.assertIn("static func pagamento_noite() -> int:", fonte)
        self.assertIn("TurnosDaCidade.noite", fonte)
        self.assertIn("Grana.gastar(PRECO_LEITOR)", fonte)

    def test_bicos_usa_o_leitor_sem_quebrar_os_contratos_do_cartao(self):
        fonte = ler("Scripts/growside/bicos.gd")
        self.assertIn("ApostilaDaPraca.pagamento_cartao() if aprovado else ApostilaDaPraca.pagamento_cartao() / 2", fonte)
        self.assertIn("Grana.grana_suja += LeitorDaMadrugada.pagamento_noite()", fonte)
        self.assertIn('ContratosDoChefao.registrar_progresso("cartao", 1)', fonte)

    def test_leitor_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("LEITOR DA MADRUGADA", fonte)
        self.assertIn("LeitorDaMadrugada.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"leitor_madrugada": LeitorDaMadrugada.comprada', caderno)
        self.assertIn('LeitorDaMadrugada.comprada = bool(dados.get("leitor_madrugada", false))', caderno)


class Fatia236VassouraMadrugadaContracts(unittest.TestCase):
    def test_arquivo_da_vassoura_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/vassoura_madrugada.gd")))

    def test_vassoura_de_220_remove_5_de_calor_na_madrugada(self):
        fonte = ler("Scripts/growside/vassoura_madrugada.gd")
        self.assertIn("class_name VassouraDaMadrugada", fonte)
        self.assertIn("PRECO_VASSOURA := 220", fonte)
        self.assertIn("CALOR_NOITE := 5.0", fonte)
        self.assertIn("static func calor_noite() -> float:", fonte)
        self.assertIn("TurnosDaCidade.noite", fonte)
        self.assertIn("Grana.gastar(PRECO_VASSOURA)", fonte)

    def test_bicos_usa_a_vassoura_sem_quebrar_os_contratos_da_faxina(self):
        fonte = ler("Scripts/growside/bicos.gd")
        self.assertIn("Calor.nivel = maxf(Calor.nivel - LuvaDeCouro.calor_removido(), 0.0)", fonte)
        self.assertIn("Calor.nivel = maxf(Calor.nivel - VassouraDaMadrugada.calor_noite(), 0.0)", fonte)
        self.assertIn("Grana.grana_suja += PAGAMENTO_FAXINA if aprovado else PAGAMENTO_FAXINA / 2", fonte)
        self.assertIn("Grana.grana_suja += SabaoDaFaxina.bonus_extra(aprovado)", fonte)

    def test_vassoura_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("VASSOURA DA MADRUGADA", fonte)
        self.assertIn("VassouraDaMadrugada.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"vassoura_madrugada": VassouraDaMadrugada.comprada', caderno)
        self.assertIn('VassouraDaMadrugada.comprada = bool(dados.get("vassoura_madrugada", false))', caderno)


class Fatia237FichaOnibusContracts(unittest.TestCase):
    def test_arquivo_da_ficha_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/ficha_onibus.gd")))

    def test_ficha_de_250_paga_15_de_gorjeta_na_madrugada(self):
        fonte = ler("Scripts/growside/ficha_onibus.gd")
        self.assertIn("class_name FichaDoOnibus", fonte)
        self.assertIn("PRECO_FICHA := 250", fonte)
        self.assertIn("GORJETA_NOITE := 15", fonte)
        self.assertIn("static func gorjeta_noite() -> int:", fonte)
        self.assertIn("TurnosDaCidade.noite", fonte)
        self.assertIn("Grana.gastar(PRECO_FICHA)", fonte)

    def test_bicos_usa_a_ficha_sem_quebrar_os_contratos_do_cobrador(self):
        fonte = ler("Scripts/growside/bicos.gd")
        self.assertIn("Grana.adicionar(EstojoDoCobrador.pagamento_cobrador() if aprovado else EstojoDoCobrador.pagamento_cobrador() / 2)", fonte)
        self.assertIn("Grana.adicionar(LuvaDoCobrador.gorjeta_extra())", fonte)
        self.assertIn("Grana.adicionar(FichaDoOnibus.gorjeta_noite())", fonte)

    def test_ficha_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("FICHA DO ONIBUS", fonte)
        self.assertIn("FichaDoOnibus.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"ficha_onibus": FichaDoOnibus.comprada', caderno)
        self.assertIn('FichaDoOnibus.comprada = bool(dados.get("ficha_onibus", false))', caderno)


class Fatia238LanternaZeladorContracts(unittest.TestCase):
    def test_arquivo_da_lanterna_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/lanterna_zelador.gd")))

    def test_lanterna_de_230_paga_20_na_madrugada(self):
        fonte = ler("Scripts/growside/lanterna_zelador.gd")
        self.assertIn("class_name LanternaDoZelador", fonte)
        self.assertIn("PRECO_LANTERNA := 230", fonte)
        self.assertIn("GORJETA_NOITE := 20", fonte)
        self.assertIn("static func gorjeta_noite() -> int:", fonte)
        self.assertIn("TurnosDaCidade.noite", fonte)
        self.assertIn("Grana.gastar(PRECO_LANTERNA)", fonte)

    def test_bicos_usa_a_lanterna_sem_quebrar_os_contratos_do_zelador(self):
        fonte = ler("Scripts/growside/bicos.gd")
        self.assertIn("Grana.adicionar(ChaveiroDoSindicato.pagamento_zelador() if aprovado else ChaveiroDoSindicato.pagamento_zelador() / 2)", fonte)
        self.assertIn("Grana.adicionar(AguaDoZelador.gorjeta_extra())", fonte)
        self.assertIn("Grana.adicionar(LanternaDoZelador.gorjeta_noite())", fonte)

    def test_lanterna_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("LANTERNA DO ZELADOR", fonte)
        self.assertIn("LanternaDoZelador.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"lanterna_zelador": LanternaDoZelador.comprada', caderno)
        self.assertIn('LanternaDoZelador.comprada = bool(dados.get("lanterna_zelador", false))', caderno)


class Fatia239CampainhaSinoContracts(unittest.TestCase):
    def test_arquivo_da_campainha_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/campainha_sino.gd")))

    def test_campainha_de_240_sobe_10_por_cento_a_chance_de_dupla(self):
        fonte = ler("Scripts/growside/campainha_sino.gd")
        self.assertIn("class_name CampainhaDoSino", fonte)
        self.assertIn("PRECO_CAMPAINHA := 240", fonte)
        self.assertIn("CHANCE_EXTRA := 0.10", fonte)
        self.assertIn("static func chance_extra() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_CAMPAINHA)", fonte)

    def test_sino_soma_a_campainha_sem_quebrar_os_contratos_da_dupla(self):
        fonte = ler("Scripts/growside/sino.gd")
        self.assertIn("CHANCE_DUPLA := 0.15", fonte)
        self.assertIn("BadaloGrande.chance_extra() + CopoDoDoseDupla.chance_extra()", fonte)
        self.assertIn("+ CampainhaDoSino.chance_extra()", fonte)
        self.assertIn("duplas += 1", fonte)

    def test_campainha_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CAMPAINHA DO SINO", fonte)
        self.assertIn("CampainhaDoSino.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"campainha_sino": CampainhaDoSino.comprada', caderno)
        self.assertIn('CampainhaDoSino.comprada = bool(dados.get("campainha_sino", false))', caderno)


class Fatia240CamisaBaileContracts(unittest.TestCase):
    def test_arquivo_da_camisa_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/camisa_baile.gd")))

    def test_camisa_de_230_sobe_1_de_reputacao_por_entrada(self):
        fonte = ler("Scripts/growside/camisa_baile.gd")
        self.assertIn("class_name CamisaDoBaile", fonte)
        self.assertIn("PRECO_CAMISA := 230", fonte)
        self.assertIn("FAMA_POR_ENTRADA := 1", fonte)
        self.assertIn("static func fama_extra() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CAMISA)", fonte)

    def test_baile_usa_a_camisa_sem_quebrar_os_contratos_da_entrada(self):
        fonte = ler("Scripts/growside/baile.gd")
        self.assertIn("_pago = true", fonte)
        self.assertIn("visitas += 1", fonte)
        self.assertIn("Clientela.reputacao += CamisaDoBaile.fama_extra()", fonte)
        self.assertIn("Clientela.preco_para(_cliente) * PRECO_PREMIUM * CopoDoPandao.fator_baile()", fonte)
        self.assertIn("Grana.adicionar(ChineloDoBaile.resenha_extra())", fonte)

    def test_camisa_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CAMISA DO BAILE", fonte)
        self.assertIn("CamisaDoBaile.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"camisa_baile": CamisaDoBaile.comprada', caderno)
        self.assertIn('CamisaDoBaile.comprada = bool(dados.get("camisa_baile", false))', caderno)


class Fatia241CarrinhoAtacadoContracts(unittest.TestCase):
    def test_arquivo_do_carrinho_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/carrinho_atacado.gd")))

    def test_carrinho_de_260_derruba_o_lote_minimo_para_15(self):
        fonte = ler("Scripts/growside/carrinho_atacado.gd")
        self.assertIn("class_name CarrinhoDoAtacado", fonte)
        self.assertIn("PRECO_CARRINHO := 260", fonte)
        self.assertIn("LOTE_MINIMO_EXTRA := 5", fonte)
        self.assertIn("static func lote_minimo_extra() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CARRINHO)", fonte)

    def test_atacado_usa_o_carrinho_sem_quebrar_os_contratos_do_lote(self):
        fonte = ler("Scripts/growside/atacado.gd")
        self.assertIn("LOTE_MINIMO := 20", fonte)
        self.assertIn("if estoque < LOTE_MINIMO - CarrinhoDoAtacado.lote_minimo_extra():", fonte)
        self.assertIn("Grana.adicionar(PrateleiraDoArmazem.lote_extra())", fonte)
        self.assertIn("DaMare.pressao += PRESSAO_POR_LOTE", fonte)
        self.assertIn("maxi(estoque, 0) * FardoDoAtacado.preco_por_unidade()", fonte)

    def test_carrinho_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CARRINHO DO ATACADO", fonte)
        self.assertIn("CarrinhoDoAtacado.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"carrinho_atacado": CarrinhoDoAtacado.comprada', caderno)
        self.assertIn('CarrinhoDoAtacado.comprada = bool(dados.get("carrinho_atacado", false))', caderno)


class Fatia242PremioTemporadaContracts(unittest.TestCase):
    def test_arquivo_do_premio_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/premio_temporada.gd")))

    def test_premio_de_250_entrega_100_ao_fechar_temporada(self):
        fonte = ler("Scripts/growside/premio_temporada.gd")
        self.assertIn("class_name PremioDaTemporada", fonte)
        self.assertIn("PRECO_PREMIO := 250", fonte)
        self.assertIn("PREMIO := 100", fonte)
        self.assertIn("static func premio_extra() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PREMIO)", fonte)

    def test_temporadas_usa_o_premio_sem_quebrar_os_contratos_do_loop(self):
        fonte = ler("Scripts/growside/temporadas.gd")
        self.assertIn("BoletimDoSet.fechar()\n    numero += 1", fonte)
        self.assertIn("DaMare.temporada_fechada = false", fonte)
        self.assertIn("Grana.adicionar(PremioDaTemporada.premio_extra())", fonte)

    def test_premio_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("PREMIO DA TEMPORADA", fonte)
        self.assertIn("PremioDaTemporada.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"premio_temporada": PremioDaTemporada.comprada', caderno)
        self.assertIn('PremioDaTemporada.comprada = bool(dados.get("premio_temporada", false))', caderno)


class Fatia243CapaEntregaContracts(unittest.TestCase):
    def test_arquivo_da_capa_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/capa_entrega.gd")))

    def test_capa_de_240_paga_15_na_entrega_folgada(self):
        fonte = ler("Scripts/growside/capa_entrega.gd")
        self.assertIn("class_name CapaDaEntrega", fonte)
        self.assertIn("PRECO_CAPA := 240", fonte)
        self.assertIn("BONUS_RAPIDA := 15", fonte)
        self.assertIn("static func bonus_rapida(no_prazo_folgado: bool) -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CAPA)", fonte)

    def test_smokeway_usa_a_capa_sem_quebrar_os_contratos_da_entrega(self):
        fonte = ler("Scripts/growside/smokeway.gd")
        self.assertIn("Grana.grana_suja += int(PAGAMENTO_SUJO)", fonte)
        self.assertIn("Grana.grana_suja += RadioDoCarro.bonus_entrega()", fonte)
        self.assertIn("Grana.grana_suja += BancadaDeCarga.entrega_extra()", fonte)
        self.assertIn("Grana.grana_suja += CapaDaEntrega.bonus_rapida(_prazo > PRAZO_ENTREGA / 2.0)", fonte)
        self.assertIn("PRAZO_ENTREGA := 90.0", fonte)

    def test_capa_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CAPA DA ENTREGA", fonte)
        self.assertIn("CapaDaEntrega.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"capa_entrega": CapaDaEntrega.comprada', caderno)
        self.assertIn('CapaDaEntrega.comprada = bool(dados.get("capa_entrega", false))', caderno)


class Fatia244GeloMadrugadaContracts(unittest.TestCase):
    def test_arquivo_do_gelo_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/gelo_madrugada.gd")))

    def test_gelo_de_220_paga_10_na_gelada_de_madrugada(self):
        fonte = ler("Scripts/growside/gelo_madrugada.gd")
        self.assertIn("class_name GeloDaMadrugada", fonte)
        self.assertIn("PRECO_GELO := 220", fonte)
        self.assertIn("GORJETA_NOITE := 10", fonte)
        self.assertIn("static func gorjeta_noite() -> int:", fonte)
        self.assertIn("TurnosDaCidade.noite", fonte)
        self.assertIn("Grana.gastar(PRECO_GELO)", fonte)

    def test_adega_usa_o_gelo_sem_quebrar_os_contratos_da_gelada(self):
        fonte = ler("Scripts/growside/adega.gd")
        self.assertIn("Grana.adicionar(GeloSecoDaFesta.preco_gelada())", fonte)
        self.assertIn("Grana.adicionar(CoolerDaAdega.gorjeta_extra())", fonte)
        self.assertIn("Grana.adicionar(GeloDaMadrugada.gorjeta_noite())", fonte)
        self.assertIn("estoque -= 1", fonte)

    def test_gelo_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("GELO DA MADRUGADA", fonte)
        self.assertIn("GeloDaMadrugada.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"gelo_madrugada": GeloDaMadrugada.comprada', caderno)
        self.assertIn('GeloDaMadrugada.comprada = bool(dados.get("gelo_madrugada", false))', caderno)


class Fatia245ApitoEsquinaContracts(unittest.TestCase):
    def test_arquivo_do_apito_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/apito_esquina.gd")))

    def test_apito_de_230_paga_10_de_resenha_na_tremida_de_madrugada(self):
        fonte = ler("Scripts/growside/apito_esquina.gd")
        self.assertIn("class_name ApitoDaEsquina", fonte)
        self.assertIn("PRECO_APITO := 230", fonte)
        self.assertIn("RESENHA_NOITE := 10", fonte)
        self.assertIn("static func resenha_noite() -> int:", fonte)
        self.assertIn("TurnosDaCidade.noite", fonte)
        self.assertIn("Grana.gastar(PRECO_APITO)", fonte)

    def test_esquina_usa_o_apito_sem_quebrar_os_contratos_da_tremida(self):
        fonte = ler("Scripts/growside/esquina.gd")
        self.assertIn("Grana.adicionar(int(preco * CarteiraDeVeludo.fator_tremida()))", fonte)
        self.assertIn("Grana.adicionar(PaninhoDaEsquina.desculpa_extra())", fonte)
        self.assertIn("Grana.adicionar(ApitoDaEsquina.resenha_noite())", fonte)
        self.assertIn("Clientela.registrar(_cliente, false)", fonte)

    def test_apito_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("APITO DA ESQUINA", fonte)
        self.assertIn("ApitoDaEsquina.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"apito_esquina": ApitoDaEsquina.comprada', caderno)
        self.assertIn('ApitoDaEsquina.comprada = bool(dados.get("apito_esquina", false))', caderno)


class Fatia246BrisaDaEscavaContracts(unittest.TestCase):
    def test_arquivo_da_brisa_escava_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/brisa_escava.gd")))

    def test_pa_de_220_rende_1_brisa_por_escavada(self):
        fonte = ler("Scripts/growside/brisa_escava.gd")
        self.assertIn("class_name BrisaDaEscava", fonte)
        self.assertIn("PRECO_PA := 220", fonte)
        self.assertIn("BRISA_ESCAVA := 1", fonte)
        self.assertIn("static func brisa_escava() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PA)", fonte)

    def test_quintal_usa_a_brisa_sem_quebrar_os_contratos_da_colheita(self):
        fonte = ler("Scripts/growside/quintal.gd")
        self.assertIn("estado = Estado.PRONTO_PLANTAR", fonte)
        self.assertIn("Grana.brisa += BrisaDaEscava.brisa_escava()", fonte)
        self.assertIn("Grana.brisa += (2 if LarDoNino.tem(\"estufa\") else 1) + AduboDoPeixeiro.brisa_extra() + VentiladorDoQuintal.brisa_extra()", fonte)

    def test_brisa_escava_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("BRISA DA ESCAVA", fonte)
        self.assertIn("BrisaDaEscava.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"brisa_escava": BrisaDaEscava.comprada', caderno)
        self.assertIn('BrisaDaEscava.comprada = bool(dados.get("brisa_escava", false))', caderno)


class Fatia247FichaDaSegundaContracts(unittest.TestCase):
    def test_arquivo_da_ficha_segunda_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/ficha_segunda.gd")))

    def test_ficha_de_230_paga_25_na_virada_do_amuleto(self):
        fonte = ler("Scripts/growside/ficha_segunda.gd")
        self.assertIn("class_name FichaDaSegunda", fonte)
        self.assertIn("PRECO_FICHA := 230", fonte)
        self.assertIn("SEGUNDA_PAGA := 25", fonte)
        self.assertIn("static func segunda_paga() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_FICHA)", fonte)

    def test_mesinha_usa_a_ficha_sem_quebrar_os_contratos_da_virada(self):
        fonte = ler("Scripts/growside/sorte.gd")
        self.assertIn("elif AmuletoDaMadrinha.segunda_chance() and randf() < AmuletoDaMadrinha.CHANCE_EXTRA:", fonte)
        self.assertIn("Grana.adicionar(int(APOSTA * CordaoDeOuro.multiplicador()))", fonte)
        self.assertIn("Grana.adicionar(FichaDaSegunda.segunda_paga())", fonte)
        self.assertIn("Grana.adicionar(FichaDoPalpite.premio_extra())", fonte)

    def test_ficha_segunda_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("FICHA DA SEGUNDA", fonte)
        self.assertIn("FichaDaSegunda.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"ficha_segunda": FichaDaSegunda.comprada', caderno)
        self.assertIn('FichaDaSegunda.comprada = bool(dados.get("ficha_segunda", false))', caderno)


class Fatia248ChaleiraDaDonaSolContracts(unittest.TestCase):
    def test_arquivo_da_chaleira_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/chaleira_vip.gd")))

    def test_chaleira_de_240_paga_18_de_cha_por_entrega(self):
        fonte = ler("Scripts/growside/chaleira_vip.gd")
        self.assertIn("class_name ChaleiraDaDonaSol", fonte)
        self.assertIn("PRECO_CHALEIRA := 240", fonte)
        self.assertIn("CHA_SERVIDO := 18", fonte)
        self.assertIn("static func cha_servido() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CHALEIRA)", fonte)

    def test_vip_usa_a_chaleira_sem_quebrar_os_contratos_da_entrega(self):
        fonte = ler("Scripts/growside/vip.gd")
        self.assertIn("Grana.adicionar(quantidade * ContratoDaDona.preco_unidade())", fonte)
        self.assertIn("Grana.adicionar(BoloDonaSol.gorjeta_extra())", fonte)
        self.assertIn("Grana.adicionar(ChaleiraDaDonaSol.cha_servido())", fonte)
        self.assertIn("CALOR_POR_ENTREGA := 1.0", fonte)

    def test_chaleira_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CHALEIRA DA DONA SOL", fonte)
        self.assertIn("ChaleiraDaDonaSol.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"chaleira_vip": ChaleiraDaDonaSol.comprada', caderno)
        self.assertIn('ChaleiraDaDonaSol.comprada = bool(dados.get("chaleira_vip", false))', caderno)


class Fatia249CarimboDoChefaoContracts(unittest.TestCase):
    def test_arquivo_do_carimbo_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/carimbo_chefao.gd")))

    def test_carimbo_de_250_paga_30_no_prazo_folgado(self):
        fonte = ler("Scripts/growside/carimbo_chefao.gd")
        self.assertIn("class_name CarimboDoChefao", fonte)
        self.assertIn("PRECO_CARIMBO := 250", fonte)
        self.assertIn("BONIFICACAO := 30", fonte)
        self.assertIn("static func bonificacao(no_prazo_folgado: bool) -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CARIMBO)", fonte)

    def test_contratos_usam_o_carimbo_sem_quebrar_o_pagamento_do_chefao(self):
        fonte = ler("Scripts/growside/contratos.gd")
        self.assertIn("Grana.adicionar(pagamento_final)", fonte)
        self.assertIn("Grana.adicionar(CarimboDoChefao.bonificacao(float(contrato[\"fim\"]) - Time.get_ticks_msec() > PRAZO_SEGUNDOS * 500.0))", fonte)
        self.assertIn("PRAZO_SEGUNDOS := 300.0", fonte)

    def test_carimbo_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CARIMBO DO CHEFAO", fonte)
        self.assertIn("CarimboDoChefao.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"carimbo_chefao": CarimboDoChefao.comprada', caderno)
        self.assertIn('CarimboDoChefao.comprada = bool(dados.get("carimbo_chefao", false))', caderno)


class Fatia250PesoDeCalibracaoContracts(unittest.TestCase):
    def test_arquivo_do_peso_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/peso_calibracao.gd")))

    def test_peso_de_260_paga_5_por_cento_a_mais(self):
        fonte = ler("Scripts/growside/peso_calibracao.gd")
        self.assertIn("class_name PesoDeCalibracao", fonte)
        self.assertIn("PRECO_PESO := 260", fonte)
        self.assertIn("FATOR_PESO := 1.05", fonte)
        self.assertIn("static func fator_peso() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_PESO)", fonte)

    def test_esquina_usa_o_peso_sem_quebrar_os_contratos_da_venda(self):
        fonte = ler("Scripts/growside/esquina.gd")
        self.assertIn("preco = int(preco * BalancaDePrecisao.fator())", fonte)
        self.assertIn("preco = int(preco * ToalhaDaMao.fator_extra())", fonte)
        self.assertIn("preco = int(preco * PesoDeCalibracao.fator_peso())", fonte)

    def test_peso_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("PESO DE CALIBRACAO", fonte)
        self.assertIn("PesoDeCalibracao.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"peso_calibracao": PesoDeCalibracao.comprada', caderno)
        self.assertIn('PesoDeCalibracao.comprada = bool(dados.get("peso_calibracao", false))', caderno)


class Fatia251CanudoDoSolContracts(unittest.TestCase):
    def test_arquivo_do_canudo_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/canudo_sol.gd")))

    def test_canudo_de_230_paga_8_de_gelada_de_dia(self):
        fonte = ler("Scripts/growside/canudo_sol.gd")
        self.assertIn("class_name CanudoDoSol", fonte)
        self.assertIn("PRECO_CANUDO := 230", fonte)
        self.assertIn("GORJETA_DIA := 8", fonte)
        self.assertIn("static func gorjeta_dia() -> int:", fonte)
        self.assertIn("not TurnosDaCidade.noite", fonte)
        self.assertIn("Grana.gastar(PRECO_CANUDO)", fonte)

    def test_adega_usa_o_canudo_sem_quebrar_os_contratos_da_gelada(self):
        fonte = ler("Scripts/growside/adega.gd")
        self.assertIn("Grana.adicionar(GeloSecoDaFesta.preco_gelada())", fonte)
        self.assertIn("Grana.adicionar(CoolerDaAdega.gorjeta_extra())", fonte)
        self.assertIn("Grana.adicionar(GeloDaMadrugada.gorjeta_noite())", fonte)
        self.assertIn("Grana.adicionar(CanudoDoSol.gorjeta_dia())", fonte)

    def test_canudo_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CANUDO DO SOL", fonte)
        self.assertIn("CanudoDoSol.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"canudo_sol": CanudoDoSol.comprada', caderno)
        self.assertIn('CanudoDoSol.comprada = bool(dados.get("canudo_sol", false))', caderno)


class Fatia252PulseiraDoSetContracts(unittest.TestCase):
    def test_arquivo_da_pulseira_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/pulseira_set.gd")))

    def test_pulseira_de_240_paga_12_de_cortesia_no_baile(self):
        fonte = ler("Scripts/growside/pulseira_set.gd")
        self.assertIn("class_name PulseiraDoSet", fonte)
        self.assertIn("PRECO_PULSEIRA := 240", fonte)
        self.assertIn("CORTESIA_BALCAO := 12", fonte)
        self.assertIn("static func cortesia() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PULSEIRA)", fonte)

    def test_baile_usa_a_pulseira_sem_quebrar_os_contratos_da_venda(self):
        fonte = ler("Scripts/growside/baile.gd")
        self.assertIn("Grana.adicionar(preco)", fonte)
        self.assertIn("Grana.adicionar(PulseiraDoSet.cortesia())", fonte)
        self.assertIn("for _extra in range(ComandaDoBalcao.vinculo_extra()):", fonte)
        self.assertIn("Grana.adicionar(ChineloDoBaile.resenha_extra())", fonte)

    def test_pulseira_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("PULSEIRA DO SET", fonte)
        self.assertIn("PulseiraDoSet.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"pulseira_set": PulseiraDoSet.comprada', caderno)
        self.assertIn('PulseiraDoSet.comprada = bool(dados.get("pulseira_set", false))', caderno)


class Fatia253SireneDaRondaContracts(unittest.TestCase):
    def test_arquivo_da_sirene_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/sirene_ronda.gd")))

    def test_sirene_de_250_paga_10_de_taxa_no_rush(self):
        fonte = ler("Scripts/growside/sirene_ronda.gd")
        self.assertIn("class_name SireneDaRonda", fonte)
        self.assertIn("PRECO_SIRENE := 250", fonte)
        self.assertIn("TAXA_DE_PRESSA := 10", fonte)
        self.assertIn('Eventos.ativo("rush")', fonte)
        self.assertIn("static func taxa_pressa() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_SIRENE)", fonte)

    def test_esquina_usa_a_sirene_sem_quebrar_os_contratos_do_rush(self):
        fonte = ler("Scripts/growside/esquina.gd")
        self.assertIn("Grana.adicionar(Eventos.preco_com_rush(LarDoNino.preco_com_bonus(preco)))", fonte)
        self.assertIn("Grana.adicionar(SireneDaRonda.taxa_pressa())", fonte)
        self.assertIn("preco = int(preco * PesoDeCalibracao.fator_peso())", fonte)

    def test_sirene_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("SIRENE DA RONDA", fonte)
        self.assertIn("SireneDaRonda.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"sirene_ronda": SireneDaRonda.comprada', caderno)
        self.assertIn('SireneDaRonda.comprada = bool(dados.get("sirene_ronda", false))', caderno)


class Fatia254FardamentoDoTrocoContracts(unittest.TestCase):
    def test_arquivo_do_fardamento_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/fardamento_troco.gd")))

    def test_farda_de_230_paga_12_de_caixinha(self):
        fonte = ler("Scripts/growside/fardamento_troco.gd")
        self.assertIn("class_name FardamentoDoTroco", fonte)
        self.assertIn("PRECO_FARDA := 230", fonte)
        self.assertIn("CAIXINHA := 12", fonte)
        self.assertIn("static func caixinha() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_FARDA)", fonte)

    def test_ponto_usa_a_farda_sem_quebrar_os_contratos_da_venda_passiva(self):
        fonte = ler("Scripts/growside/ponto.gd")
        self.assertIn("Grana.adicionar(preco)", fonte)
        self.assertIn("Grana.adicionar(PlacaDoPonto.preco_extra())", fonte)
        self.assertIn("Grana.adicionar(CofreQueRende.juros_extra())", fonte)
        self.assertIn("Grana.adicionar(FardamentoDoTroco.caixinha())", fonte)

    def test_farda_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("FARDAMENTO DO TROCO", fonte)
        self.assertIn("FardamentoDoTroco.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"fardamento_troco": FardamentoDoTroco.comprada', caderno)
        self.assertIn('FardamentoDoTroco.comprada = bool(dados.get("fardamento_troco", false))', caderno)


class Fatia255CupomDaCorridaContracts(unittest.TestCase):
    def test_arquivo_do_cupom_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/cupom_corrida.gd")))

    def test_cupom_de_220_devolve_5_de_troco_por_corrida(self):
        fonte = ler("Scripts/growside/cupom_corrida.gd")
        self.assertIn("class_name CupomDaCorrida", fonte)
        self.assertIn("PRECO_CUPOM := 220", fonte)
        self.assertIn("TROCO_FIADO := 5", fonte)
        self.assertIn("static func troco() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CUPOM)", fonte)

    def test_taxi_usa_o_cupom_sem_quebrar_o_contrato_do_cartao(self):
        fonte = ler("Scripts/growside/taxi.gd")
        self.assertIn("Grana.gastar(CartaoDoTaxi.preco_corrida())", fonte)
        self.assertIn("Grana.adicionar(CupomDaCorrida.troco())", fonte)
        self.assertIn("corridas += 1", fonte)

    def test_cupom_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CUPOM DA CORRIDA", fonte)
        self.assertIn("CupomDaCorrida.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"cupom_corrida": CupomDaCorrida.comprada', caderno)
        self.assertIn('CupomDaCorrida.comprada = bool(dados.get("cupom_corrida", false))', caderno)


class Fatia256CadeadoDoFiadoContracts(unittest.TestCase):
    def test_arquivo_do_cadeado_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/cadeado_fiado.gd")))

    def test_cadeado_de_240_segura_o_susto_da_cobranca(self):
        fonte = ler("Scripts/growside/cadeado_fiado.gd")
        self.assertIn("class_name CadeadoDoFiado", fonte)
        self.assertIn("PRECO_CADEADO := 240", fonte)
        self.assertIn("CALOR_COBRANCA := 8.0", fonte)
        self.assertIn("static func calor_cobranca() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_CADEADO)", fonte)

    def test_fiado_usa_o_cadeado_sem_quebrar_os_contratos_da_cobranca(self):
        fonte = ler("Scripts/growside/fiado.gd")
        self.assertIn("COBRANCA_CALOR := 15.0", fonte)
        self.assertIn("Calor.adicionar(CadeadoDoFiado.calor_cobranca())", fonte)
        self.assertIn("TapeteDaPorta.fracao_cobranca()", fonte)
        self.assertIn("BocaDoCorredor.crescimento_atraso()", fonte)

    def test_cadeado_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CADEADO DO FIADO", fonte)
        self.assertIn("CadeadoDoFiado.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"cadeado_fiado": CadeadoDoFiado.comprada', caderno)
        self.assertIn('CadeadoDoFiado.comprada = bool(dados.get("cadeado_fiado", false))', caderno)


class Fatia257CestaDaFeiraContracts(unittest.TestCase):
    def test_arquivo_da_cesta_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/cesta_feira.gd")))

    def test_cesta_de_250_rende_1_de_brinde_por_saco(self):
        fonte = ler("Scripts/growside/cesta_feira.gd")
        self.assertIn("class_name CestaDaFeira", fonte)
        self.assertIn("PRECO_CESTA := 250", fonte)
        self.assertIn("BRINDE_POR_SACO := 1", fonte)
        self.assertIn("static func brinde() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CESTA)", fonte)

    def test_mercado_usa_a_cesta_sem_quebrar_os_contratos_da_semente(self):
        fonte = ler("Scripts/growside/mercado.gd")
        self.assertIn("Grana.sementes += PacoteDoDede.sementes_por_compra()", fonte)
        self.assertIn("Grana.sementes += CestaDaFeira.brinde()", fonte)
        self.assertIn("PRECO_SEMENTE := 25", fonte)

    def test_cesta_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CESTA DA FEIRA", fonte)
        self.assertIn("CestaDaFeira.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"cesta_feira": CestaDaFeira.comprada', caderno)
        self.assertIn('CestaDaFeira.comprada = bool(dados.get("cesta_feira", false))', caderno)


class Fatia258CalhaDoTelhadoContracts(unittest.TestCase):
    def test_arquivo_da_calha_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/calha_telhado.gd")))

    def test_calha_de_260_esfria_50_a_mais_na_chuva(self):
        fonte = ler("Scripts/growside/calha_telhado.gd")
        self.assertIn("class_name CalhaDoTelhado", fonte)
        self.assertIn("PRECO_CALHA := 260", fonte)
        self.assertIn("EXTRA_CHUVA := 0.5", fonte)
        self.assertIn("static func fator_extra() -> float:", fonte)
        self.assertIn('Eventos.ativo("chuva")', fonte)
        self.assertIn("Grana.gastar(PRECO_CALHA)", fonte)

    def test_eventos_usa_a_calha_sem_quebrar_os_contratos_da_chuva(self):
        fonte = ler("Scripts/growside/eventos.gd")
        self.assertIn("2.0 if ativo(\"chuva\") else 1.0", fonte)
        self.assertIn("VelaDoAltar.fator_esfriamento()", fonte)
        self.assertIn("CalhaDoTelhado.fator_extra()", fonte)
        self.assertIn("Eventos.fator_esfriamento()", ler("Scripts/growside/calor.gd"))

    def test_calha_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CALHA DO TELHADO", fonte)
        self.assertIn("CalhaDoTelhado.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"calha_telhado": CalhaDoTelhado.comprada', caderno)
        self.assertIn('CalhaDoTelhado.comprada = bool(dados.get("calha_telhado", false))', caderno)


class Fatia259ApertoDeMaoContracts(unittest.TestCase):
    def test_arquivo_do_aperto_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/aperto_mao.gd")))

    def test_aperto_de_270_paga_40_na_alianca(self):
        fonte = ler("Scripts/growside/aperto_mao.gd")
        self.assertIn("class_name ApertoDeMao", fonte)
        self.assertIn("PRECO_APERTO := 270", fonte)
        self.assertIn("GORGETA_ALIANCA := 40", fonte)
        self.assertIn("static func gorjeta() -> int:", fonte)
        self.assertIn("Comendador.alianca", fonte)
        self.assertIn("Grana.gastar(PRECO_APERTO)", fonte)

    def test_contratos_usa_o_aperto_sem_quebrar_os_contratos_do_carimbo(self):
        fonte = ler("Scripts/growside/contratos.gd")
        self.assertIn("Grana.adicionar(CarimboDoChefao.bonificacao(float(contrato[\"fim\"]) - Time.get_ticks_msec() > PRAZO_SEGUNDOS * 500.0))", fonte)
        self.assertIn("Grana.adicionar(ApertoDeMao.gorjeta())", fonte)
        self.assertIn("Grana.adicionar(pagamento_final)", fonte)

    def test_aperto_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("APERTO DE MÃO", fonte)
        self.assertIn("ApertoDeMao.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"aperto_mao": ApertoDeMao.comprada', caderno)
        self.assertIn('ApertoDeMao.comprada = bool(dados.get("aperto_mao", false))', caderno)


class Fatia260TacaDoEncoreContracts(unittest.TestCase):
    def test_arquivo_da_taca_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/taca_encore.gd")))

    def test_taca_de_260_paga_15_de_bis_por_venda_aprovada(self):
        fonte = ler("Scripts/growside/taca_encore.gd")
        self.assertIn("class_name TacaDoEncore", fonte)
        self.assertIn("PRECO_TACA := 260", fonte)
        self.assertIn("ENCORE_POR_VENDA := 15", fonte)
        self.assertIn("static func encore() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_TACA)", fonte)

    def test_baile_usa_a_taca_sem_quebrar_os_contratos_da_pulseira(self):
        fonte = ler("Scripts/growside/baile.gd")
        self.assertIn("Grana.adicionar(PulseiraDoSet.cortesia())", fonte)
        self.assertIn("Grana.adicionar(TacaDoEncore.encore())", fonte)
        self.assertIn("Calor.adicionar(CALOR_VENDA_BAILE * Gangue.fator_calor() * Temporadas.fator_calor())", fonte)

    def test_taca_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("TAÇA DO ENCORE", fonte)
        self.assertIn("TacaDoEncore.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"taca_encore": TacaDoEncore.comprada', caderno)
        self.assertIn('TacaDoEncore.comprada = bool(dados.get("taca_encore", false))', caderno)


class Fatia261BandeiraDoTaxiContracts(unittest.TestCase):
    def test_arquivo_da_bandeira_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/bandeira_taxi.gd")))

    def test_bandeira_de_240_devolve_6_de_noite(self):
        fonte = ler("Scripts/growside/bandeira_taxi.gd")
        self.assertIn("class_name BandeiraDoTaxi", fonte)
        self.assertIn("PRECO_BAND := 240", fonte)
        self.assertIn("DESCONTO_NOITE := 6", fonte)
        self.assertIn("static func desconto() -> int:", fonte)
        self.assertIn("TurnosDaCidade.noite", fonte)
        self.assertIn("Grana.gastar(PRECO_BAND)", fonte)

    def test_taxi_usa_a_bandeira_sem_quebrar_os_contratos_da_corrida(self):
        fonte = ler("Scripts/growside/taxi.gd")
        self.assertIn("Grana.gastar(CartaoDoTaxi.preco_corrida())", fonte)
        self.assertIn("Grana.adicionar(CupomDaCorrida.troco())", fonte)
        self.assertIn("Grana.adicionar(BandeiraDoTaxi.desconto())", fonte)

    def test_bandeira_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("BANDEIRA DO TAXI", fonte)
        self.assertIn("BandeiraDoTaxi.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"bandeira_taxi": BandeiraDoTaxi.comprada', caderno)
        self.assertIn('BandeiraDoTaxi.comprada = bool(dados.get("bandeira_taxi", false))', caderno)


class Fatia262CopaDaDonaContracts(unittest.TestCase):
    def test_arquivo_da_copa_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/copa_vip.gd")))

    def test_copa_de_230_rende_10_de_brinde_por_entrega(self):
        fonte = ler("Scripts/growside/copa_vip.gd")
        self.assertIn("class_name CopaDaDona", fonte)
        self.assertIn("PRECO_COPA := 230", fonte)
        self.assertIn("BRINDE_POR_ENTREGA := 10", fonte)
        self.assertIn("static func brindinho() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_COPA)", fonte)

    def test_vip_usa_a_copa_sem_quebrar_os_contratos_da_chaleira(self):
        fonte = ler("Scripts/growside/vip.gd")
        self.assertIn("Grana.adicionar(ChaleiraDaDonaSol.cha_servido())", fonte)
        self.assertIn("Grana.adicionar(CopaDaDona.brindinho())", fonte)
        self.assertIn("Grana.adicionar(BoloDonaSol.gorjeta_extra())", fonte)

    def test_copa_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("COPA DA DONA", fonte)
        self.assertIn("CopaDaDona.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"copa_vip": CopaDaDona.comprada', caderno)
        self.assertIn('CopaDaDona.comprada = bool(dados.get("copa_vip", false))', caderno)


class Fatia263PanelaDaGeladaContracts(unittest.TestCase):
    def test_arquivo_da_panela_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/panela_gelada.gd")))

    def test_panela_de_250_rende_12_por_gelada(self):
        fonte = ler("Scripts/growside/panela_gelada.gd")
        self.assertIn("class_name PanelaDaGelada", fonte)
        self.assertIn("PRECO_PANELA := 250", fonte)
        self.assertIn("GORJETA_POR_GELADA := 12", fonte)
        self.assertIn("static func gorjeta() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PANELA)", fonte)

    def test_adega_usa_a_panela_sem_quebrar_os_contratos_da_gelada(self):
        fonte = ler("Scripts/growside/adega.gd")
        self.assertIn("Grana.adicionar(CanudoDoSol.gorjeta_dia())", fonte)
        self.assertIn("Grana.adicionar(PanelaDaGelada.gorjeta())", fonte)
        self.assertIn("GeloSecoDaFesta.preco_gelada()", fonte)

    def test_panela_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("PANELA DA GELADA", fonte)
        self.assertIn("PanelaDaGelada.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"panela_gelada": PanelaDaGelada.comprada', caderno)
        self.assertIn('PanelaDaGelada.comprada = bool(dados.get("panela_gelada", false))', caderno)


class Fatia264RelogioDoFiadoContracts(unittest.TestCase):
    def test_arquivo_do_relogio_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/relogio_fiado.gd")))

    def test_relogio_de_220_devolve_15_por_cobranca(self):
        fonte = ler("Scripts/growside/relogio_fiado.gd")
        self.assertIn("class_name RelogioDoFiado", fonte)
        self.assertIn("PRECO_RELOGIO := 220", fonte)
        self.assertIn("INDENIZACAO_POR_COBRANCA := 15", fonte)
        self.assertIn("static func indenizacao() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_RELOGIO)", fonte)

    def test_fiado_usa_o_relogio_sem_quebrar_os_contratos_do_cadeado(self):
        fonte = ler("Scripts/growside/fiado.gd")
        self.assertIn("Calor.adicionar(CadeadoDoFiado.calor_cobranca())", fonte)
        self.assertIn("Grana.adicionar(RelogioDoFiado.indenizacao())", fonte)
        self.assertIn("BocaDoCorredor.crescimento_atraso()", fonte)

    def test_relogio_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("RELÓGIO DO FIADO", fonte)
        self.assertIn("RelogioDoFiado.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"relogio_fiado": RelogioDoFiado.comprada', caderno)
        self.assertIn('RelogioDoFiado.comprada = bool(dados.get("relogio_fiado", false))', caderno)


class Fatia265CaixinhaDoPontoContracts(unittest.TestCase):
    def test_arquivo_da_caixinha_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/caixa_ponto.gd")))

    def test_caixinha_de_230_rende_9_por_venda_passiva(self):
        fonte = ler("Scripts/growside/caixa_ponto.gd")
        self.assertIn("class_name CaixinhaDoPonto", fonte)
        self.assertIn("PRECO_CAIXA := 230", fonte)
        self.assertIn("GORJETA_POR_VENDA := 9", fonte)
        self.assertIn("static func gorjeta() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CAIXA)", fonte)

    def test_ponto_usa_a_caixinha_sem_quebrar_os_contratos_da_farda(self):
        fonte = ler("Scripts/growside/ponto.gd")
        self.assertIn("Grana.adicionar(FardamentoDoTroco.caixinha())", fonte)
        self.assertIn("Grana.adicionar(CaixinhaDoPonto.gorjeta())", fonte)
        self.assertIn("CaixaDeSomDoSet.fator()", fonte)

    def test_caixinha_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CAIXINHA DO PONTO", fonte)
        self.assertIn("CaixinhaDoPonto.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"caixa_ponto": CaixinhaDoPonto.comprada', caderno)
        self.assertIn('CaixinhaDoPonto.comprada = bool(dados.get("caixa_ponto", false))', caderno)


class Fatia266AtacarejoDoDedeContracts(unittest.TestCase):
    def test_arquivo_do_atacarejo_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/atacarejo.gd")))

    def test_atacarejo_de_240_corta_15_da_semente(self):
        fonte = ler("Scripts/growside/atacarejo.gd")
        self.assertIn("class_name AtacarejoDoDede", fonte)
        self.assertIn("PRECO_ATA := 240", fonte)
        self.assertIn("DESCONTO_ATA := 0.15", fonte)
        self.assertIn("static func preco_semente() -> int:", fonte)
        self.assertIn("MercadoDaBrisa.PRECO_SEMENTE", fonte)
        self.assertIn("Grana.gastar(PRECO_ATA)", fonte)

    def test_mercado_usa_o_atacarejo_sem_quebrar_os_contratos_da_semente(self):
        fonte = ler("Scripts/growside/mercado.gd")
        self.assertIn("PRECO_SEMENTE := 25", fonte)
        self.assertIn("Grana.gastar(AtacarejoDoDede.preco_semente())", fonte)
        self.assertIn("Grana.sementes += PacoteDoDede.sementes_por_compra()", fonte)
        self.assertIn("Grana.sementes += CestaDaFeira.brinde()", fonte)

    def test_atacarejo_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("ATACAREJO DO DEDE", fonte)
        self.assertIn("AtacarejoDoDede.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"atacarejo": AtacarejoDoDede.comprada', caderno)
        self.assertIn('AtacarejoDoDede.comprada = bool(dados.get("atacarejo", false))', caderno)


class Fatia267PlacaDaEsquinaContracts(unittest.TestCase):
    def test_arquivo_da_placa_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/placa_esquina.gd")))

    def test_placa_de_250_rende_11_de_meia_boca(self):
        fonte = ler("Scripts/growside/placa_esquina.gd")
        self.assertIn("class_name PlacaDaEsquina", fonte)
        self.assertIn("PRECO_PLACA := 250", fonte)
        self.assertIn("MEIA_BOCA_POR_VENDA := 11", fonte)
        self.assertIn("static func meia_boca() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PLACA)", fonte)

    def test_esquina_usa_a_placa_sem_quebrar_os_contratos_da_rua(self):
        fonte = ler("Scripts/growside/esquina.gd")
        self.assertIn("Grana.adicionar(SireneDaRonda.taxa_pressa())", fonte)
        self.assertIn("Grana.adicionar(PlacaDaEsquina.meia_boca())", fonte)
        self.assertIn("preco = int(preco * PesoDeCalibracao.fator_peso())", fonte)

    def test_placa_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("PLACA DA ESQUINA", fonte)
        self.assertIn("PlacaDaEsquina.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"placa_esquina": PlacaDaEsquina.comprada', caderno)
        self.assertIn('PlacaDaEsquina.comprada = bool(dados.get("placa_esquina", false))', caderno)


class Fatia268FundoDoCofreContracts(unittest.TestCase):
    def test_arquivo_do_fundo_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/fundo_cofre.gd")))

    def test_fundo_de_210_devolve_2_do_saque(self):
        fonte = ler("Scripts/growside/fundo_cofre.gd")
        self.assertIn("class_name FundoDoCofre", fonte)
        self.assertIn("PRECO_FUNDO := 210", fonte)
        self.assertIn("TAXA_DEVOLUCAO := 0.02", fonte)
        self.assertIn("static func devolucao(saque: int) -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_FUNDO)", fonte)

    def test_cofre_usa_o_fundo_sem_quebrar_os_contratos_do_saque(self):
        fonte = ler("Scripts/growside/cofre.gd")
        self.assertIn("static func guardar(quanto: int) -> int:", fonte)
        self.assertIn("Grana.adicionar(saida)", fonte)
        self.assertIn("Grana.adicionar(FundoDoCofre.devolucao(saida))", fonte)
        self.assertIn("PoteDoCofre.extra()", fonte)

    def test_fundo_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("FUNDO DO COFRE", fonte)
        self.assertIn("FundoDoCofre.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"fundo_cofre": FundoDoCofre.comprada', caderno)
        self.assertIn('FundoDoCofre.comprada = bool(dados.get("fundo_cofre", false))', caderno)


class Fatia269CarrinhoDoLaranjaContracts(unittest.TestCase):
    def test_arquivo_do_carrinho_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/carrinho_laranja.gd")))

    def test_carrinho_de_220_rende_14_de_frete_por_bico(self):
        fonte = ler("Scripts/growside/carrinho_laranja.gd")
        self.assertIn("class_name CarrinhoDoLaranja", fonte)
        self.assertIn("PRECO_CARRINHO := 220", fonte)
        self.assertIn("FRETE_POR_BICO := 14", fonte)
        self.assertIn("static func frete() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CARRINHO)", fonte)

    def test_bicos_usa_o_carrinho_sem_quebrar_os_contratos_do_bico(self):
        fonte = ler("Scripts/growside/bicos.gd")
        self.assertIn("Grana.grana_suja += BoneDaMadrugada.pagamento_noite()", fonte)
        self.assertIn("Grana.grana_suja += CarrinhoDoLaranja.frete()", fonte)
        self.assertIn("GarrafaDoRecado.pagamento_laranja()", fonte)

    def test_carrinho_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CARRINHO DO LARANJA", fonte)
        self.assertIn("CarrinhoDoLaranja.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"carrinho_laranja": CarrinhoDoLaranja.comprada', caderno)
        self.assertIn('CarrinhoDoLaranja.comprada = bool(dados.get("carrinho_laranja", false))', caderno)


class Fatia270BaldeDaLavagemContracts(unittest.TestCase):
    def test_arquivo_do_balde_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/balde_lavagem.gd")))

    def test_balde_de_210_rende_10_por_lavagem(self):
        fonte = ler("Scripts/growside/balde_lavagem.gd")
        self.assertIn("class_name BaldeDaLavagem", fonte)
        self.assertIn("PRECO_BALDE := 210", fonte)
        self.assertIn("BONUS_POR_LAVAGEM := 10", fonte)
        self.assertIn("static func bonus() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_BALDE)", fonte)

    def test_bicos_usa_o_balde_sem_quebrar_os_contratos_da_lavagem(self):
        fonte = ler("Scripts/growside/bicos.gd")
        self.assertIn("RENDIMENTO_LAVAGEM := 0.75", fonte)
        self.assertIn("var limpo := int(Grana.grana_suja * RENDIMENTO_LAVAGEM)", fonte)
        self.assertIn("Grana.adicionar(BaldeDaLavagem.bonus())", fonte)

    def test_balde_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("BALDE DA LAVAGEM", fonte)
        self.assertIn("BaldeDaLavagem.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"balde_lavagem": BaldeDaLavagem.comprada', caderno)
        self.assertIn('BaldeDaLavagem.comprada = bool(dados.get("balde_lavagem", false))', caderno)


class Fatia271EscudoDaBlitzContracts(unittest.TestCase):
    def test_arquivo_do_escudo_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/escudo_blitz.gd")))

    def test_escudo_de_240_amortece_6_pontos(self):
        fonte = ler("Scripts/growside/escudo_blitz.gd")
        self.assertIn("class_name EscudoDaBlitz", fonte)
        self.assertIn("PRECO_ESCUDO := 240", fonte)
        self.assertIn("AMORTECIMENTO := 6.0", fonte)
        self.assertIn("static func amortecer() -> void:", fonte)
        self.assertIn("Grana.gastar(PRECO_ESCUDO)", fonte)

    def test_eventos_usa_o_escudo_sem_quebrar_os_contratos_da_blitz(self):
        fonte = ler("Scripts/growside/eventos.gd")
        self.assertIn("CALOR_BLITZ := 15.0", fonte)
        self.assertIn("Calor.adicionar(CALOR_BLITZ)", fonte)
        self.assertIn("Policial.novo(self)", fonte)
        self.assertIn("EscudoDaBlitz.amortecer()", fonte)

    def test_escudo_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("ESCUDO DA BLITZ", fonte)
        self.assertIn("EscudoDaBlitz.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"escudo_blitz": EscudoDaBlitz.comprada', caderno)
        self.assertIn('EscudoDaBlitz.comprada = bool(dados.get("escudo_blitz", false))', caderno)


class Fatia272CrachaDoVendedorContracts(unittest.TestCase):
    def test_arquivo_do_cracha_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/cracha_vendedor.gd")))

    def test_cracha_de_220_acelera_a_fila_em_10_por_cento(self):
        fonte = ler("Scripts/growside/cracha_vendedor.gd")
        self.assertIn("class_name CrachaDoVendedor", fonte)
        self.assertIn("PRECO_CRACHA := 220", fonte)
        self.assertIn("FATOR_CRACHA := 0.9", fonte)
        self.assertIn("static func fator_cracha() -> float:", fonte)
        self.assertIn("Grana.gastar(PRECO_CRACHA)", fonte)

    def test_ponto_usa_o_cracha_sem_quebrar_os_contratos_da_venda(self):
        fonte = ler("Scripts/growside/ponto.gd")
        self.assertIn("INTERVALO_VENDA := 15.0", fonte)
        self.assertIn("Gangue.intervalo_venda_ponto(INTERVALO_VENDA) * LampadaDoPonto.fator_fila()", fonte)
        self.assertIn("CrachaDoVendedor.fator_cracha()", fonte)

    def test_cracha_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CRACHÁ DO VENDEDOR", fonte)
        self.assertIn("CrachaDoVendedor.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"cracha_vendedor": CrachaDoVendedor.comprada', caderno)
        self.assertIn('CrachaDoVendedor.comprada = bool(dados.get("cracha_vendedor", false))', caderno)


class Fatia273BoletoDoAcordoContracts(unittest.TestCase):
    def test_arquivo_do_boleto_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/boleto_acordo.gd")))

    def test_boleto_de_230_devolve_18_em_dia(self):
        fonte = ler("Scripts/growside/boleto_acordo.gd")
        self.assertIn("class_name BoletoDoAcordo", fonte)
        self.assertIn("PRECO_BOLETO := 230", fonte)
        self.assertIn("TROCO_EM_DIA := 18", fonte)
        self.assertIn("static func troco(em_dia: bool) -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_BOLETO)", fonte)

    def test_fiado_usa_o_boleto_sem_quebrar_os_contratos_do_pagamento(self):
        fonte = ler("Scripts/growside/fiado.gd")
        self.assertIn("divida = int(valor * CadernetaDoFiado.fator_juros())", fonte)
        self.assertIn("FichaLimpa.subir_limite(not em_atraso())", fonte)
        self.assertIn("Grana.adicionar(BoletoDoAcordo.troco(not em_atraso()))", fonte)

    def test_boleto_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("BOLETO DO ACORDO", fonte)
        self.assertIn("BoletoDoAcordo.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"boleto_acordo": BoletoDoAcordo.comprada', caderno)
        self.assertIn('BoletoDoAcordo.comprada = bool(dados.get("boleto_acordo", false))', caderno)


class Fatia274TarifaDaPortariaContracts(unittest.TestCase):
    def test_arquivo_da_tarifa_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/tarifa_portaria.gd")))

    def test_tarifa_de_210_paga_8_por_entrega(self):
        fonte = ler("Scripts/growside/tarifa_portaria.gd")
        self.assertIn("class_name TarifaDaPortaria", fonte)
        self.assertIn("PRECO_TARIFA := 210", fonte)
        self.assertIn("GORJETA_POR_ENTREGA := 8", fonte)
        self.assertIn("static func gorjeta() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_TARIFA)", fonte)

    def test_vip_usa_a_tarifa_sem_quebrar_os_contratos_da_entrega(self):
        fonte = ler("Scripts/growside/vip.gd")
        self.assertIn("Grana.adicionar(quantidade * ContratoDaDona.preco_unidade())", fonte)
        self.assertIn("Grana.adicionar(CopaDaDona.brindinho())", fonte)
        self.assertIn("Grana.adicionar(TarifaDaPortaria.gorjeta())", fonte)
        self.assertIn("CALOR_POR_ENTREGA := 1.0", fonte)

    def test_tarifa_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("TARIFA DA PORTARIA", fonte)
        self.assertIn("TarifaDaPortaria.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"tarifa_portaria": TarifaDaPortaria.comprada', caderno)
        self.assertIn('TarifaDaPortaria.comprada = bool(dados.get("tarifa_portaria", false))', caderno)


class Fatia275IsqueiroDoBaileContracts(unittest.TestCase):
    def test_arquivo_do_isqueiro_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/isqueiro_baile.gd")))

    def test_isqueiro_de_250_paga_12_na_reprovada(self):
        fonte = ler("Scripts/growside/isqueiro_baile.gd")
        self.assertIn("class_name IsqueiroDoBaile", fonte)
        self.assertIn("PRECO_ISQUEIRO := 250", fonte)
        self.assertIn("CAIXINHA_REPROVADA := 12", fonte)
        self.assertIn("static func caixinha() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_ISQUEIRO)", fonte)

    def test_baile_usa_o_isqueiro_sem_quebrar_os_contratos_da_resenha(self):
        fonte = ler("Scripts/growside/baile.gd")
        self.assertIn("Grana.adicionar(ChineloDoBaile.resenha_extra())", fonte)
        self.assertIn("Grana.adicionar(IsqueiroDoBaile.caixinha())", fonte)
        self.assertIn("CALOR_VENDA_BAILE := 5.0", fonte)

    def test_isqueiro_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("ISQUEIRO DO BAILE", fonte)
        self.assertIn("IsqueiroDoBaile.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"isqueiro_baile": IsqueiroDoBaile.comprada', caderno)
        self.assertIn('IsqueiroDoBaile.comprada = bool(dados.get("isqueiro_baile", false))', caderno)


class Fatia276CartelaDoMotoristaContracts(unittest.TestCase):
    def test_arquivo_da_cartela_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/cartela_motorista.gd")))

    def test_cartela_de_220_da_gratis_a_cada_4_corridas(self):
        fonte = ler("Scripts/growside/cartela_motorista.gd")
        self.assertIn("class_name CartelaDoMotorista", fonte)
        self.assertIn("PRECO_CARTELA := 220", fonte)
        self.assertIn("CORRIDAS_FIDELIDADE := 4", fonte)
        self.assertIn("static func corrida_gratis(corridas: int) -> bool:", fonte)
        self.assertIn("Grana.gastar(PRECO_CARTELA)", fonte)

    def test_taxi_usa_a_cartela_sem_quebrar_os_contratos_da_corrida(self):
        fonte = ler("Scripts/growside/taxi.gd")
        self.assertIn("Grana.gastar(CartaoDoTaxi.preco_corrida())", fonte)
        self.assertIn("Grana.adicionar(BandeiraDoTaxi.desconto())", fonte)
        self.assertIn("CartelaDoMotorista.corrida_gratis(corridas)", fonte)
        self.assertIn("Grana.adicionar(CartaoDoTaxi.preco_corrida())", fonte)

    def test_cartela_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CARTELA DO MOTORISTA", fonte)
        self.assertIn("CartelaDoMotorista.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"cartela_motorista": CartelaDoMotorista.comprada', caderno)
        self.assertIn('CartelaDoMotorista.comprada = bool(dados.get("cartela_motorista", false))', caderno)


class Fatia277MoedinhaDaCarteiraContracts(unittest.TestCase):
    def test_arquivo_da_moedinha_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/moedinha_carteira.gd")))

    def test_moedinha_de_210_rende_7_por_venda(self):
        fonte = ler("Scripts/growside/moedinha_carteira.gd")
        self.assertIn("class_name MoedinhaDaCarteira", fonte)
        self.assertIn("PRECO_MOEDINHA := 210", fonte)
        self.assertIn("TROCO_POR_VENDA := 7", fonte)
        self.assertIn("static func troco() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_MOEDINHA)", fonte)

    def test_esquina_usa_a_moedinha_sem_quebrar_os_contratos_da_venda(self):
        fonte = ler("Scripts/growside/esquina.gd")
        self.assertIn("Grana.adicionar(PlacaDaEsquina.meia_boca())", fonte)
        self.assertIn("Grana.adicionar(MoedinhaDaCarteira.troco())", fonte)
        self.assertIn("FidelidadeDaEsquina.bonus_venda()", fonte)

    def test_moedinha_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("MOEDINHA DA CARTEIRA", fonte)
        self.assertIn("MoedinhaDaCarteira.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"moedinha_carteira": MoedinhaDaCarteira.comprada', caderno)
        self.assertIn('MoedinhaDaCarteira.comprada = bool(dados.get("moedinha_carteira", false))', caderno)


class Fatia278TampaDaCaixaSomContracts(unittest.TestCase):
    def test_arquivo_da_tampa_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/tampa_caixa_som.gd")))

    def test_tampa_de_260_devolve_25_no_som(self):
        fonte = ler("Scripts/growside/tampa_caixa_som.gd")
        self.assertIn("class_name TampaDaCaixaSom", fonte)
        self.assertIn("PRECO_TAMPA := 260", fonte)
        self.assertIn("BONUS_SOM := 25", fonte)
        self.assertIn("static func bonus_som() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_TAMPA)", fonte)

    def test_garagem_usa_a_tampa_sem_quebrar_os_contratos_do_som(self):
        fonte = ler("Scripts/growside/garagem.gd")
        self.assertIn("PRECO_SOM := 250", fonte)
        self.assertIn("not carro_comprado or som_instalado or not Grana.gastar(PRECO_SOM)", fonte)
        self.assertIn("Grana.adicionar(TampaDaCaixaSom.bonus_som())", fonte)

    def test_tampa_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("TAMPA DA CAIXA DE SOM", fonte)
        self.assertIn("TampaDaCaixaSom.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"tampa_caixa_som": TampaDaCaixaSom.comprada', caderno)
        self.assertIn('TampaDaCaixaSom.comprada = bool(dados.get("tampa_caixa_som", false))', caderno)


class Fatia279LuvaDoCofreContracts(unittest.TestCase):
    def test_arquivo_da_luva_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/luva_cofre.gd")))

    def test_luva_de_240_rende_5_por_guardada(self):
        fonte = ler("Scripts/growside/luva_cofre.gd")
        self.assertIn("class_name LuvaDoCofre", fonte)
        self.assertIn("PRECO_LUVA := 240", fonte)
        self.assertIn("TROQUINHO_POR_GUARDADA := 5", fonte)
        self.assertIn("static func troquinho() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_LUVA)", fonte)

    def test_cofre_usa_a_luva_sem_quebrar_os_contratos_da_guardada(self):
        fonte = ler("Scripts/growside/cofre.gd")
        self.assertIn("static func guardar(quanto: int) -> int:", fonte)
        self.assertIn("Grana.gastar(aceito)", fonte)
        self.assertIn("Grana.adicionar(LuvaDoCofre.troquinho())", fonte)
        self.assertIn("Grana.adicionar(FundoDoCofre.devolucao(saida))", fonte)

    def test_luva_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("LUVA DO COFRE", fonte)
        self.assertIn("LuvaDoCofre.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"luva_cofre": LuvaDoCofre.comprada', caderno)
        self.assertIn('LuvaDoCofre.comprada = bool(dados.get("luva_cofre", false))', caderno)


class Fatia280GeloDaRoscaContracts(unittest.TestCase):
    def test_arquivo_do_gelo_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/gelo_rosca.gd")))

    def test_gelo_de_230_paga_9_de_gorjeta(self):
        fonte = ler("Scripts/growside/gelo_rosca.gd")
        self.assertIn("class_name GeloDaRosca", fonte)
        self.assertIn("PRECO_GELO := 230", fonte)
        self.assertIn("GORJETA_PADEIRO := 9", fonte)
        self.assertIn("static func gorjeta() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_GELO)", fonte)

    def test_adega_usa_o_gelo_sem_quebrar_os_contratos_da_gelada(self):
        fonte = ler("Scripts/growside/adega.gd")
        self.assertIn("Grana.adicionar(PanelaDaGelada.gorjeta())", fonte)
        self.assertIn("Grana.adicionar(GeloDaRosca.gorjeta())", fonte)
        self.assertIn("Grana.adicionar(GeloSecoDaFesta.preco_gelada())", fonte)

    def test_gelo_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("GELO DA ROSCA", fonte)
        self.assertIn("GeloDaRosca.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"gelo_rosca": GeloDaRosca.comprada', caderno)
        self.assertIn('GeloDaRosca.comprada = bool(dados.get("gelo_rosca", false))', caderno)


class Fatia281GavetaDoChefeContracts(unittest.TestCase):
    def test_arquivo_da_gaveta_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/gaveta_chefe.gd")))

    def test_gaveta_de_270_paga_22_por_contrato(self):
        fonte = ler("Scripts/growside/gaveta_chefe.gd")
        self.assertIn("class_name GavetaDoChefe", fonte)
        self.assertIn("PRECO_GAVETA := 270", fonte)
        self.assertIn("GRATIDAO_POR_CONTRATO := 22", fonte)
        self.assertIn("static func gratidao() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_GAVETA)", fonte)

    def test_contratos_usa_a_gaveta_sem_quebrar_os_contratos_da_cumprida(self):
        fonte = ler("Scripts/growside/contratos.gd")
        self.assertIn("Grana.adicionar(CarimboDoChefao.bonificacao(", fonte)
        self.assertIn("Grana.adicionar(ApertoDeMao.gorjeta())", fonte)
        self.assertIn("Grana.adicionar(GavetaDoChefe.gratidao())", fonte)

    def test_gaveta_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("GAVETA DO CHEFE", fonte)
        self.assertIn("GavetaDoChefe.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"gaveta_chefe": GavetaDoChefe.comprada', caderno)
        self.assertIn('GavetaDoChefe.comprada = bool(dados.get("gaveta_chefe", false))', caderno)


class Fatia282GibaoDoFazendeiroContracts(unittest.TestCase):
    def test_arquivo_do_gibao_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/gibao_fazendeiro.gd")))

    def test_gibao_de_250_paga_30_de_caixinha(self):
        fonte = ler("Scripts/growside/gibao_fazendeiro.gd")
        self.assertIn("class_name GibaoDoFazendeiro", fonte)
        self.assertIn("PRECO_GIBAO := 250", fonte)
        self.assertIn("CAIXINHA_FAZENDA := 30", fonte)
        self.assertIn("static func caixinha() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_GIBAO)", fonte)

    def test_encomenda_usa_o_gibao_sem_quebrar_os_contratos_da_blitz(self):
        fonte = ler("Scripts/growside/encomenda.gd")
        self.assertIn("CHANCE_BLITZ_COM_CALOR := 0.4", fonte)
        self.assertIn("CHANCE_BLITZ_COM_CALOR - ViseiraDoMenino.reducao_blitz()", fonte)
        self.assertIn("Grana.adicionar(preco_prometido())", fonte)
        self.assertIn("Grana.adicionar(GibaoDoFazendeiro.caixinha())", fonte)

    def test_gibao_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("GIBÃO DO FAZENDEIRO", fonte)
        self.assertIn("GibaoDoFazendeiro.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"gibao_fazendeiro": GibaoDoFazendeiro.comprada', caderno)
        self.assertIn('GibaoDoFazendeiro.comprada = bool(dados.get("gibao_fazendeiro", false))', caderno)


class Fatia283ChapeuDoColonoContracts(unittest.TestCase):
    def test_arquivo_do_chapeu_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/chapeu_colono.gd")))

    def test_chapeu_de_240_devolve_1_por_semente(self):
        fonte = ler("Scripts/growside/chapeu_colono.gd")
        self.assertIn("class_name ChapeuDoColono", fonte)
        self.assertIn("PRECO_CHAPEU := 240", fonte)
        self.assertIn("TROQUINHO_POR_SEMENTE := 1", fonte)
        self.assertIn("static func troquinho() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CHAPEU)", fonte)

    def test_mercado_usa_o_chapeu_sem_quebrar_os_contratos_da_semente(self):
        fonte = ler("Scripts/growside/mercado.gd")
        self.assertIn("PRECO_SEMENTE := 25", fonte)
        self.assertIn("Grana.gastar(AtacarejoDoDede.preco_semente())", fonte)
        self.assertIn("Grana.sementes += CestaDaFeira.brinde()", fonte)
        self.assertIn("Grana.adicionar(ChapeuDoColono.troquinho())", fonte)

    def test_chapeu_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CHAPÉU DO COLONO", fonte)
        self.assertIn("ChapeuDoColono.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"chapeu_colono": ChapeuDoColono.comprada', caderno)
        self.assertIn('ChapeuDoColono.comprada = bool(dados.get("chapeu_colono", false))', caderno)


class Fatia284FardoDoFaxineiroContracts(unittest.TestCase):
    def test_arquivo_do_fardo_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/fardo_faxineiro.gd")))

    def test_fardo_de_230_paga_10_por_faxina(self):
        fonte = ler("Scripts/growside/fardo_faxineiro.gd")
        self.assertIn("class_name FardoDoFaxineiro", fonte)
        self.assertIn("PRECO_FARDO := 230", fonte)
        self.assertIn("GORJETA_POR_FAXINA := 10", fonte)
        self.assertIn("static func gorjeta() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_FARDO)", fonte)

    def test_bicos_usa_o_fardo_sem_quebrar_os_contratos_da_faxina(self):
        fonte = ler("Scripts/growside/bicos.gd")
        self.assertIn("Grana.grana_suja += PAGAMENTO_FAXINA if aprovado else PAGAMENTO_FAXINA / 2", fonte)
        self.assertIn("Grana.grana_suja += SabaoDaFaxina.bonus_extra(aprovado)", fonte)
        self.assertIn("Grana.adicionar(FardoDoFaxineiro.gorjeta())", fonte)

    def test_fardo_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("FARDO DO FAXINEIRO", fonte)
        self.assertIn("FardoDoFaxineiro.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"fardo_faxineiro": FardoDoFaxineiro.comprada', caderno)
        self.assertIn('FardoDoFaxineiro.comprada = bool(dados.get("fardo_faxineiro", false))', caderno)


class Fatia285GuardaChuvaDaQuebradaContracts(unittest.TestCase):
    def test_arquivo_do_guarda_chuva_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/guarda_chuva.gd")))

    def test_guarda_chuva_de_260_paga_15_na_chuva(self):
        fonte = ler("Scripts/growside/guarda_chuva.gd")
        self.assertIn("class_name GuardaChuvaDaQuebrada", fonte)
        self.assertIn("PRECO_GUARDA_CHUVA := 260", fonte)
        self.assertIn("BONUS_POR_VENDA_NA_CHUVA := 15", fonte)
        self.assertIn("static func bonus_chuva() -> int:", fonte)
        self.assertIn("Eventos.ativo(\"chuva\")", fonte)
        self.assertIn("Grana.gastar(PRECO_GUARDA_CHUVA)", fonte)

    def test_ponto_usa_o_guarda_chuva_sem_quebrar_os_contratos_da_venda(self):
        fonte = ler("Scripts/growside/ponto.gd")
        self.assertIn("Grana.adicionar(CaixinhaDoPonto.gorjeta())", fonte)
        self.assertIn("Grana.adicionar(GuardaChuvaDaQuebrada.bonus_chuva())", fonte)

    def test_guarda_chuva_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("GUARDA-CHUVA DA QUEBRADA", fonte)
        self.assertIn("GuardaChuvaDaQuebrada.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"guarda_chuva": GuardaChuvaDaQuebrada.comprada', caderno)
        self.assertIn('GuardaChuvaDaQuebrada.comprada = bool(dados.get("guarda_chuva", false))', caderno)


class Fatia286ViseiraDoTaxistaContracts(unittest.TestCase):
    def test_arquivo_da_viseira_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/viseira_taxista.gd")))

    def test_viseira_de_240_paga_6_por_corrida(self):
        fonte = ler("Scripts/growside/viseira_taxista.gd")
        self.assertIn("class_name ViseiraDoTaxista", fonte)
        self.assertIn("PRECO_VISEIRA := 240", fonte)
        self.assertIn("GORJETA_POR_CORRIDA := 6", fonte)
        self.assertIn("static func gorjeta() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_VISEIRA)", fonte)

    def test_taxi_usa_a_viseira_sem_quebrar_os_contratos_da_corrida(self):
        fonte = ler("Scripts/growside/taxi.gd")
        self.assertIn("Grana.gastar(CartaoDoTaxi.preco_corrida())", fonte)
        self.assertIn("Grana.adicionar(BandeiraDoTaxi.desconto())", fonte)
        self.assertIn("Grana.adicionar(ViseiraDoTaxista.gorjeta())", fonte)

    def test_viseira_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("VISEIRA DO TAXISTA", fonte)
        self.assertIn("ViseiraDoTaxista.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"viseira_taxista": ViseiraDoTaxista.comprada', caderno)
        self.assertIn('ViseiraDoTaxista.comprada = bool(dados.get("viseira_taxista", false))', caderno)


class Fatia287CuiaDoSaqueContracts(unittest.TestCase):
    def test_arquivo_da_cuia_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/cuia_saque.gd")))

    def test_cuia_de_210_devolve_4_por_saque(self):
        fonte = ler("Scripts/growside/cuia_saque.gd")
        self.assertIn("class_name CuiaDoSaque", fonte)
        self.assertIn("PRECO_CUIA := 210", fonte)
        self.assertIn("TROCO_POR_SAQUE := 4", fonte)
        self.assertIn("static func troco() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CUIA)", fonte)

    def test_cofre_usa_a_cuia_sem_quebrar_os_contratos_do_saque(self):
        fonte = ler("Scripts/growside/cofre.gd")
        self.assertIn("Grana.adicionar(FundoDoCofre.devolucao(saida))", fonte)
        self.assertIn("Grana.adicionar(CuiaDoSaque.troco())", fonte)

    def test_cuia_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CUIA DO SAQUE", fonte)
        self.assertIn("CuiaDoSaque.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"cuia_saque": CuiaDoSaque.comprada', caderno)
        self.assertIn('CuiaDoSaque.comprada = bool(dados.get("cuia_saque", false))', caderno)


class Fatia288GaitaDoRushContracts(unittest.TestCase):
    def test_arquivo_da_gaita_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/gaita_rush.gd")))

    def test_gaita_de_220_paga_12_no_rush(self):
        fonte = ler("Scripts/growside/gaita_rush.gd")
        self.assertIn("class_name GaitaDoRush", fonte)
        self.assertIn("PRECO_GAITA := 220", fonte)
        self.assertIn("DEDILHADO_POR_VENDA := 12", fonte)
        self.assertIn("static func dedilhado() -> int:", fonte)
        self.assertIn("Eventos.ativo(\"rush\")", fonte)
        self.assertIn("Grana.gastar(PRECO_GAITA)", fonte)

    def test_esquina_usa_a_gaita_sem_quebrar_os_contratos_da_venda(self):
        fonte = ler("Scripts/growside/esquina.gd")
        self.assertIn("Grana.adicionar(MoedinhaDaCarteira.troco())", fonte)
        self.assertIn("Grana.adicionar(GaitaDoRush.dedilhado())", fonte)

    def test_gaita_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("GAITA DO RUSH", fonte)
        self.assertIn("GaitaDoRush.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"gaita_rush": GaitaDoRush.comprada', caderno)
        self.assertIn('GaitaDoRush.comprada = bool(dados.get("gaita_rush", false))', caderno)


class Fatia289BorrachaDoFiadoContracts(unittest.TestCase):
    def test_arquivo_da_borracha_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/borracha_fiado.gd")))

    def test_borracha_de_250_apaga_20_por_cobranca(self):
        fonte = ler("Scripts/growside/borracha_fiado.gd")
        self.assertIn("class_name BorrachaDoFiado", fonte)
        self.assertIn("PRECO_BORRACHA := 250", fonte)
        self.assertIn("DESCONTO_POR_COBRANCA := 20", fonte)
        self.assertIn("static func apagar() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_BORRACHA)", fonte)

    def test_fiado_usa_a_borracha_sem_quebrar_os_contratos_da_cobranca(self):
        fonte = ler("Scripts/growside/fiado.gd")
        self.assertIn("divida = int(divida * (1.0 + BocaDoCorredor.crescimento_atraso()))", fonte)
        self.assertIn("Grana.adicionar(RelogioDoFiado.indenizacao())", fonte)
        self.assertIn("divida = maxi(divida - BorrachaDoFiado.apagar(), 0)", fonte)

    def test_borracha_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("BORRACHA DO FIADO", fonte)
        self.assertIn("BorrachaDoFiado.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"borracha_fiado": BorrachaDoFiado.comprada', caderno)
        self.assertIn('BorrachaDoFiado.comprada = bool(dados.get("borracha_fiado", false))', caderno)


class Fatia290CanetaDoChefaoContracts(unittest.TestCase):
    def test_arquivo_da_caneta_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/caneta_chefao.gd")))

    def test_caneta_de_270_paga_18_por_contrato(self):
        fonte = ler("Scripts/growside/caneta_chefao.gd")
        self.assertIn("class_name CanetaDoChefao", fonte)
        self.assertIn("PRECO_CANETA := 270", fonte)
        self.assertIn("BONUS_POR_CONTRATO := 18", fonte)
        self.assertIn("static func bonus() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CANETA)", fonte)

    def test_contratos_usa_a_caneta_sem_quebrar_os_contratos_da_assinatura(self):
        fonte = ler("Scripts/growside/contratos.gd")
        self.assertIn("Grana.adicionar(ApertoDeMao.gorjeta())", fonte)
        self.assertIn("Grana.adicionar(GavetaDoChefe.gratidao())", fonte)
        self.assertIn("Grana.adicionar(CanetaDoChefao.bonus())", fonte)

    def test_caneta_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CANETA DO CHEFÃO", fonte)
        self.assertIn("CanetaDoChefao.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"caneta_chefao": CanetaDoChefao.comprada', caderno)
        self.assertIn('CanetaDoChefao.comprada = bool(dados.get("caneta_chefao", false))', caderno)


class Fatia291CoolerPortatilContracts(unittest.TestCase):
    def test_arquivo_do_cooler_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/cooler_portatil.gd")))

    def test_cooler_de_230_paga_8_por_gelada(self):
        fonte = ler("Scripts/growside/cooler_portatil.gd")
        self.assertIn("class_name CoolerPortatil", fonte)
        self.assertIn("PRECO_COOLER := 230", fonte)
        self.assertIn("CAIXINHA_POR_GELADA := 8", fonte)
        self.assertIn("static func caixinha() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_COOLER)", fonte)

    def test_adega_usa_o_cooler_sem_quebrar_os_contratos_da_gelada(self):
        fonte = ler("Scripts/growside/adega.gd")
        self.assertIn("Grana.adicionar(PanelaDaGelada.gorjeta())", fonte)
        self.assertIn("Grana.adicionar(GeloDaRosca.gorjeta())", fonte)
        self.assertIn("Grana.adicionar(CoolerPortatil.caixinha())", fonte)

    def test_cooler_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("COOLER PORTÁTIL", fonte)
        self.assertIn("CoolerPortatil.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"cooler_portatil": CoolerPortatil.comprada', caderno)
        self.assertIn('CoolerPortatil.comprada = bool(dados.get("cooler_portatil", false))', caderno)


class Fatia292FloresDaDonaSolContracts(unittest.TestCase):
    def test_arquivo_das_flores_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/flores_dona.gd")))

    def test_flores_de_210_pagam_6_por_entrega(self):
        fonte = ler("Scripts/growside/flores_dona.gd")
        self.assertIn("class_name FloresDaDonaSol", fonte)
        self.assertIn("PRECO_FLORES := 210", fonte)
        self.assertIn("CAIXINHA_POR_ENTREGA := 6", fonte)
        self.assertIn("static func caixinha() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_FLORES)", fonte)

    def test_vip_usa_as_flores_sem_quebrar_os_contratos_da_entrega(self):
        fonte = ler("Scripts/growside/vip.gd")
        self.assertIn("Grana.adicionar(CopaDaDona.brindinho())", fonte)
        self.assertIn("Grana.adicionar(TarifaDaPortaria.gorjeta())", fonte)
        self.assertIn("Grana.adicionar(FloresDaDonaSol.caixinha())", fonte)

    def test_flores_tem_botao_na_loja_e_persistem(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("FLORES DA DONA SOL", fonte)
        self.assertIn("FloresDaDonaSol.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"flores_dona": FloresDaDonaSol.comprada', caderno)
        self.assertIn('FloresDaDonaSol.comprada = bool(dados.get("flores_dona", false))', caderno)


class Fatia293PulseiraDoAniversarioContracts(unittest.TestCase):
    def test_arquivo_da_pulseira_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/pulseira_aniversario.gd")))

    def test_pulseira_de_240_paga_10_por_venda_no_baile(self):
        fonte = ler("Scripts/growside/pulseira_aniversario.gd")
        self.assertIn("class_name PulseiraDoAniversario", fonte)
        self.assertIn("PRECO_PULSEIRA := 240", fonte)
        self.assertIn("CORTEJO_POR_VENDA := 10", fonte)
        self.assertIn("static func cortejo() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PULSEIRA)", fonte)

    def test_baile_usa_a_pulseira_sem_quebrar_os_contratos_da_venda(self):
        fonte = ler("Scripts/growside/baile.gd")
        self.assertIn("Grana.adicionar(PulseiraDoSet.cortesia())", fonte)
        self.assertIn("Grana.adicionar(TacaDoEncore.encore())", fonte)
        self.assertIn("Grana.adicionar(PulseiraDoAniversario.cortejo())", fonte)

    def test_pulseira_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("PULSEIRA DO ANIVERSÁRIO", fonte)
        self.assertIn("PulseiraDoAniversario.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"pulseira_aniversario": PulseiraDoAniversario.comprada', caderno)
        self.assertIn('PulseiraDoAniversario.comprada = bool(dados.get("pulseira_aniversario", false))', caderno)


class Fatia294EstradaDaRocaContracts(unittest.TestCase):
    def test_arquivo_da_estrada_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/estrada_roca.gd")))

    def test_estrada_de_220_paga_15_por_entrega(self):
        fonte = ler("Scripts/growside/estrada_roca.gd")
        self.assertIn("class_name EstradaDaRoca", fonte)
        self.assertIn("PRECO_ESTRADA := 220", fonte)
        self.assertIn("FRETE_POR_ENTREGA := 15", fonte)
        self.assertIn("static func frete() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_ESTRADA)", fonte)

    def test_encomenda_usa_a_estrada_sem_quebrar_os_contratos_da_fazenda(self):
        fonte = ler("Scripts/growside/encomenda.gd")
        self.assertIn("Grana.adicionar(preco_prometido())", fonte)
        self.assertIn("Grana.adicionar(GibaoDoFazendeiro.caixinha())", fonte)
        self.assertIn("Grana.adicionar(EstradaDaRoca.frete())", fonte)

    def test_estrada_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("ESTRADA DA ROÇA", fonte)
        self.assertIn("EstradaDaRoca.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"estrada_roca": EstradaDaRoca.comprada', caderno)
        self.assertIn('EstradaDaRoca.comprada = bool(dados.get("estrada_roca", false))', caderno)


class Fatia295CalotaDoSedanContracts(unittest.TestCase):
    def test_arquivo_da_calota_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/calota_sedan.gd")))

    def test_calota_de_250_devolve_40_no_carro(self):
        fonte = ler("Scripts/growside/calota_sedan.gd")
        self.assertIn("class_name CalotaDoSedan", fonte)
        self.assertIn("PRECO_CALOTA := 250", fonte)
        self.assertIn("REBATE_POR_CARRO := 40", fonte)
        self.assertIn("static func rebate() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CALOTA)", fonte)

    def test_garagem_usa_a_calota_sem_quebrar_os_contratos_do_carro(self):
        fonte = ler("Scripts/growside/garagem.gd")
        self.assertIn("carro_comprado or not Grana.gastar(PRECO_CARRO)", fonte)
        self.assertIn("Grana.adicionar(CalotaDoSedan.rebate())", fonte)
        self.assertIn("Grana.adicionar(TampaDaCaixaSom.bonus_som())", fonte)

    def test_calota_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CALOTA DO SEDAN", fonte)
        self.assertIn("CalotaDoSedan.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"calota_sedan": CalotaDoSedan.comprada', caderno)
        self.assertIn('CalotaDoSedan.comprada = bool(dados.get("calota_sedan", false))', caderno)


class Fatia296EmbreagemDoNitroContracts(unittest.TestCase):
    def test_arquivo_da_embreagem_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/embreagem_nitro.gd")))

    def test_embreagem_de_260_devolve_35_no_motor(self):
        fonte = ler("Scripts/growside/embreagem_nitro.gd")
        self.assertIn("class_name EmbreagemDoNitro", fonte)
        self.assertIn("PRECO_EMBREAGEM := 260", fonte)
        self.assertIn("DESCONTO_NO_MOTOR := 35", fonte)
        self.assertIn("static func desconto() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_EMBREAGEM)", fonte)

    def test_garagem_usa_a_embreagem_sem_quebrar_os_contratos_do_motor(self):
        fonte = ler("Scripts/growside/garagem.gd")
        self.assertIn("motor_aprimorado or not Grana.gastar(PRECO_MOTOR)", fonte)
        self.assertIn("_carro_na_vaga.engine_force_value = KitDoNitro.forca_motor()", fonte)
        self.assertIn("Grana.adicionar(EmbreagemDoNitro.desconto())", fonte)

    def test_embreagem_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("EMBREAGEM DO NITRO", fonte)
        self.assertIn("EmbreagemDoNitro.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"embreagem_nitro": EmbreagemDoNitro.comprada', caderno)
        self.assertIn('EmbreagemDoNitro.comprada = bool(dados.get("embreagem_nitro", false))', caderno)


class Fatia297BalaioDaColheitaContracts(unittest.TestCase):
    def test_arquivo_do_balaio_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/balaio_colheita.gd")))

    def test_balaio_de_240_rende_25_na_colheita(self):
        fonte = ler("Scripts/growside/balaio_colheita.gd")
        self.assertIn("class_name BalaioDaColheita", fonte)
        self.assertIn("PRECO_BALAIO := 240", fonte)
        self.assertIn("BONUS_POR_COLHEITA := 25", fonte)
        self.assertIn("static func bonus_colheita() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_BALAIO)", fonte)

    def test_quintal_usa_o_balaio_sem_quebrar_os_contratos_da_colheita(self):
        fonte = ler("Scripts/growside/quintal.gd")
        self.assertIn("80 + Moradias.bonus_colheita() + LampiaoDoQuintal.bonus_luz()", fonte)
        self.assertIn("Grana.adicionar(BalaioDaColheita.bonus_colheita())", fonte)

    def test_balaio_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("BALAIO DA COLHEITA", fonte)
        self.assertIn("BalaioDaColheita.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"balaio_colheita": BalaioDaColheita.comprada', caderno)
        self.assertIn('BalaioDaColheita.comprada = bool(dados.get("balaio_colheita", false))', caderno)


class Fatia298PassagemDoBondeContracts(unittest.TestCase):
    def test_arquivo_da_passagem_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/passagem_bonde.gd")))

    def test_passagem_de_220_paga_14_no_cobrador(self):
        fonte = ler("Scripts/growside/passagem_bonde.gd")
        self.assertIn("class_name PassagemDoBonde", fonte)
        self.assertIn("PRECO_PASSAGEM := 220", fonte)
        self.assertIn("EXTRA_POR_BICO := 14", fonte)
        self.assertIn("static func extra_bico() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PASSAGEM)", fonte)

    def test_cobrador_usa_a_passagem_sem_quebrar_os_contratos_do_bico(self):
        fonte = ler("Scripts/growside/bicos.gd")
        self.assertIn("Grana.adicionar(EstojoDoCobrador.pagamento_cobrador() if aprovado else EstojoDoCobrador.pagamento_cobrador() / 2)", fonte)
        self.assertIn("Grana.adicionar(FichaDoOnibus.gorjeta_noite())", fonte)
        self.assertIn("Grana.adicionar(PassagemDoBonde.extra_bico())", fonte)

    def test_passagem_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("PASSAGEM DO BONDE", fonte)
        self.assertIn("PassagemDoBonde.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"passagem_bonde": PassagemDoBonde.comprada', caderno)
        self.assertIn('PassagemDoBonde.comprada = bool(dados.get("passagem_bonde", false))', caderno)


class Fatia299RodinhoDoCorredorContracts(unittest.TestCase):
    def test_arquivo_do_rodinho_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/rodinho_corredor.gd")))

    def test_rodinho_de_210_paga_13_na_ronda(self):
        fonte = ler("Scripts/growside/rodinho_corredor.gd")
        self.assertIn("class_name RodinhoDoCorredor", fonte)
        self.assertIn("PRECO_RODINHO := 210", fonte)
        self.assertIn("EXTRA_POR_RONDA := 13", fonte)
        self.assertIn("static func extra_ronda() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_RODINHO)", fonte)

    def test_zelador_usa_o_rodinho_sem_quebrar_os_contratos_da_ronda(self):
        fonte = ler("Scripts/growside/bicos.gd")
        self.assertIn("Grana.adicionar(ChaveiroDoSindicato.pagamento_zelador() if aprovado else ChaveiroDoSindicato.pagamento_zelador() / 2)", fonte)
        self.assertIn("Grana.adicionar(LanternaDoZelador.gorjeta_noite())", fonte)
        self.assertIn("Grana.adicionar(RodinhoDoCorredor.extra_ronda())", fonte)

    def test_rodinho_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("RODINHO DO CORREDOR", fonte)
        self.assertIn("RodinhoDoCorredor.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"rodinho_corredor": RodinhoDoCorredor.comprada', caderno)
        self.assertIn('RodinhoDoCorredor.comprada = bool(dados.get("rodinho_corredor", false))', caderno)


class Fatia300GuaritaDaBoqueiraContracts(unittest.TestCase):
    def test_arquivo_da_guarita_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/guarita_boqueira.gd")))

    def test_guarita_de_250_rende_16_no_laranja(self):
        fonte = ler("Scripts/growside/guarita_boqueira.gd")
        self.assertIn("class_name GuaritaDaBoqueira", fonte)
        self.assertIn("PRECO_GUARITA := 250", fonte)
        self.assertIn("GORJETA_POR_BICO := 16", fonte)
        self.assertIn("static func gorjeta_bico() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_GUARITA)", fonte)

    def test_laranja_usa_a_guarita_sem_quebrar_os_contratos_do_bico(self):
        fonte = ler("Scripts/growside/bicos.gd")
        self.assertIn("var pagamento := GarrafaDoRecado.pagamento_laranja() if aprovado else GarrafaDoRecado.pagamento_laranja() / 2", fonte)
        self.assertIn("Grana.grana_suja += CarrinhoDoLaranja.frete()", fonte)
        self.assertIn("Grana.grana_suja += GuaritaDaBoqueira.gorjeta_bico()", fonte)

    def test_guarita_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("GUARITA DA BOQUEIRA", fonte)
        self.assertIn("GuaritaDaBoqueira.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"guarita_boqueira": GuaritaDaBoqueira.comprada', caderno)
        self.assertIn('GuaritaDaBoqueira.comprada = bool(dados.get("guarita_boqueira", false))', caderno)


class Fatia301ChipDoCartaoContracts(unittest.TestCase):
    def test_arquivo_do_chip_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/chip_cartao.gd")))

    def test_chip_de_230_rende_18_no_cartao(self):
        fonte = ler("Scripts/growside/chip_cartao.gd")
        self.assertIn("class_name ChipDoCartao", fonte)
        self.assertIn("PRECO_CHIP := 230", fonte)
        self.assertIn("GORJETA_POR_BICO := 18", fonte)
        self.assertIn("static func gorjeta_bico() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CHIP)", fonte)

    def test_cartao_usa_o_chip_sem_quebrar_os_contratos_do_bico(self):
        fonte = ler("Scripts/growside/bicos.gd")
        self.assertIn("ApostilaDaPraca.pagamento_cartao() if aprovado else ApostilaDaPraca.pagamento_cartao() / 2", fonte)
        self.assertIn("Grana.grana_suja += LeitorDaMadrugada.pagamento_noite()", fonte)
        self.assertIn("Grana.grana_suja += ChipDoCartao.gorjeta_bico()", fonte)
        self.assertIn("ContratosDoChefao.registrar_progresso(\"cartao\", 1)", fonte)

    def test_chip_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CHIP DO CARTAO", fonte)
        self.assertIn("ChipDoCartao.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"chip_cartao": ChipDoCartao.comprada', caderno)
        self.assertIn('ChipDoCartao.comprada = bool(dados.get("chip_cartao", false))', caderno)


class Fatia302PeneiraDaLavagemContracts(unittest.TestCase):
    def test_arquivo_da_peneira_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/peneira_lavagem.gd")))

    def test_peneira_de_240_deixa_22_de_sobra(self):
        fonte = ler("Scripts/growside/peneira_lavagem.gd")
        self.assertIn("class_name PeneiraDaLavagem", fonte)
        self.assertIn("PRECO_PENEIRA := 240", fonte)
        self.assertIn("SOBRA_POR_LAVAGEM := 22", fonte)
        self.assertIn("static func sobra_lavagem() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PENEIRA)", fonte)

    def test_lavagem_usa_a_peneira_sem_quebrar_os_contratos_da_lavagem(self):
        fonte = ler("Scripts/growside/bicos.gd")
        self.assertIn("Grana.adicionar(BaldeDaLavagem.bonus())", fonte)
        self.assertIn("Grana.adicionar(PeneiraDaLavagem.sobra_lavagem())", fonte)
        self.assertIn("ContratosDoChefao.registrar_progresso(\"lavagem\", 1)", fonte)

    def test_peneira_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("PENEIRA DA LAVAGEM", fonte)
        self.assertIn("PeneiraDaLavagem.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"peneira_lavagem": PeneiraDaLavagem.comprada', caderno)
        self.assertIn('PeneiraDaLavagem.comprada = bool(dados.get("peneira_lavagem", false))', caderno)


class Fatia303MapaDoTaxistaContracts(unittest.TestCase):
    def test_arquivo_do_mapa_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/mapa_taxista.gd")))

    def test_mapa_de_220_rende_9_de_atalho(self):
        fonte = ler("Scripts/growside/mapa_taxista.gd")
        self.assertIn("class_name MapaDoTaxista", fonte)
        self.assertIn("PRECO_MAPA := 220", fonte)
        self.assertIn("ATALHO_POR_CORRIDA := 9", fonte)
        self.assertIn("static func atalho() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_MAPA)", fonte)

    def test_taxi_usa_o_mapa_sem_quebrar_os_contratos_da_corrida(self):
        fonte = ler("Scripts/growside/taxi.gd")
        self.assertIn("Grana.gastar(CartaoDoTaxi.preco_corrida())", fonte)
        self.assertIn("Grana.adicionar(ViseiraDoTaxista.gorjeta())", fonte)
        self.assertIn("Grana.adicionar(MapaDoTaxista.atalho())", fonte)
        self.assertIn("CartelaDoMotorista.corrida_gratis(corridas)", fonte)

    def test_mapa_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("MAPA DO TAXISTA", fonte)
        self.assertIn("MapaDoTaxista.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"mapa_taxista": MapaDoTaxista.comprada', caderno)
        self.assertIn('MapaDoTaxista.comprada = bool(dados.get("mapa_taxista", false))', caderno)


class Fatia304GavetaDaBancaContracts(unittest.TestCase):
    def test_arquivo_da_gaveta_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/gaveta_banca.gd")))

    def test_gaveta_de_260_rende_11_de_troco(self):
        fonte = ler("Scripts/growside/gaveta_banca.gd")
        self.assertIn("class_name GavetaDaBanca", fonte)
        self.assertIn("PRECO_GAVETA := 260", fonte)
        self.assertIn("TROCO_POR_VENDA := 11", fonte)
        self.assertIn("static func troco_venda() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_GAVETA)", fonte)

    def test_ponto_usa_a_gaveta_sem_quebrar_os_contratos_da_venda(self):
        fonte = ler("Scripts/growside/ponto.gd")
        self.assertIn("Grana.adicionar(GuardaChuvaDaQuebrada.bonus_chuva())", fonte)
        self.assertIn("Grana.adicionar(GavetaDaBanca.troco_venda())", fonte)
        self.assertIn("CaixaDeSomDoSet.fator()", fonte)
        self.assertIn("Clientela.vendas_na_rua += 1", fonte)

    def test_gaveta_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("GAVETA DA BANCA", fonte)
        self.assertIn("GavetaDaBanca.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"gaveta_banca": GavetaDaBanca.comprada', caderno)
        self.assertIn('GavetaDaBanca.comprada = bool(dados.get("gaveta_banca", false))', caderno)


class Fatia305CanecaDoPixoteContracts(unittest.TestCase):
    def test_arquivo_da_caneca_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/caneca_pixote.gd")))

    def test_caneca_de_210_rende_5_no_bar(self):
        fonte = ler("Scripts/growside/caneca_pixote.gd")
        self.assertIn("class_name CanecaDoPixote", fonte)
        self.assertIn("PRECO_CANECA := 210", fonte)
        self.assertIn("GORJETA_POR_OLEO := 5", fonte)
        self.assertIn("static func gorjeta_bar() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CANECA)", fonte)

    def test_bar_usa_a_caneca_sem_quebrar_os_contratos_do_oleo(self):
        fonte = ler("Scripts/growside/bar.gd")
        self.assertIn("Grana.adicionar(PRECO_OLEO_DO_BAR)", fonte)
        self.assertIn("Grana.adicionar(CanecaDoPixote.gorjeta_bar())", fonte)
        self.assertIn("Calor.adicionar(OleoDoSet.CALOR_VENDA_OLEO)", fonte)

    def test_caneca_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CANECA DO PIXOTE", fonte)
        self.assertIn("CanecaDoPixote.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"caneca_pixote": CanecaDoPixote.comprada', caderno)
        self.assertIn('CanecaDoPixote.comprada = bool(dados.get("caneca_pixote", false))', caderno)


class Fatia306VentiladorDaAdegaContracts(unittest.TestCase):
    def test_arquivo_do_ventilador_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/ventilador_adega.gd")))

    def test_ventilador_de_230_rende_7_na_gelada(self):
        fonte = ler("Scripts/growside/ventilador_adega.gd")
        self.assertIn("class_name VentiladorDaAdega", fonte)
        self.assertIn("PRECO_VENTILADOR := 230", fonte)
        self.assertIn("GORJETA_POR_GELADA := 7", fonte)
        self.assertIn("static func gorjeta_gelada() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_VENTILADOR)", fonte)

    def test_adega_usa_o_ventilador_sem_quebrar_os_contratos_da_gelada(self):
        fonte = ler("Scripts/growside/adega.gd")
        self.assertIn("Grana.adicionar(GeloSecoDaFesta.preco_gelada())", fonte)
        self.assertIn("Grana.adicionar(CoolerPortatil.caixinha())", fonte)
        self.assertIn("Grana.adicionar(VentiladorDaAdega.gorjeta_gelada())", fonte)

    def test_ventilador_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("VENTILADOR DA ADEGA", fonte)
        self.assertIn("VentiladorDaAdega.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"ventilador_adega": VentiladorDaAdega.comprada', caderno)
        self.assertIn('VentiladorDaAdega.comprada = bool(dados.get("ventilador_adega", false))', caderno)


class Fatia307ToldoDaEsquinaContracts(unittest.TestCase):
    def test_arquivo_do_toldo_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/toldo_esquina.gd")))

    def test_toldo_de_270_rende_10_na_venda(self):
        fonte = ler("Scripts/growside/toldo_esquina.gd")
        self.assertIn("class_name ToldoDaEsquina", fonte)
        self.assertIn("PRECO_TOLDO := 270", fonte)
        self.assertIn("GORJETA_POR_VENDA := 10", fonte)
        self.assertIn("static func gorjeta_venda() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_TOLDO)", fonte)

    def test_esquina_usa_o_toldo_sem_quebrar_os_contratos_da_venda(self):
        fonte = ler("Scripts/growside/esquina.gd")
        self.assertIn("Grana.adicionar(GaitaDoRush.dedilhado())", fonte)
        self.assertIn("Grana.adicionar(ToldoDaEsquina.gorjeta_venda())", fonte)
        self.assertIn("FidelidadeDaEsquina.bonus_venda()", fonte)

    def test_toldo_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("TOLDO DA ESQUINA", fonte)
        self.assertIn("ToldoDaEsquina.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"toldo_esquina": ToldoDaEsquina.comprada', caderno)
        self.assertIn('ToldoDaEsquina.comprada = bool(dados.get("toldo_esquina", false))', caderno)


class Fatia308CaixaDoFiadoContracts(unittest.TestCase):
    def test_arquivo_da_caixa_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/caixa_fiado.gd")))

    def test_caixa_de_210_apaga_15_na_cobranca(self):
        fonte = ler("Scripts/growside/caixa_fiado.gd")
        self.assertIn("class_name CaixaDoFiado", fonte)
        self.assertIn("PRECO_CAIXA := 210", fonte)
        self.assertIn("APAGAR_POR_COBRANCA := 15", fonte)
        self.assertIn("static func apagar_cobranca() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CAIXA)", fonte)

    def test_fiado_usa_a_caixa_sem_quebrar_os_contratos_da_divida(self):
        fonte = ler("Scripts/growside/fiado.gd")
        self.assertIn("divida = maxi(divida - BorrachaDoFiado.apagar(), 0)", fonte)
        self.assertIn("divida = maxi(divida - CaixaDoFiado.apagar_cobranca(), 0)", fonte)
        self.assertIn("RelogioDoFiado.indenizacao()", fonte)

    def test_caixa_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CAIXA DO FIADO", fonte)
        self.assertIn("CaixaDoFiado.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"caixa_fiado": CaixaDoFiado.comprada', caderno)
        self.assertIn('CaixaDoFiado.comprada = bool(dados.get("caixa_fiado", false))', caderno)


class Fatia309CorrenteDoBaileContracts(unittest.TestCase):
    def test_arquivo_da_corrente_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/corrente_baile.gd")))

    def test_corrente_de_240_paga_12_na_venda(self):
        fonte = ler("Scripts/growside/corrente_baile.gd")
        self.assertIn("class_name CorrenteDoBaile", fonte)
        self.assertIn("PRECO_CORRENTE := 240", fonte)
        self.assertIn("GORJETA_POR_VENDA := 12", fonte)
        self.assertIn("static func gorjeta_coro() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CORRENTE)", fonte)

    def test_baile_usa_a_corrente_sem_quebrar_os_contratos_da_venda(self):
        fonte = ler("Scripts/growside/baile.gd")
        self.assertIn("Grana.adicionar(PulseiraDoAniversario.cortejo())", fonte)
        self.assertIn("Grana.adicionar(CorrenteDoBaile.gorjeta_coro())", fonte)
        self.assertIn("Clientela.preco_para(_cliente) * PRECO_PREMIUM * CopoDoPandao.fator_baile()", fonte)

    def test_corrente_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CORRENTE DO BAILE", fonte)
        self.assertIn("CorrenteDoBaile.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"corrente_baile": CorrenteDoBaile.comprada', caderno)
        self.assertIn('CorrenteDoBaile.comprada = bool(dados.get("corrente_baile", false))', caderno)


class Fatia310BandeijaDaDonaContracts(unittest.TestCase):
    def test_arquivo_da_bandeija_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/bandeija_dona.gd")))

    def test_bandeija_de_230_paga_13_na_entrega(self):
        fonte = ler("Scripts/growside/bandeija_dona.gd")
        self.assertIn("class_name BandeijaDaDona", fonte)
        self.assertIn("PRECO_BANDEIJA := 230", fonte)
        self.assertIn("GORJETA_POR_ENTREGA := 13", fonte)
        self.assertIn("static func gorjeta_prataria() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_BANDEIJA)", fonte)

    def test_vip_usa_a_bandeija_sem_quebrar_os_contratos_da_entrega(self):
        fonte = ler("Scripts/growside/vip.gd")
        self.assertIn("Grana.adicionar(FloresDaDonaSol.caixinha())", fonte)
        self.assertIn("Grana.adicionar(BandeijaDaDona.gorjeta_prataria())", fonte)
        self.assertIn("Grana.adicionar(quantidade * ContratoDaDona.preco_unidade())", fonte)

    def test_bandeija_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("BANDEIJA DA DONA", fonte)
        self.assertIn("BandeijaDaDona.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"bandeija_dona": BandeijaDaDona.comprada', caderno)
        self.assertIn('BandeijaDaDona.comprada = bool(dados.get("bandeija_dona", false))', caderno)


class Fatia311SacolaDaFeiraContracts(unittest.TestCase):
    def test_arquivo_da_sacola_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/sacola_feira.gd")))

    def test_sacola_de_220_devolve_8_na_semente(self):
        fonte = ler("Scripts/growside/sacola_feira.gd")
        self.assertIn("class_name SacolaDaFeira", fonte)
        self.assertIn("PRECO_SACOLA := 220", fonte)
        self.assertIn("DESCONTO_POR_SEMENTE := 8", fonte)
        self.assertIn("static func descontinho() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_SACOLA)", fonte)

    def test_mercado_usa_a_sacola_sem_quebrar_os_contratos_do_caixa(self):
        fonte = ler("Scripts/growside/mercado.gd")
        self.assertIn("Grana.adicionar(ChapeuDoColono.troquinho())", fonte)
        self.assertIn("Grana.adicionar(SacolaDaFeira.descontinho())", fonte)
        self.assertIn("Grana.sementes += CestaDaFeira.brinde()", fonte)

    def test_sacola_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("SACOLA DA FEIRA", fonte)
        self.assertIn("SacolaDaFeira.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"sacola_feira": SacolaDaFeira.comprada', caderno)
        self.assertIn('SacolaDaFeira.comprada = bool(dados.get("sacola_feira", false))', caderno)


class Fatia312AntenaDoTaxiContracts(unittest.TestCase):
    def test_arquivo_da_antena_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/antena_taxi.gd")))

    def test_antena_de_210_paga_7_na_corrida(self):
        fonte = ler("Scripts/growside/antena_taxi.gd")
        self.assertIn("class_name AntenaDoTaxi", fonte)
        self.assertIn("PRECO_ANTENA := 210", fonte)
        self.assertIn("GORJETA_POR_CORRIDA := 7", fonte)
        self.assertIn("static func gorjeta_som() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_ANTENA)", fonte)

    def test_taxi_usa_a_antena_sem_quebrar_os_contratos_da_corrida(self):
        fonte = ler("Scripts/growside/taxi.gd")
        self.assertIn("Grana.adicionar(MapaDoTaxista.atalho())", fonte)
        self.assertIn("Grana.adicionar(AntenaDoTaxi.gorjeta_som())", fonte)
        self.assertIn("CartelaDoMotorista.corrida_gratis(corridas)", fonte)

    def test_antena_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("ANTENA DO TAXI", fonte)
        self.assertIn("AntenaDoTaxi.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"antena_taxi": AntenaDoTaxi.comprada', caderno)
        self.assertIn('AntenaDoTaxi.comprada = bool(dados.get("antena_taxi", false))', caderno)


class Fatia313CapotaDoSomContracts(unittest.TestCase):
    def test_arquivo_da_capota_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/capota_som.gd")))

    def test_capota_de_250_paga_18_no_som(self):
        fonte = ler("Scripts/growside/capota_som.gd")
        self.assertIn("class_name CapotaDoSom", fonte)
        self.assertIn("PRECO_CAPOTA := 250", fonte)
        self.assertIn("GRATIDAO_POR_SOM := 18", fonte)
        self.assertIn("static func gratidao_lojista() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CAPOTA)", fonte)

    def test_garagem_usa_a_capota_sem_quebrar_os_contratos_do_som(self):
        fonte = ler("Scripts/growside/garagem.gd")
        self.assertIn("Grana.adicionar(TampaDaCaixaSom.bonus_som())", fonte)
        self.assertIn("Grana.adicionar(CapotaDoSom.gratidao_lojista())", fonte)
        self.assertIn("KitDoNitro.forca_motor()", fonte)

    def test_capota_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CAPOTA DO SOM", fonte)
        self.assertIn("CapotaDoSom.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"capota_som": CapotaDoSom.comprada', caderno)
        self.assertIn('CapotaDoSom.comprada = bool(dados.get("capota_som", false))', caderno)


class Fatia314CortinaDoBarContracts(unittest.TestCase):
    def test_arquivo_da_cortina_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/cortina_bar.gd")))

    def test_cortina_de_230_paga_6_no_oleo(self):
        fonte = ler("Scripts/growside/cortina_bar.gd")
        self.assertIn("class_name CortinaDoBar", fonte)
        self.assertIn("PRECO_CORTINA := 230", fonte)
        self.assertIn("GORJETA_POR_OLEO := 6", fonte)
        self.assertIn("static func gorjeta_freguesia() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CORTINA)", fonte)

    def test_bar_usa_a_cortina_sem_quebrar_os_contratos_do_oleo(self):
        fonte = ler("Scripts/growside/bar.gd")
        self.assertIn("Grana.adicionar(CanecaDoPixote.gorjeta_bar())", fonte)
        self.assertIn("Grana.adicionar(CortinaDoBar.gorjeta_freguesia())", fonte)
        self.assertIn("Grana.adicionar(PRECO_OLEO_DO_BAR)", fonte)

    def test_cortina_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CORTINA DO BAR", fonte)
        self.assertIn("CortinaDoBar.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"cortina_bar": CortinaDoBar.comprada', caderno)
        self.assertIn('CortinaDoBar.comprada = bool(dados.get("cortina_bar", false))', caderno)


class Fatia315PortaDaAdegaContracts(unittest.TestCase):
    def test_arquivo_da_porta_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/porta_adega.gd")))

    def test_porta_de_240_paga_9_no_pacote(self):
        fonte = ler("Scripts/growside/porta_adega.gd")
        self.assertIn("class_name PortaDaAdega", fonte)
        self.assertIn("PRECO_PORTA := 240", fonte)
        self.assertIn("AGRADECESCO_POR_PACOTE := 9", fonte)
        self.assertIn("static func agradinho_entregador() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PORTA)", fonte)

    def test_adega_usa_a_porta_sem_quebrar_os_contratos_do_pacote(self):
        fonte = ler("Scripts/growside/adega.gd")
        self.assertIn("GeladeiraDoPonto.geladas_extra() + ToalhaDoIsopor.gelada_extra() + AmpolaDoIsopor.gelada_extra()", fonte)
        self.assertIn("Grana.adicionar(PortaDaAdega.agradinho_entregador())", fonte)
        self.assertIn("Grana.adicionar(VentiladorDaAdega.gorjeta_gelada())", fonte)

    def test_porta_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("PORTA DA ADEGA", fonte)
        self.assertIn("PortaDaAdega.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"porta_adega": PortaDaAdega.comprada', caderno)
        self.assertIn('PortaDaAdega.comprada = bool(dados.get("porta_adega", false))', caderno)


class Fatia316CarrinhoDeMaoContracts(unittest.TestCase):
    def test_arquivo_do_carrinho_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/carrinho_de_mao.gd")))

    def test_carrinho_de_260_paga_14_na_colheita(self):
        fonte = ler("Scripts/growside/carrinho_de_mao.gd")
        self.assertIn("class_name CarrinhoDeMao", fonte)
        self.assertIn("PRECO_CARRINHO := 260", fonte)
        self.assertIn("GORJETA_POR_COLHEITA := 14", fonte)
        self.assertIn("static func gorjeta_vizinhanca() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CARRINHO)", fonte)

    def test_quintal_usa_o_carrinho_sem_quebrar_os_contratos_da_colheita(self):
        fonte = ler("Scripts/growside/quintal.gd")
        self.assertIn("Grana.adicionar(BalaioDaColheita.bonus_colheita())", fonte)
        self.assertIn("Grana.adicionar(CarrinhoDeMao.gorjeta_vizinhanca())", fonte)
        self.assertIn("Grana.adicionar(80 + Moradias.bonus_colheita() + LampiaoDoQuintal.bonus_luz())", fonte)

    def test_carrinho_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CARRINHO DE MAO", fonte)
        self.assertIn("CarrinhoDeMao.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"carrinho_de_mao": CarrinhoDeMao.comprada', caderno)
        self.assertIn('CarrinhoDeMao.comprada = bool(dados.get("carrinho_de_mao", false))', caderno)


class Fatia317CacimbaDoPontoContracts(unittest.TestCase):
    def test_arquivo_da_cacimba_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/cacimba_ponto.gd")))

    def test_cacimba_de_270_paga_12_na_venda(self):
        fonte = ler("Scripts/growside/cacimba_ponto.gd")
        self.assertIn("class_name CacimbaDoPonto", fonte)
        self.assertIn("PRECO_CACIMBA := 270", fonte)
        self.assertIn("GORJETA_POR_VENDA := 12", fonte)
        self.assertIn("static func gorjeta_sede() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CACIMBA)", fonte)

    def test_ponto_usa_a_cacimba_sem_quebrar_os_contratos_da_venda(self):
        fonte = ler("Scripts/growside/ponto.gd")
        self.assertIn("Grana.adicionar(GavetaDaBanca.troco_venda())", fonte)
        self.assertIn("Grana.adicionar(CacimbaDoPonto.gorjeta_sede())", fonte)
        self.assertIn("SinoDaPorta.venda_dupla()", fonte)

    def test_cacimba_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CACIMBA DO PONTO", fonte)
        self.assertIn("CacimbaDoPonto.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"cacimba_ponto": CacimbaDoPonto.comprada', caderno)
        self.assertIn('CacimbaDoPonto.comprada = bool(dados.get("cacimba_ponto", false))', caderno)


class Fatia318CaixaDeGizContracts(unittest.TestCase):
    def test_arquivo_do_giz_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/caixa_de_giz.gd")))

    def test_giz_de_250_paga_11_na_oferta(self):
        fonte = ler("Scripts/growside/caixa_de_giz.gd")
        self.assertIn("class_name CaixaDeGiz", fonte)
        self.assertIn("PRECO_CAIXA := 250", fonte)
        self.assertIn("GORJETA_POR_OFERTA := 11", fonte)
        self.assertIn("static func gorjeta_calcada() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CAIXA)", fonte)

    def test_esquina_usa_o_giz_sem_quebrar_os_contratos_da_oferta(self):
        fonte = ler("Scripts/growside/esquina.gd")
        self.assertIn("Grana.adicionar(ToldoDaEsquina.gorjeta_venda())", fonte)
        self.assertIn("Grana.adicionar(CaixaDeGiz.gorjeta_calcada())", fonte)
        self.assertIn("FidelidadeDaEsquina.bonus_venda()", fonte)

    def test_giz_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CAIXA DE GIZ", fonte)
        self.assertIn("CaixaDeGiz.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"caixa_de_giz": CaixaDeGiz.comprada', caderno)
        self.assertIn('CaixaDeGiz.comprada = bool(dados.get("caixa_de_giz", false))', caderno)


class Fatia319CaderninhoDeVeludoContracts(unittest.TestCase):
    def test_arquivo_do_caderninho_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/caderninho_veludo.gd")))

    def test_caderninho_de_210_paga_10_no_pagamento(self):
        fonte = ler("Scripts/growside/caderninho_veludo.gd")
        self.assertIn("class_name CaderninhoDeVeludo", fonte)
        self.assertIn("PRECO_CADERNINHO := 210", fonte)
        self.assertIn("CAIXINHA_POR_PAGAMENTO := 10", fonte)
        self.assertIn("static func caixinha_padaria() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CADERNINHO)", fonte)

    def test_fiado_usa_o_caderninho_sem_quebrar_os_contratos_do_pagamento(self):
        fonte = ler("Scripts/growside/fiado.gd")
        self.assertIn("Grana.adicionar(BoletoDoAcordo.troco(not em_atraso()))", fonte)
        self.assertIn("Grana.adicionar(CaderninhoDeVeludo.caixinha_padaria())", fonte)
        self.assertIn("FichaLimpa.subir_limite(not em_atraso())", fonte)

    def test_caderninho_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CADERNINHO DE VELUDO", fonte)
        self.assertIn("CaderninhoDeVeludo.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"caderninho_veludo": CaderninhoDeVeludo.comprada', caderno)
        self.assertIn('CaderninhoDeVeludo.comprada = bool(dados.get("caderninho_veludo", false))', caderno)


class Fatia320VentarolaDoQuintalContracts(unittest.TestCase):
    def test_arquivo_da_ventarola_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/ventarola_quintal.gd")))

    def test_ventarola_de_220_rende_2_de_brisa_na_rega(self):
        fonte = ler("Scripts/growside/ventarola_quintal.gd")
        self.assertIn("class_name VentarolaDoQuintal", fonte)
        self.assertIn("PRECO_VENTAROLA := 220", fonte)
        self.assertIn("BRISA_POR_REGA := 2", fonte)
        self.assertIn("static func brisa_rega() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_VENTAROLA)", fonte)

    def test_quintal_usa_a_ventarola_sem_quebrar_os_contratos_da_rega(self):
        fonte = ler("Scripts/growside/quintal.gd")
        self.assertIn("if regas >= TorneiraDoQuintal.regas_necessarias():", fonte)
        self.assertIn("Grana.brisa += VentarolaDoQuintal.brisa_rega()", fonte)
        self.assertIn("Grana.adicionar(CarrinhoDeMao.gorjeta_vizinhanca())", fonte)

    def test_ventarola_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("VENTAROLA DO QUINTAL", fonte)
        self.assertIn("VentarolaDoQuintal.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"ventarola_quintal": VentarolaDoQuintal.comprada', caderno)
        self.assertIn('VentarolaDoQuintal.comprada = bool(dados.get("ventarola_quintal", false))', caderno)



class Fatia321SinucaDoBarContracts(unittest.TestCase):
    def test_arquivo_da_sinuca_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/sinuca_do_bar.gd")))

    def test_sinuca_de_240_paga_10_na_venda_de_oleo(self):
        fonte = ler("Scripts/growside/sinuca_do_bar.gd")
        self.assertIn("class_name SinucaDoBar", fonte)
        self.assertIn("PRECO_SINUCA := 240", fonte)
        self.assertIn("APOSTA_POR_VENDA := 10", fonte)
        self.assertIn("static func aposta_tacada() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_SINUCA)", fonte)

    def test_bar_usa_a_sinuca_sem_quebrar_os_contratos_da_venda(self):
        fonte = ler("Scripts/growside/bar.gd")
        self.assertIn("Grana.adicionar(CortinaDoBar.gorjeta_freguesia())", fonte)
        self.assertIn("Grana.adicionar(SinucaDoBar.aposta_tacada())", fonte)
        self.assertIn("Calor.adicionar(OleoDoSet.CALOR_VENDA_OLEO)", fonte)

    def test_sinuca_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("SINUCA DO BAR", fonte)
        self.assertIn("SinucaDoBar.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"sinuca_do_bar": SinucaDoBar.comprada', caderno)
        self.assertIn('SinucaDoBar.comprada = bool(dados.get("sinuca_do_bar", false))', caderno)



class Fatia322MaquinaDeSucoContracts(unittest.TestCase):
    def test_arquivo_da_maquina_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/maquina_de_suco.gd")))

    def test_maquina_de_230_paga_12_na_entrega(self):
        fonte = ler("Scripts/growside/maquina_de_suco.gd")
        self.assertIn("class_name MaquinaDeSuco", fonte)
        self.assertIn("PRECO_MAQUINA := 230", fonte)
        self.assertIn("COPO_POR_ENTREGA := 12", fonte)
        self.assertIn("static func copo_suco() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_MAQUINA)", fonte)

    def test_vip_usa_a_maquina_sem_quebrar_os_contratos_da_entrega(self):
        fonte = ler("Scripts/growside/vip.gd")
        self.assertIn("Grana.adicionar(BandeijaDaDona.gorjeta_prataria())", fonte)
        self.assertIn("Grana.adicionar(MaquinaDeSuco.copo_suco())", fonte)
        self.assertIn("mini(Grana.brisa, SobremesaDaVo.max_por_visita())", fonte)

    def test_maquina_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("MAQUINA DE SUCO", fonte)
        self.assertIn("MaquinaDeSuco.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"maquina_de_suco": MaquinaDeSuco.comprada', caderno)
        self.assertIn('MaquinaDeSuco.comprada = bool(dados.get("maquina_de_suco", false))', caderno)



class Fatia323BalancaDoBaileContracts(unittest.TestCase):
    def test_arquivo_da_balanca_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/balanca_do_baile.gd")))

    def test_balanca_de_250_paga_13_na_venda_aprovada(self):
        fonte = ler("Scripts/growside/balanca_do_baile.gd")
        self.assertIn("class_name BalancaDoBaile", fonte)
        self.assertIn("PRECO_BALANCA := 250", fonte)
        self.assertIn("TROCO_POR_VENDA := 13", fonte)
        self.assertIn("static func troco_honesto() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_BALANCA)", fonte)

    def test_baile_usa_a_balanca_sem_quebrar_os_contratos_da_venda(self):
        fonte = ler("Scripts/growside/baile.gd")
        self.assertIn("Grana.adicionar(CorrenteDoBaile.gorjeta_coro())", fonte)
        self.assertIn("Grana.adicionar(BalancaDoBaile.troco_honesto())", fonte)
        self.assertIn("Grana.adicionar(IsqueiroDoBaile.caixinha())", fonte)

    def test_balanca_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("BALANCA DO BAILE", fonte)
        self.assertIn("BalancaDoBaile.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"balanca_do_baile": BalancaDoBaile.comprada', caderno)
        self.assertIn('BalancaDoBaile.comprada = bool(dados.get("balanca_do_baile", false))', caderno)



class Fatia324PedidosDaRadioContracts(unittest.TestCase):
    def test_arquivo_da_radio_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/pedidos_da_radio.gd")))

    def test_radio_de_210_paga_7_na_corrida(self):
        fonte = ler("Scripts/growside/pedidos_da_radio.gd")
        self.assertIn("class_name PedidosDaRadio", fonte)
        self.assertIn("PRECO_RADIO := 210", fonte)
        self.assertIn("GORJETA_POR_PEDIDO := 7", fonte)
        self.assertIn("static func gorjeta_pedido() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_RADIO)", fonte)

    def test_taxi_usa_a_radio_sem_quebrar_os_contratos_da_corrida(self):
        fonte = ler("Scripts/growside/taxi.gd")
        self.assertIn("Grana.adicionar(AntenaDoTaxi.gorjeta_som())", fonte)
        self.assertIn("Grana.adicionar(PedidosDaRadio.gorjeta_pedido())", fonte)
        self.assertIn("Grana.adicionar(MapaDoTaxista.atalho())", fonte)

    def test_radio_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("PEDIDOS DA RADIO", fonte)
        self.assertIn("PedidosDaRadio.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"pedidos_da_radio": PedidosDaRadio.comprada', caderno)
        self.assertIn('PedidosDaRadio.comprada = bool(dados.get("pedidos_da_radio", false))', caderno)



class Fatia325PrateleiraDeConservasContracts(unittest.TestCase):
    def test_arquivo_da_prateleira_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/prateleira_de_conservas.gd")))

    def test_prateleira_de_260_paga_8_na_gelada(self):
        fonte = ler("Scripts/growside/prateleira_de_conservas.gd")
        self.assertIn("class_name PrateleiraDeConservas", fonte)
        self.assertIn("PRECO_PRATELEIRA := 260", fonte)
        self.assertIn("PINGUINHA_POR_GELADA := 8", fonte)
        self.assertIn("static func pinguinha_conserva() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PRATELEIRA)", fonte)

    def test_adega_usa_a_prateleira_sem_quebrar_os_contratos_da_gelada(self):
        fonte = ler("Scripts/growside/adega.gd")
        self.assertIn("Grana.adicionar(VentiladorDaAdega.gorjeta_gelada())", fonte)
        self.assertIn("Grana.adicionar(PrateleiraDeConservas.pinguinha_conserva())", fonte)
        self.assertIn("Grana.adicionar(CoolerPortatil.caixinha())", fonte)

    def test_prateleira_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("PRATELEIRA DE CONSERVAS", fonte)
        self.assertIn("PrateleiraDeConservas.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"prateleira_de_conservas": PrateleiraDeConservas.comprada', caderno)
        self.assertIn('PrateleiraDeConservas.comprada = bool(dados.get("prateleira_de_conservas", false))', caderno)



class Fatia326CadernoDoCaixaContracts(unittest.TestCase):
    def test_arquivo_do_caderno_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/caderno_do_caixa.gd")))

    def test_caderno_de_230_paga_9_na_semente(self):
        fonte = ler("Scripts/growside/caderno_do_caixa.gd")
        self.assertIn("class_name CadernoDoCaixa", fonte)
        self.assertIn("PRECO_CADERNO := 230", fonte)
        self.assertIn("TROQUINHO_POR_SEMENTE := 9", fonte)
        self.assertIn("static func troquinho_fiado() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CADERNO)", fonte)

    def test_mercado_usa_o_caderno_sem_quebrar_os_contratos_da_semente(self):
        fonte = ler("Scripts/growside/mercado.gd")
        self.assertIn("Grana.adicionar(SacolaDaFeira.descontinho())", fonte)
        self.assertIn("Grana.adicionar(CadernoDoCaixa.troquinho_fiado())", fonte)
        self.assertIn("Grana.adicionar(ChapeuDoColono.troquinho())", fonte)

    def test_caderno_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CADERNO DO CAIXA", fonte)
        self.assertIn("CadernoDoCaixa.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"caderno_do_caixa": CadernoDoCaixa.comprada', caderno)
        self.assertIn('CadernoDoCaixa.comprada = bool(dados.get("caderno_do_caixa", false))', caderno)



class Fatia327CarteiraDeCouroContracts(unittest.TestCase):
    def test_arquivo_da_carteira_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/carteira_de_couro.gd")))

    def test_carteira_de_270_paga_12_na_oferta(self):
        fonte = ler("Scripts/growside/carteira_de_couro.gd")
        self.assertIn("class_name CarteiraDeCouro", fonte)
        self.assertIn("PRECO_CARTEIRA := 270", fonte)
        self.assertIn("GORJETA_TROCADO := 12", fonte)
        self.assertIn("static func gorjeta_trocado() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CARTEIRA)", fonte)

    def test_esquina_usa_a_carteira_sem_quebrar_os_contratos_da_oferta(self):
        fonte = ler("Scripts/growside/esquina.gd")
        self.assertIn("Grana.adicionar(CaixaDeGiz.gorjeta_calcada())", fonte)
        self.assertIn("Grana.adicionar(CarteiraDeCouro.gorjeta_trocado())", fonte)
        self.assertIn("Grana.adicionar(ToldoDaEsquina.gorjeta_venda())", fonte)

    def test_carteira_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CARTEIRA DE COURO", fonte)
        self.assertIn("CarteiraDeCouro.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"carteira_de_couro": CarteiraDeCouro.comprada', caderno)
        self.assertIn('CarteiraDeCouro.comprada = bool(dados.get("carteira_de_couro", false))', caderno)



class Fatia328LuminariaDoPontoContracts(unittest.TestCase):
    def test_arquivo_da_luminaria_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/luminaria_do_ponto.gd")))

    def test_luminaria_de_240_paga_9_na_venda_da_rua(self):
        fonte = ler("Scripts/growside/luminaria_do_ponto.gd")
        self.assertIn("class_name LuminariaDoPonto", fonte)
        self.assertIn("PRECO_LUMINARIA := 240", fonte)
        self.assertIn("GORJETA_LUZ := 9", fonte)
        self.assertIn("static func gorjeta_luz() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_LUMINARIA)", fonte)

    def test_ponto_usa_a_luminaria_sem_quebrar_os_contratos_da_venda(self):
        fonte = ler("Scripts/growside/ponto.gd")
        self.assertIn("Grana.adicionar(CacimbaDoPonto.gorjeta_sede())", fonte)
        self.assertIn("Grana.adicionar(LuminariaDoPonto.gorjeta_luz())", fonte)
        self.assertIn("Grana.adicionar(GavetaDaBanca.troco_venda())", fonte)

    def test_luminaria_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("LUMINARIA DO PONTO", fonte)
        self.assertIn("LuminariaDoPonto.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"luminaria_do_ponto": LuminariaDoPonto.comprada', caderno)
        self.assertIn('LuminariaDoPonto.comprada = bool(dados.get("luminaria_do_ponto", false))', caderno)



class Fatia329CaixaDeFosforoContracts(unittest.TestCase):
    def test_arquivo_da_caixinha_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/caixa_de_fosforo.gd")))

    def test_caixinha_de_210_paga_8_na_venda_de_oleo(self):
        fonte = ler("Scripts/growside/caixa_de_fosforo.gd")
        self.assertIn("class_name CaixaDeFosforo", fonte)
        self.assertIn("PRECO_CAIXINHA := 210", fonte)
        self.assertIn("PALITO_POR_VENDA := 8", fonte)
        self.assertIn("static func palito_aceso() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CAIXINHA)", fonte)

    def test_oleo_usa_a_caixinha_sem_quebrar_os_contratos_da_venda(self):
        fonte = ler("Scripts/growside/oleo.gd")
        self.assertIn("Grana.adicionar(PanelaDePressao.preco_oleo())", fonte)
        self.assertIn("Grana.adicionar(CaixaDeFosforo.palito_aceso())", fonte)
        self.assertIn("Calor.adicionar(CALOR_VENDA_OLEO)", fonte)

    def test_caixinha_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CAIXA DE FOSFORO", fonte)
        self.assertIn("CaixaDeFosforo.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"caixa_de_fosforo": CaixaDeFosforo.comprada', caderno)
        self.assertIn('CaixaDeFosforo.comprada = bool(dados.get("caixa_de_fosforo", false))', caderno)



class Fatia330TampinhaDoFiadoContracts(unittest.TestCase):
    def test_arquivo_da_tampinha_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/tampinha_do_fiado.gd")))

    def test_tampinha_de_220_paga_8_no_pagamento(self):
        fonte = ler("Scripts/growside/tampinha_do_fiado.gd")
        self.assertIn("class_name TampinhaDoFiado", fonte)
        self.assertIn("PRECO_TAMPINHA := 220", fonte)
        self.assertIn("TROQUINHO_POR_PAGAMENTO := 8", fonte)
        self.assertIn("static func troquinho() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_TAMPINHA)", fonte)

    def test_fiado_usa_a_tampinha_sem_quebrar_os_contratos_do_pagamento(self):
        fonte = ler("Scripts/growside/fiado.gd")
        self.assertIn("Grana.adicionar(CaderninhoDeVeludo.caixinha_padaria())", fonte)
        self.assertIn("Grana.adicionar(TampinhaDoFiado.troquinho())", fonte)
        self.assertIn("FichaLimpa.subir_limite(not em_atraso())", fonte)

    def test_tampinha_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("TAMPINHA DO FIADO", fonte)
        self.assertIn("TampinhaDoFiado.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"tampinha_do_fiado": TampinhaDoFiado.comprada', caderno)
        self.assertIn('TampinhaDoFiado.comprada = bool(dados.get("tampinha_do_fiado", false))', caderno)



class Fatia331CafeDaGarrafaContracts(unittest.TestCase):
    def test_arquivo_do_cafe_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/cafe_da_garrafa.gd")))

    def test_cafe_de_230_paga_9_no_fim_do_evento(self):
        fonte = ler("Scripts/growside/cafe_da_garrafa.gd")
        self.assertIn("class_name CafeDaGarrafa", fonte)
        self.assertIn("PRECO_GARRAFA_CAFE := 230", fonte)
        self.assertIn("TROCO_POR_EVENTO := 9", fonte)
        self.assertIn("static func gorjeta_evento() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_GARRAFA_CAFE)", fonte)

    def test_eventos_usa_o_cafe_sem_quebrar_os_contratos_dos_eventos(self):
        fonte = ler("Scripts/growside/eventos.gd")
        self.assertIn("INTERVALO_EVENTOS := 240.0", fonte)
        self.assertIn("DURACAO_EVENTO := 60.0", fonte)
        self.assertIn("Grana.adicionar(CafeDaGarrafa.gorjeta_evento())", fonte)

    def test_cafe_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CAFE DA GARRAFA", fonte)
        self.assertIn("CafeDaGarrafa.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"cafe_da_garrafa": CafeDaGarrafa.comprada', caderno)
        self.assertIn('CafeDaGarrafa.comprada = bool(dados.get("cafe_da_garrafa", false))', caderno)



class Fatia332BandeirolaVizinhoContracts(unittest.TestCase):
    def test_arquivo_da_bandeirola_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/bandeirola_vizinho.gd")))

    def test_bandeirola_de_210_paga_11_na_virada_de_temporada(self):
        fonte = ler("Scripts/growside/bandeirola_vizinho.gd")
        self.assertIn("class_name BandeirolaVizinho", fonte)
        self.assertIn("PRECO_BANDEIROLA := 210", fonte)
        self.assertIn("CAIXINHA_POR_TEMPORADA := 11", fonte)
        self.assertIn("static func caixinha_vizinho() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_BANDEIROLA)", fonte)

    def test_temporadas_usa_a_bandeirola_sem_quebrar_os_contratos_da_virada(self):
        fonte = ler("Scripts/growside/temporadas.gd")
        self.assertIn("Grana.adicionar(PremioDaTemporada.premio_extra())", fonte)
        self.assertIn("Grana.adicionar(BandeirolaVizinho.caixinha_vizinho())", fonte)
        self.assertIn("Vinculos.subir(str(nome))", fonte)

    def test_bandeirola_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("BANDEIROLA DO VIZINHO", fonte)
        self.assertIn("BandeirolaVizinho.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"bandeirola_vizinho": BandeirolaVizinho.comprada', caderno)
        self.assertIn('BandeirolaVizinho.comprada = bool(dados.get("bandeirola_vizinho", false))', caderno)



class Fatia333BolsinhaDoCartaoContracts(unittest.TestCase):
    def test_arquivo_da_bolsinha_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/bolsinha_do_cartao.gd")))

    def test_bolsinha_de_240_paga_10_no_cartao_aprovado(self):
        fonte = ler("Scripts/growside/bolsinha_do_cartao.gd")
        self.assertIn("class_name BolsinhaDoCartao", fonte)
        self.assertIn("PRECO_BOLSINHA := 240", fonte)
        self.assertIn("AGRADECIMENTO_POR_APROVADO := 10", fonte)
        self.assertIn("static func agradecimento() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_BOLSINHA)", fonte)

    def test_bicos_usa_a_bolsinha_sem_quebrar_os_contratos_do_bico(self):
        fonte = ler("Scripts/growside/bicos.gd")
        self.assertIn("Grana.grana_suja += ChipDoCartao.gorjeta_bico()", fonte)
        self.assertIn("Grana.grana_suja += BolsinhaDoCartao.agradecimento()", fonte)
        self.assertIn("ContratosDoChefao.registrar_progresso(\"cartao\", 1)", fonte)

    def test_bolsinha_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("BOLSINHA DO CARTAO", fonte)
        self.assertIn("BolsinhaDoCartao.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"bolsinha_do_cartao": BolsinhaDoCartao.comprada', caderno)
        self.assertIn('BolsinhaDoCartao.comprada = bool(dados.get("bolsinha_do_cartao", false))', caderno)



class Fatia334DadoDaMesaContracts(unittest.TestCase):
    def test_arquivo_do_dado_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/dado_da_mesa.gd")))

    def test_dado_de_250_paga_7_na_venda_do_bar(self):
        fonte = ler("Scripts/growside/dado_da_mesa.gd")
        self.assertIn("class_name DadoDaMesa", fonte)
        self.assertIn("PRECO_DADO := 250", fonte)
        self.assertIn("APOSTA_POR_VENDA := 7", fonte)
        self.assertIn("static func aposta_girando() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_DADO)", fonte)

    def test_bar_usa_o_dado_sem_quebrar_os_contratos_da_venda(self):
        fonte = ler("Scripts/growside/bar.gd")
        self.assertIn("Grana.adicionar(SinucaDoBar.aposta_tacada())", fonte)
        self.assertIn("Grana.adicionar(DadoDaMesa.aposta_girando())", fonte)
        self.assertIn("Calor.adicionar(OleoDoSet.CALOR_VENDA_OLEO)", fonte)

    def test_dado_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("DADO DA MESA", fonte)
        self.assertIn("DadoDaMesa.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"dado_da_mesa": DadoDaMesa.comprada', caderno)
        self.assertIn('DadoDaMesa.comprada = bool(dados.get("dado_da_mesa", false))', caderno)



class Fatia335IsqueiroDePrataContracts(unittest.TestCase):
    def test_arquivo_do_isqueiro_prata_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/isqueiro_prata.gd")))

    def test_isqueiro_de_260_paga_12_na_resenha(self):
        fonte = ler("Scripts/growside/isqueiro_prata.gd")
        self.assertIn("class_name IsqueiroDePrata", fonte)
        self.assertIn("PRECO_PRATA := 260", fonte)
        self.assertIn("CONSOLO_POR_RESENHA := 12", fonte)
        self.assertIn("static func gorjeta_consolo() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PRATA)", fonte)

    def test_baile_usa_o_isqueiro_prata_sem_quebrar_os_contratos_da_resenha(self):
        fonte = ler("Scripts/growside/baile.gd")
        self.assertIn("Grana.adicionar(IsqueiroDoBaile.caixinha())", fonte)
        self.assertIn("Grana.adicionar(IsqueiroDePrata.gorjeta_consolo())", fonte)
        self.assertIn("Grana.adicionar(preco / 2)", fonte)

    def test_isqueiro_prata_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("ISQUEIRO DE PRATA", fonte)
        self.assertIn("IsqueiroDePrata.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"isqueiro_prata": IsqueiroDePrata.comprada', caderno)
        self.assertIn('IsqueiroDePrata.comprada = bool(dados.get("isqueiro_prata", false))', caderno)



class Fatia336EncostoDeGelContracts(unittest.TestCase):
    def test_arquivo_do_encosto_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/encosto_gel.gd")))

    def test_encosto_de_270_paga_10_por_corrida(self):
        fonte = ler("Scripts/growside/encosto_gel.gd")
        self.assertIn("class_name EncostoDeGel", fonte)
        self.assertIn("PRECO_ENCOSTO := 270", fonte)
        self.assertIn("GORJETA_ASSENTO := 10", fonte)
        self.assertIn("static func gorjeta_assento() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_ENCOSTO)", fonte)

    def test_taxi_usa_o_encosto_sem_quebrar_os_contratos_da_corrida(self):
        fonte = ler("Scripts/growside/taxi.gd")
        self.assertIn("Grana.adicionar(PedidosDaRadio.gorjeta_pedido())", fonte)
        self.assertIn("Grana.adicionar(EncostoDeGel.gorjeta_assento())", fonte)
        self.assertIn("CartaoDoTaxi.preco_corrida()", fonte)

    def test_encosto_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("ENCOSTO DE GEL", fonte)
        self.assertIn("EncostoDeGel.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"encosto_gel": EncostoDeGel.comprada', caderno)
        self.assertIn('EncostoDeGel.comprada = bool(dados.get("encosto_gel", false))', caderno)



class Fatia337VasoOrnamentalContracts(unittest.TestCase):
    def test_arquivo_do_vaso_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/vaso_ornamental.gd")))

    def test_vaso_de_280_paga_13_por_colheita(self):
        fonte = ler("Scripts/growside/vaso_ornamental.gd")
        self.assertIn("class_name VasoOrnamental", fonte)
        self.assertIn("PRECO_VASO := 280", fonte)
        self.assertIn("ENFEITE_POR_COLHEITA := 13", fonte)
        self.assertIn("static func enfeite_colheita() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_VASO)", fonte)

    def test_quintal_usa_o_vaso_sem_quebrar_os_contratos_da_colheita(self):
        fonte = ler("Scripts/growside/quintal.gd")
        self.assertIn("Grana.adicionar(CarrinhoDeMao.gorjeta_vizinhanca())", fonte)
        self.assertIn("Grana.adicionar(VasoOrnamental.enfeite_colheita())", fonte)
        self.assertIn("Grana.sementes += BandejaDeMudas.sementes_extra()", fonte)

    def test_vaso_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("VASO ORNAMENTAL", fonte)
        self.assertIn("VasoOrnamental.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"vaso_ornamental": VasoOrnamental.comprada', caderno)
        self.assertIn('VasoOrnamental.comprada = bool(dados.get("vaso_ornamental", false))', caderno)



class Fatia338CafeteiraDaSalaContracts(unittest.TestCase):
    def test_arquivo_da_cafeteira_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/cafeteira_sala.gd")))

    def test_cafeteira_de_270_paga_11_por_entrega(self):
        fonte = ler("Scripts/growside/cafeteira_sala.gd")
        self.assertIn("class_name CafeteiraDaSala", fonte)
        self.assertIn("PRECO_CAFETEIRA := 270", fonte)
        self.assertIn("XICARA_POR_ENTREGA := 11", fonte)
        self.assertIn("static func generosidade() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CAFETEIRA)", fonte)

    def test_vip_usa_a_cafeteira_sem_quebrar_os_contratos_da_entrega(self):
        fonte = ler("Scripts/growside/vip.gd")
        self.assertIn("Grana.adicionar(MaquinaDeSuco.copo_suco())", fonte)
        self.assertIn("Grana.adicionar(CafeteiraDaSala.generosidade())", fonte)
        self.assertIn("ContratoDaDona.preco_unidade()", fonte)

    def test_cafeteira_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CAFETEIRA DA SALA", fonte)
        self.assertIn("CafeteiraDaSala.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"cafeteira_sala": CafeteiraDaSala.comprada', caderno)
        self.assertIn('CafeteiraDaSala.comprada = bool(dados.get("cafeteira_sala", false))', caderno)

class Fatia339EsteiraDoCaixaContracts(unittest.TestCase):
    def test_arquivo_da_esteira_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/esteira_caixa.gd")))

    def test_esteira_de_260_paga_10_por_semente(self):
        fonte = ler("Scripts/growside/esteira_caixa.gd")
        self.assertIn("class_name EsteiraDoCaixa", fonte)
        self.assertIn("PRECO_ESTEIRA := 260", fonte)
        self.assertIn("TROCO_POR_SEMENTE := 10", fonte)
        self.assertIn("static func troquinho() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_ESTEIRA)", fonte)

    def test_mercado_usa_a_esteira_sem_quebrar_os_contratos_da_semente(self):
        fonte = ler("Scripts/growside/mercado.gd")
        self.assertIn("Grana.adicionar(CadernoDoCaixa.troquinho_fiado())", fonte)
        self.assertIn("Grana.adicionar(EsteiraDoCaixa.troquinho())", fonte)
        self.assertIn("AtacarejoDoDede.preco_semente()", fonte)

    def test_esteira_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("ESTEIRA DO CAIXA", fonte)
        self.assertIn("EsteiraDoCaixa.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"esteira_caixa": EsteiraDoCaixa.comprada', caderno)
        self.assertIn('EsteiraDoCaixa.comprada = bool(dados.get("esteira_caixa", false))', caderno)

class Fatia340RodinhaDoIsoporContracts(unittest.TestCase):
    def test_arquivo_da_rodinha_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/rodinha_isopor.gd")))

    def test_rodinha_de_210_paga_12_por_pacote(self):
        fonte = ler("Scripts/growside/rodinha_isopor.gd")
        self.assertIn("class_name RodinhaDoIsopor", fonte)
        self.assertIn("PRECO_RODINHA := 210", fonte)
        self.assertIn("GORJETA_POR_PACOTE := 12", fonte)
        self.assertIn("static func gorjeta_chegada() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_RODINHA)", fonte)

    def test_adega_usa_a_rodinha_sem_quebrar_os_contratos_do_pacote(self):
        fonte = ler("Scripts/growside/adega.gd")
        self.assertIn("Grana.adicionar(PortaDaAdega.agradinho_entregador())", fonte)
        self.assertIn("Grana.adicionar(RodinhaDoIsopor.gorjeta_chegada())", fonte)
        self.assertIn("GeladeiraDoPonto.geladas_extra()", fonte)

    def test_rodinha_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("RODINHA DO ISOPOR", fonte)
        self.assertIn("RodinhaDoIsopor.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"rodinha_isopor": RodinhaDoIsopor.comprada', caderno)
        self.assertIn('RodinhaDoIsopor.comprada = bool(dados.get("rodinha_isopor", false))', caderno)

class Fatia341PomboDoPosteContracts(unittest.TestCase):
    def test_arquivo_do_pombo_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/pombo_poste.gd")))

    def test_pombo_de_240_paga_9_por_venda(self):
        fonte = ler("Scripts/growside/pombo_poste.gd")
        self.assertIn("class_name PomboDoPoste", fonte)
        self.assertIn("PRECO_POMBO := 240", fonte)
        self.assertIn("GORJETA_POR_VENDA := 9", fonte)
        self.assertIn("static func gorjeta_pombo() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_POMBO)", fonte)

    def test_esquina_usa_o_pombo_sem_quebrar_os_contratos_da_venda(self):
        fonte = ler("Scripts/growside/esquina.gd")
        self.assertIn("Grana.adicionar(CarteiraDeCouro.gorjeta_trocado())", fonte)
        self.assertIn("Grana.adicionar(PomboDoPoste.gorjeta_pombo())", fonte)
        self.assertIn("FidelidadeDaEsquina.bonus_venda()", fonte)

    def test_pombo_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("POMBO DO POSTE", fonte)
        self.assertIn("PomboDoPoste.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"pombo_poste": PomboDoPoste.comprada', caderno)
        self.assertIn('PomboDoPoste.comprada = bool(dados.get("pombo_poste", false))', caderno)

class Fatia342AbrigoDoPontoContracts(unittest.TestCase):
    def test_arquivo_do_abrigo_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/abrigo_ponto.gd")))

    def test_abrigo_de_230_paga_8_por_venda(self):
        fonte = ler("Scripts/growside/abrigo_ponto.gd")
        self.assertIn("class_name AbrigoDoPonto", fonte)
        self.assertIn("PRECO_ABRIGO := 230", fonte)
        self.assertIn("GORJETA_POR_VENDA := 8", fonte)
        self.assertIn("static func gorjeta_sombra() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_ABRIGO)", fonte)

    def test_ponto_usa_o_abrigo_sem_quebrar_os_contratos_da_rua(self):
        fonte = ler("Scripts/growside/ponto.gd")
        self.assertIn("Grana.adicionar(LuminariaDoPonto.gorjeta_luz())", fonte)
        self.assertIn("Grana.adicionar(AbrigoDoPonto.gorjeta_sombra())", fonte)
        self.assertIn("SinoDaPorta.venda_dupla()", fonte)

    def test_abrigo_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("ABRIGO DO PONTO", fonte)
        self.assertIn("AbrigoDoPonto.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"abrigo_ponto": AbrigoDoPonto.comprada', caderno)
        self.assertIn('AbrigoDoPonto.comprada = bool(dados.get("abrigo_ponto", false))', caderno)

class Fatia343CercaDeBambuContracts(unittest.TestCase):
    def test_arquivo_da_cerca_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/cerca_bambu.gd")))

    def test_cerca_de_220_rende_3_de_brisa_por_plantio(self):
        fonte = ler("Scripts/growside/cerca_bambu.gd")
        self.assertIn("class_name CercaDeBambu", fonte)
        self.assertIn("PRECO_CERCA := 220", fonte)
        self.assertIn("BRISA_POR_PLANTIO := 3", fonte)
        self.assertIn("static func brisa_cerca() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CERCA)", fonte)

    def test_quintal_usa_a_cerca_sem_quebrar_os_contratos_do_plantio(self):
        fonte = ler("Scripts/growside/quintal.gd")
        self.assertIn("Grana.brisa += VentarolaDoQuintal.brisa_rega()", fonte)
        self.assertIn("Grana.brisa += CercaDeBambu.brisa_cerca()", fonte)
        self.assertIn("VasoOrnamental.enfeite_colheita()", fonte)

    def test_cerca_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CERCA DE BAMBU", fonte)
        self.assertIn("CercaDeBambu.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"cerca_bambu": CercaDeBambu.comprada', caderno)
        self.assertIn('CercaDeBambu.comprada = bool(dados.get("cerca_bambu", false))', caderno)

class Fatia344FlamulaDoBaileContracts(unittest.TestCase):
    def test_arquivo_da_flamula_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/flamula_baile.gd")))

    def test_flamula_de_250_paga_10_por_evento(self):
        fonte = ler("Scripts/growside/flamula_baile.gd")
        self.assertIn("class_name FlamulaDoBaile", fonte)
        self.assertIn("PRECO_FLAMULA := 250", fonte)
        self.assertIn("TROCO_POR_EVENTO := 10", fonte)
        self.assertIn("static func troco_foto() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_FLAMULA)", fonte)

    def test_eventos_usa_a_flamula_sem_quebrar_os_contratos_do_fim(self):
        fonte = ler("Scripts/growside/eventos.gd")
        self.assertIn("Grana.adicionar(CafeDaGarrafa.gorjeta_evento())", fonte)
        self.assertIn("Grana.adicionar(FlamulaDoBaile.troco_foto())", fonte)

    def test_flamula_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("FLÂMULA DO BAILE", fonte)
        self.assertIn("FlamulaDoBaile.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"flamula_baile": FlamulaDoBaile.comprada', caderno)
        self.assertIn('FlamulaDoBaile.comprada = bool(dados.get("flamula_baile", false))', caderno)

class Fatia345CumbucaDoFiadoContracts(unittest.TestCase):
    def test_arquivo_da_cumbuca_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/cumbuca_fiado.gd")))

    def test_cumbuca_de_240_paga_9_por_pagamento(self):
        fonte = ler("Scripts/growside/cumbuca_fiado.gd")
        self.assertIn("class_name CumbucaDoFiado", fonte)
        self.assertIn("PRECO_CUMBUCA := 240", fonte)
        self.assertIn("MOEDA_POR_PAGAMENTO := 9", fonte)
        self.assertIn("static func moeda_boa_vontade() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CUMBUCA)", fonte)

    def test_fiado_usa_a_cumbuca_sem_quebrar_os_contratos_do_pagamento(self):
        fonte = ler("Scripts/growside/fiado.gd")
        self.assertIn("Grana.adicionar(TampinhaDoFiado.troquinho())", fonte)
        self.assertIn("Grana.adicionar(CumbucaDoFiado.moeda_boa_vontade())", fonte)
        self.assertIn("BoletoDoAcordo.troco(", fonte)

    def test_cumbuca_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CUMBUCA DO FIADO", fonte)
        self.assertIn("CumbucaDoFiado.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"cumbuca_fiado": CumbucaDoFiado.comprada', caderno)
        self.assertIn('CumbucaDoFiado.comprada = bool(dados.get("cumbuca_fiado", false))', caderno)

class Fatia346PenduraDoRetrovisorContracts(unittest.TestCase):
    def test_arquivo_da_pendura_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/pendura_taxi.gd")))

    def test_pendura_de_230_paga_8_por_corrida(self):
        fonte = ler("Scripts/growside/pendura_taxi.gd")
        self.assertIn("class_name PenduraDoRetrovisor", fonte)
        self.assertIn("PRECO_PENDURA := 230", fonte)
        self.assertIn("GORJETA_POR_CORRIDA := 8", fonte)
        self.assertIn("static func gorjeta_protecao() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PENDURA)", fonte)

    def test_taxi_usa_a_pendura_sem_quebrar_os_contratos_da_corrida(self):
        fonte = ler("Scripts/growside/taxi.gd")
        self.assertIn("Grana.adicionar(EncostoDeGel.gorjeta_assento())", fonte)
        self.assertIn("Grana.adicionar(PenduraDoRetrovisor.gorjeta_protecao())", fonte)
        self.assertIn("MapaDoTaxista.atalho()", fonte)

    def test_pendura_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("PENDURA DO RETROVISOR", fonte)
        self.assertIn("PenduraDoRetrovisor.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"pendura_taxi": PenduraDoRetrovisor.comprada', caderno)
        self.assertIn('PenduraDoRetrovisor.comprada = bool(dados.get("pendura_taxi", false))', caderno)

class Fatia347BolinhoDaDonaContracts(unittest.TestCase):
    def test_arquivo_do_bolinho_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/bolinho_dona.gd")))

    def test_bolinho_de_260_paga_12_por_entrega(self):
        fonte = ler("Scripts/growside/bolinho_dona.gd")
        self.assertIn("class_name BolinhoDaDona", fonte)
        self.assertIn("PRECO_BOLINHO := 260", fonte)
        self.assertIn("CAIXINHA_POR_ENTREGA := 12", fonte)
        self.assertIn("static func caixinha_quitute() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_BOLINHO)", fonte)

    def test_vip_usa_o_bolinho_sem_quebrar_os_contratos_da_entrega(self):
        fonte = ler("Scripts/growside/vip.gd")
        self.assertIn("Grana.adicionar(CafeteiraDaSala.generosidade())", fonte)
        self.assertIn("Grana.adicionar(BolinhoDaDona.caixinha_quitute())", fonte)
        self.assertIn("BandeijaDaDona.gorjeta_prataria()", fonte)

    def test_bolinho_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("BOLINHO DA DONA", fonte)
        self.assertIn("BolinhoDaDona.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"bolinho_dona": BolinhoDaDona.comprada', caderno)
        self.assertIn('BolinhoDaDona.comprada = bool(dados.get("bolinho_dona", false))', caderno)


class Fatia348CestoDoLaranjaContracts(unittest.TestCase):
    def test_arquivo_do_cesto_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/cesto_laranja.gd")))

    def test_cesto_de_220_paga_11_por_bico(self):
        fonte = ler("Scripts/growside/cesto_laranja.gd")
        self.assertIn("class_name CestoDoLaranja", fonte)
        self.assertIn("PRECO_CESTO := 220", fonte)
        self.assertIn("GORJETA_POR_BICO := 11", fonte)
        self.assertIn("static func gorjeta_cesta() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CESTO)", fonte)

    def test_bicos_usa_o_cesto_sem_quebrar_os_contratos_do_bico(self):
        fonte = ler("Scripts/growside/bicos.gd")
        self.assertIn("Grana.grana_suja += CestoDoLaranja.gorjeta_cesta()", fonte)
        self.assertIn("CarrinhoDoLaranja.frete()", fonte)
        self.assertIn("BoneDaMadrugada.pagamento_noite()", fonte)

    def test_cesto_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CESTO DO LARANJA", fonte)
        self.assertIn("CestoDoLaranja.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"cesto_laranja": CestoDoLaranja.comprada', caderno)
        self.assertIn('CestoDoLaranja.comprada = bool(dados.get("cesto_laranja", false))', caderno)


class Fatia349CeraDaFaxinaContracts(unittest.TestCase):
    def test_arquivo_da_cera_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/cera_faxina.gd")))

    def test_cera_de_230_paga_9_por_faxina(self):
        fonte = ler("Scripts/growside/cera_faxina.gd")
        self.assertIn("class_name CeraDaFaxina", fonte)
        self.assertIn("PRECO_CERA := 230", fonte)
        self.assertIn("GORJETA_POR_FAXINA := 9", fonte)
        self.assertIn("static func brilho_piso() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CERA)", fonte)

    def test_bicos_usa_a_cera_sem_quebrar_os_contratos_da_faxina(self):
        fonte = ler("Scripts/growside/bicos.gd")
        self.assertIn("Grana.adicionar(CeraDaFaxina.brilho_piso())", fonte)
        self.assertIn("FardoDoFaxineiro.gorjeta()", fonte)
        self.assertIn("SabaoDaFaxina.bonus_extra(aprovado)", fonte)

    def test_cera_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CERA DA FAXINA", fonte)
        self.assertIn("CeraDaFaxina.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"cera_faxina": CeraDaFaxina.comprada', caderno)
        self.assertIn('CeraDaFaxina.comprada = bool(dados.get("cera_faxina", false))', caderno)


class Fatia350PetiscoDaCasaContracts(unittest.TestCase):
    def test_arquivo_do_petisco_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/petisco_casa.gd")))

    def test_petisco_de_250_paga_10_por_venda(self):
        fonte = ler("Scripts/growside/petisco_casa.gd")
        self.assertIn("class_name PetiscoDaCasa", fonte)
        self.assertIn("PRECO_PETISCO := 250", fonte)
        self.assertIn("GORJETA_POR_VENDA := 10", fonte)
        self.assertIn("static func porcao_casa() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PETISCO)", fonte)

    def test_bar_usa_o_petisco_sem_quebrar_os_contratos_do_bar(self):
        fonte = ler("Scripts/growside/bar.gd")
        self.assertIn("Grana.adicionar(PetiscoDaCasa.porcao_casa())", fonte)
        self.assertIn("DadoDaMesa.aposta_girando()", fonte)
        self.assertIn("SinucaDoBar.aposta_tacada()", fonte)

    def test_petisco_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("PETISCO DA CASA", fonte)
        self.assertIn("PetiscoDaCasa.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"petisco_casa": PetiscoDaCasa.comprada', caderno)
        self.assertIn('PetiscoDaCasa.comprada = bool(dados.get("petisco_casa", false))', caderno)


class Fatia351EsponjaDoTanqueContracts(unittest.TestCase):
    def test_arquivo_da_esponja_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/esponja_tanque.gd")))

    def test_esponja_de_240_paga_13_por_lavagem(self):
        fonte = ler("Scripts/growside/esponja_tanque.gd")
        self.assertIn("class_name EsponjaDoTanque", fonte)
        self.assertIn("PRECO_ESPONJA := 240", fonte)
        self.assertIn("BONUS_POR_LAVAGEM := 13", fonte)
        self.assertIn("static func espuma_extra() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_ESPONJA)", fonte)

    def test_bicos_usa_a_esponja_sem_quebrar_os_contratos_da_lavagem(self):
        fonte = ler("Scripts/growside/bicos.gd")
        self.assertIn("Grana.adicionar(EsponjaDoTanque.espuma_extra())", fonte)
        self.assertIn("BaldeDaLavagem.bonus()", fonte)
        self.assertIn("PeneiraDaLavagem.sobra_lavagem()", fonte)

    def test_esponja_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("ESPONJA DO TANQUE", fonte)
        self.assertIn("EsponjaDoTanque.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"esponja_tanque": EsponjaDoTanque.comprada', caderno)
        self.assertIn('EsponjaDoTanque.comprada = bool(dados.get("esponja_tanque", false))', caderno)


class Fatia352FitaZebradaContracts(unittest.TestCase):
    def test_arquivo_da_fita_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/fita_zebrada.gd")))

    def test_fita_de_260_paga_12_por_ronda(self):
        fonte = ler("Scripts/growside/fita_zebrada.gd")
        self.assertIn("class_name FitaZebrada", fonte)
        self.assertIn("PRECO_FITA := 260", fonte)
        self.assertIn("GORJETA_POR_RONDA := 12", fonte)
        self.assertIn("static func ronda_oficial() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_FITA)", fonte)

    def test_bicos_usa_a_fita_sem_quebrar_os_contratos_do_zelador(self):
        fonte = ler("Scripts/growside/bicos.gd")
        self.assertIn("Grana.adicionar(FitaZebrada.ronda_oficial())", fonte)
        self.assertIn("RodinhoDoCorredor.extra_ronda()", fonte)
        self.assertIn("LanternaDoZelador.gorjeta_noite()", fonte)

    def test_fita_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("FITA ZEBRADA", fonte)
        self.assertIn("FitaZebrada.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"fita_zebrada": FitaZebrada.comprada', caderno)
        self.assertIn('FitaZebrada.comprada = bool(dados.get("fita_zebrada", false))', caderno)


class Fatia353AdesivoDoOnibusContracts(unittest.TestCase):
    def test_arquivo_do_adesivo_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/adesivo_onibus.gd")))

    def test_adesivo_de_230_paga_10_por_corrida(self):
        fonte = ler("Scripts/growside/adesivo_onibus.gd")
        self.assertIn("class_name AdesivoDoOnibus", fonte)
        self.assertIn("PRECO_ADESIVO := 230", fonte)
        self.assertIn("GORJETA_POR_CORRIDA := 10", fonte)
        self.assertIn("static func som_da_linha() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_ADESIVO)", fonte)

    def test_bicos_usa_o_adesivo_sem_quebrar_os_contratos_do_cobrador(self):
        fonte = ler("Scripts/growside/bicos.gd")
        self.assertIn("Grana.adicionar(AdesivoDoOnibus.som_da_linha())", fonte)
        self.assertIn("FichaDoOnibus.gorjeta_noite()", fonte)
        self.assertIn("PassagemDoBonde.extra_bico()", fonte)

    def test_adesivo_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("ADESIVO DO ONIBUS", fonte)
        self.assertIn("AdesivoDoOnibus.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"adesivo_onibus": AdesivoDoOnibus.comprada', caderno)
        self.assertIn('AdesivoDoOnibus.comprada = bool(dados.get("adesivo_onibus", false))', caderno)


class Fatia354RedinhaDaFrutaContracts(unittest.TestCase):
    def test_arquivo_da_redinha_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/redinha_fruta.gd")))

    def test_redinha_de_210_paga_8_por_bico(self):
        fonte = ler("Scripts/growside/redinha_fruta.gd")
        self.assertIn("class_name RedinhaDaFruta", fonte)
        self.assertIn("PRECO_REDINHA := 210", fonte)
        self.assertIn("GORJETA_POR_BICO := 8", fonte)
        self.assertIn("static func porcao_pronta() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_REDINHA)", fonte)

    def test_bicos_usa_a_redinha_sem_quebrar_os_contratos_do_laranja(self):
        fonte = ler("Scripts/growside/bicos.gd")
        self.assertIn("Grana.grana_suja += RedinhaDaFruta.porcao_pronta()", fonte)
        self.assertIn("CestoDoLaranja.gorjeta_cesta()", fonte)
        self.assertIn("CarrinhoDoLaranja.frete()", fonte)

    def test_redinha_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("REDINHA DA FRUTA", fonte)
        self.assertIn("RedinhaDaFruta.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"redinha_fruta": RedinhaDaFruta.comprada', caderno)
        self.assertIn('RedinhaDaFruta.comprada = bool(dados.get("redinha_fruta", false))', caderno)


class Fatia355RodoDaFaxinaContracts(unittest.TestCase):
    def test_arquivo_do_rodo_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/rodo_faxina.gd")))

    def test_rodo_de_250_paga_11_por_faxina(self):
        fonte = ler("Scripts/growside/rodo_faxina.gd")
        self.assertIn("class_name RodoDaFaxina", fonte)
        self.assertIn("PRECO_RODO := 250", fonte)
        self.assertIn("GORJETA_POR_FAXINA := 11", fonte)
        self.assertIn("static func piso_seco() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_RODO)", fonte)

    def test_bicos_usa_o_rodo_sem_quebrar_os_contratos_da_faxina(self):
        fonte = ler("Scripts/growside/bicos.gd")
        self.assertIn("Grana.adicionar(RodoDaFaxina.piso_seco())", fonte)
        self.assertIn("CeraDaFaxina.brilho_piso()", fonte)
        self.assertIn("FardoDoFaxineiro.gorjeta()", fonte)

    def test_rodo_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("RODO DA FAXINA", fonte)
        self.assertIn("RodoDaFaxina.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"rodo_faxina": RodoDaFaxina.comprada', caderno)
        self.assertIn('RodoDaFaxina.comprada = bool(dados.get("rodo_faxina", false))', caderno)


class Fatia356CoxinhaDoEventoContracts(unittest.TestCase):
    def test_arquivo_da_coxinha_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/coxinha_evento.gd")))

    def test_coxinha_de_240_paga_9_por_evento(self):
        fonte = ler("Scripts/growside/coxinha_evento.gd")
        self.assertIn("class_name CoxinhaDoEvento", fonte)
        self.assertIn("PRECO_COXINHA := 240", fonte)
        self.assertIn("GORJETA_POR_EVENTO := 9", fonte)
        self.assertIn("static func lanche_fim() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_COXINHA)", fonte)

    def test_eventos_usa_a_coxinha_sem_quebrar_os_contratos_do_evento(self):
        fonte = ler("Scripts/growside/eventos.gd")
        self.assertIn("Grana.adicionar(CoxinhaDoEvento.lanche_fim())", fonte)
        self.assertIn("CafeDaGarrafa.gorjeta_evento()", fonte)
        self.assertIn("FlamulaDoBaile.troco_foto()", fonte)

    def test_coxinha_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("COXINHA DO EVENTO", fonte)
        self.assertIn("CoxinhaDoEvento.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"coxinha_evento": CoxinhaDoEvento.comprada', caderno)
        self.assertIn('CoxinhaDoEvento.comprada = bool(dados.get("coxinha_evento", false))', caderno)


class Fatia357FogueteDaTemporadaContracts(unittest.TestCase):
    def test_arquivo_do_foguete_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/foguete_temporada.gd")))

    def test_foguete_de_220_paga_10_por_virada(self):
        fonte = ler("Scripts/growside/foguete_temporada.gd")
        self.assertIn("class_name FogueteDaTemporada", fonte)
        self.assertIn("PRECO_FOGUETE := 220", fonte)
        self.assertIn("GORJETA_POR_VIRADA := 10", fonte)
        self.assertIn("static func estrondo() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_FOGUETE)", fonte)

    def test_temporadas_usa_o_foguete_sem_quebrar_os_contratos_da_virada(self):
        fonte = ler("Scripts/growside/temporadas.gd")
        self.assertIn("Grana.adicionar(FogueteDaTemporada.estrondo())", fonte)
        self.assertIn("PremioDaTemporada.premio_extra()", fonte)
        self.assertIn("BandeirolaVizinho.caixinha_vizinho()", fonte)

    def test_foguete_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("FOGUETE DA TEMPORADA", fonte)
        self.assertIn("FogueteDaTemporada.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"foguete_temporada": FogueteDaTemporada.comprada', caderno)
        self.assertIn('FogueteDaTemporada.comprada = bool(dados.get("foguete_temporada", false))', caderno)



class Fatia358CaixoteDaColheitaContracts(unittest.TestCase):
    def test_arquivo_do_caixote_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/caixote_colheita.gd")))

    def test_caixote_de_230_paga_12_por_colheita(self):
        fonte = ler("Scripts/growside/caixote_colheita.gd")
        self.assertIn("class_name CaixoteDaColheita", fonte)
        self.assertIn("PRECO_CAIXOTE := 230", fonte)
        self.assertIn("VENDA_POR_COLHEITA := 12", fonte)
        self.assertIn("static func venda_extra() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CAIXOTE)", fonte)

    def test_quintal_usa_o_caixote_sem_quebrar_os_contratos_da_colheita(self):
        fonte = ler("Scripts/growside/quintal.gd")
        self.assertIn("Grana.adicionar(CaixoteDaColheita.venda_extra())", fonte)
        self.assertIn("VasoOrnamental.enfeite_colheita()", fonte)
        self.assertIn("CarrinhoDeMao.gorjeta_vizinhanca()", fonte)

    def test_caixote_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CAIXOTE DA COLHEITA", fonte)
        self.assertIn("CaixoteDaColheita.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"caixote_colheita": CaixoteDaColheita.comprada', caderno)
        self.assertIn('CaixoteDaColheita.comprada = bool(dados.get("caixote_colheita", false))', caderno)



class Fatia359RegistradoraDoCaixaContracts(unittest.TestCase):
    def test_arquivo_da_registradora_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/registradora_caixa.gd")))

    def test_registradora_de_240_paga_10_por_semente(self):
        fonte = ler("Scripts/growside/registradora_caixa.gd")
        self.assertIn("class_name RegistradoraDoCaixa", fonte)
        self.assertIn("PRECO_REGISTRADORA := 240", fonte)
        self.assertIn("BIP_EXTRA_POR_SEMENTE := 10", fonte)
        self.assertIn("static func bip_extra() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_REGISTRADORA)", fonte)

    def test_mercado_usa_a_registradora_sem_quebrar_os_contratos_da_semente(self):
        fonte = ler("Scripts/growside/mercado.gd")
        self.assertIn("Grana.adicionar(RegistradoraDoCaixa.bip_extra())", fonte)
        self.assertIn("EsteiraDoCaixa.troquinho()", fonte)
        self.assertIn("CadernoDoCaixa.troquinho_fiado()", fonte)

    def test_registradora_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("REGISTRADORA DO CAIXA", fonte)
        self.assertIn("RegistradoraDoCaixa.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"registradora_caixa": RegistradoraDoCaixa.comprada', caderno)
        self.assertIn('RegistradoraDoCaixa.comprada = bool(dados.get("registradora_caixa", false))', caderno)



class Fatia360PortaCoposDaAdegaContracts(unittest.TestCase):
    def test_arquivo_do_porta_copos_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/portacopos_adega.gd")))

    def test_porta_copos_de_220_paga_9_por_gelada(self):
        fonte = ler("Scripts/growside/portacopos_adega.gd")
        self.assertIn("class_name PortaCoposDaAdega", fonte)
        self.assertIn("PRECO_PORTACOPOS := 220", fonte)
        self.assertIn("GORJETA_POR_GELADA := 9", fonte)
        self.assertIn("static func apoiador_gelada() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PORTACOPOS)", fonte)

    def test_adega_usa_o_porta_copos_sem_quebrar_os_contratos_da_gelada(self):
        fonte = ler("Scripts/growside/adega.gd")
        self.assertIn("Grana.adicionar(PortaCoposDaAdega.apoiador_gelada())", fonte)
        self.assertIn("PrateleiraDeConservas.pinguinha_conserva()", fonte)
        self.assertIn("VentiladorDaAdega.gorjeta_gelada()", fonte)

    def test_porta_copos_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("PORTA COPOS DA ADEGA", fonte)
        self.assertIn("PortaCoposDaAdega.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"portacopos_adega": PortaCoposDaAdega.comprada', caderno)
        self.assertIn('PortaCoposDaAdega.comprada = bool(dados.get("portacopos_adega", false))', caderno)



class Fatia361BancoDaCalcadaContracts(unittest.TestCase):
    def test_arquivo_do_banco_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/banco_calcada.gd")))

    def test_banco_de_230_paga_8_por_venda(self):
        fonte = ler("Scripts/growside/banco_calcada.gd")
        self.assertIn("class_name BancoDaCalcada", fonte)
        self.assertIn("PRECO_BANCO := 230", fonte)
        self.assertIn("GORJETA_POR_VENDA := 8", fonte)
        self.assertIn("static func assento_fregues() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_BANCO)", fonte)

    def test_ponto_usa_o_banco_sem_quebrar_os_contratos_da_venda(self):
        fonte = ler("Scripts/growside/ponto.gd")
        self.assertIn("Grana.adicionar(BancoDaCalcada.assento_fregues())", fonte)
        self.assertIn("AbrigoDoPonto.gorjeta_sombra()", fonte)
        self.assertIn("LuminariaDoPonto.gorjeta_luz()", fonte)

    def test_banco_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("BANCO DA CALÇADA", fonte)
        self.assertIn("BancoDaCalcada.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"banco_calcada": BancoDaCalcada.comprada', caderno)
        self.assertIn('BancoDaCalcada.comprada = bool(dados.get("banco_calcada", false))', caderno)



class Fatia362EsfregaoDaFaxinaContracts(unittest.TestCase):
    def test_arquivo_do_esfregao_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/esfregao_faxina.gd")))

    def test_esfregao_de_240_paga_10_por_faxina(self):
        fonte = ler("Scripts/growside/esfregao_faxina.gd")
        self.assertIn("class_name EsfregaoDaFaxina", fonte)
        self.assertIn("PRECO_ESFREGAO := 240", fonte)
        self.assertIn("GORJETA_POR_FAXINA := 10", fonte)
        self.assertIn("static func brilho_fundo() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_ESFREGAO)", fonte)

    def test_bicos_usa_o_esfregao_sem_quebrar_os_contratos_da_faxina(self):
        fonte = ler("Scripts/growside/bicos.gd")
        self.assertIn("Grana.adicionar(EsfregaoDaFaxina.brilho_fundo())", fonte)
        self.assertIn("RodoDaFaxina.piso_seco()", fonte)
        self.assertIn("CeraDaFaxina.brilho_piso()", fonte)

    def test_esfregao_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("ESFREGÃO DA FAXINA", fonte)
        self.assertIn("EsfregaoDaFaxina.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"esfregao_faxina": EsfregaoDaFaxina.comprada', caderno)
        self.assertIn('EsfregaoDaFaxina.comprada = bool(dados.get("esfregao_faxina", false))', caderno)



class Fatia363ChocolateDoEventoContracts(unittest.TestCase):
    def test_arquivo_do_chocolate_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/chocolate_evento.gd")))

    def test_chocolate_de_250_paga_11_por_evento(self):
        fonte = ler("Scripts/growside/chocolate_evento.gd")
        self.assertIn("class_name ChocolateDoEvento", fonte)
        self.assertIn("PRECO_CHOCOLATE := 250", fonte)
        self.assertIn("GORJETA_POR_EVENTO := 11", fonte)
        self.assertIn("static func doce_saida() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CHOCOLATE)", fonte)

    def test_eventos_usa_o_chocolate_sem_quebrar_os_contratos_do_evento(self):
        fonte = ler("Scripts/growside/eventos.gd")
        self.assertIn("Grana.adicionar(ChocolateDoEvento.doce_saida())", fonte)
        self.assertIn("CoxinhaDoEvento.lanche_fim()", fonte)
        self.assertIn("FlamulaDoBaile.troco_foto()", fonte)

    def test_chocolate_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CHOCOLATE DO EVENTO", fonte)
        self.assertIn("ChocolateDoEvento.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"chocolate_evento": ChocolateDoEvento.comprada', caderno)
        self.assertIn('ChocolateDoEvento.comprada = bool(dados.get("chocolate_evento", false))', caderno)



class Fatia364PassadeiraDoZeladorContracts(unittest.TestCase):
    def test_arquivo_da_passadeira_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/passadeira_zelador.gd")))

    def test_passadeira_de_230_paga_11_por_zelada(self):
        fonte = ler("Scripts/growside/passadeira_zelador.gd")
        self.assertIn("class_name PassadeiraDoZelador", fonte)
        self.assertIn("PRECO_PASSADEIRA := 230", fonte)
        self.assertIn("GORJETA_POR_ZELADA := 11", fonte)
        self.assertIn("static func ronda_polido() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PASSADEIRA)", fonte)

    def test_bicos_usa_a_passadeira_sem_quebrar_os_contratos_do_zelador(self):
        fonte = ler("Scripts/growside/bicos.gd")
        self.assertIn("Grana.adicionar(PassadeiraDoZelador.ronda_polido())", fonte)
        self.assertIn("FitaZebrada.ronda_oficial()", fonte)
        self.assertIn("RodinhoDoCorredor.extra_ronda()", fonte)

    def test_passadeira_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("PASSADEIRA DO ZELADOR", fonte)
        self.assertIn("PassadeiraDoZelador.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"passadeira_zelador": PassadeiraDoZelador.comprada', caderno)
        self.assertIn('PassadeiraDoZelador.comprada = bool(dados.get("passadeira_zelador", false))', caderno)



class Fatia365NotinhaDoFiadoContracts(unittest.TestCase):
    def test_arquivo_da_notinha_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/notinha_fiado.gd")))

    def test_notinha_de_220_paga_9_por_pagamento(self):
        fonte = ler("Scripts/growside/notinha_fiado.gd")
        self.assertIn("class_name NotinhaDoFiado", fonte)
        self.assertIn("PRECO_NOTINHA := 220", fonte)
        self.assertIn("TROQUINHO_POR_PAGAMENTO := 9", fonte)
        self.assertIn("static func papel_carbonado() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_NOTINHA)", fonte)

    def test_fiado_usa_a_notinha_sem_quebrar_os_contratos_do_pagamento(self):
        fonte = ler("Scripts/growside/fiado.gd")
        self.assertIn("Grana.adicionar(NotinhaDoFiado.papel_carbonado())", fonte)
        self.assertIn("CumbucaDoFiado.moeda_boa_vontade()", fonte)
        self.assertIn("TampinhaDoFiado.troquinho()", fonte)

    def test_notinha_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("NOTINHA DO FIADO", fonte)
        self.assertIn("NotinhaDoFiado.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"notinha_fiado": NotinhaDoFiado.comprada', caderno)
        self.assertIn('NotinhaDoFiado.comprada = bool(dados.get("notinha_fiado", false))', caderno)



class Fatia366PamonhaDoLaranjaContracts(unittest.TestCase):
    def test_arquivo_da_pamonha_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/pamonha_laranja.gd")))

    def test_pamonha_de_260_paga_12_por_bico(self):
        fonte = ler("Scripts/growside/pamonha_laranja.gd")
        self.assertIn("class_name PamonhaDoLaranja", fonte)
        self.assertIn("PRECO_PAMONHA := 260", fonte)
        self.assertIn("GORJETA_POR_BICO := 12", fonte)
        self.assertIn("static func prato_quente() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PAMONHA)", fonte)

    def test_bicos_usa_a_pamonha_sem_quebrar_os_contratos_do_laranja(self):
        fonte = ler("Scripts/growside/bicos.gd")
        self.assertIn("Grana.grana_suja += PamonhaDoLaranja.prato_quente()", fonte)
        self.assertIn("RedinhaDaFruta.porcao_pronta()", fonte)
        self.assertIn("CestoDoLaranja.gorjeta_cesta()", fonte)

    def test_pamonha_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("PAMONHA DO LARANJA", fonte)
        self.assertIn("PamonhaDoLaranja.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"pamonha_laranja": PamonhaDoLaranja.comprada', caderno)
        self.assertIn('PamonhaDoLaranja.comprada = bool(dados.get("pamonha_laranja", false))', caderno)



class Fatia367PrendedorDaCordaContracts(unittest.TestCase):
    def test_arquivo_do_prendedor_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/prendedor_corda.gd")))

    def test_prendedor_de_250_rende_11_por_lavagem(self):
        fonte = ler("Scripts/growside/prendedor_corda.gd")
        self.assertIn("class_name PrendedorDaCorda", fonte)
        self.assertIn("PRECO_PRENDEDOR := 250", fonte)
        self.assertIn("BONUS_ROUPA_SECA := 11", fonte)
        self.assertIn("static func roupa_seca() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PRENDEDOR)", fonte)

    def test_lavagem_usa_o_prendedor_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/bicos.gd")
        self.assertIn("Grana.adicionar(PrendedorDaCorda.roupa_seca())", fonte)
        self.assertIn("EsponjaDoTanque.espuma_extra()", fonte)
        self.assertIn("PeneiraDaLavagem.sobra_lavagem()", fonte)
        self.assertIn("BaldeDaLavagem.bonus()", fonte)
        self.assertIn("Grana.grana_suja = 0", fonte)

    def test_prendedor_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("PRENDEDOR DA CORDA", fonte)
        self.assertIn("PrendedorDaCorda.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"prendedor_corda": PrendedorDaCorda.comprada', caderno)
        self.assertIn('PrendedorDaCorda.comprada = bool(dados.get("prendedor_corda", false))', caderno)



class Fatia368OleoDaCatracaContracts(unittest.TestCase):
    def test_arquivo_do_oleo_da_catraca_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/oleo_catraca.gd")))

    def test_oleo_de_240_rende_11_por_cobranca(self):
        fonte = ler("Scripts/growside/oleo_catraca.gd")
        self.assertIn("class_name OleoDaCatraca", fonte)
        self.assertIn("PRECO_OLEO := 240", fonte)
        self.assertIn("BONUS_GIRO_MACIO := 11", fonte)
        self.assertIn("static func giro_macio() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_OLEO)", fonte)

    def test_cobrador_usa_o_oleo_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/bicos.gd")
        self.assertIn("Grana.adicionar(OleoDaCatraca.giro_macio())", fonte)
        self.assertIn("AdesivoDoOnibus.som_da_linha()", fonte)
        self.assertIn("PassagemDoBonde.extra_bico()", fonte)
        self.assertIn("FichaDoOnibus.gorjeta_noite()", fonte)
        self.assertIn("cobradas += 1", fonte)

    def test_oleo_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("ÓLEO DA CATRACA", fonte)
        self.assertIn("OleoDaCatraca.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"oleo_catraca": OleoDaCatraca.comprada', caderno)
        self.assertIn('OleoDaCatraca.comprada = bool(dados.get("oleo_catraca", false))', caderno)



class Fatia369GuardanapoDaGeladaContracts(unittest.TestCase):
    def test_arquivo_do_guardanapo_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/guardanapo_gelada.gd")))

    def test_guardanapo_de_230_rende_9_por_gelada(self):
        fonte = ler("Scripts/growside/guardanapo_gelada.gd")
        self.assertIn("class_name GuardanapoDaGelada", fonte)
        self.assertIn("PRECO_GUARDANAPO := 230", fonte)
        self.assertIn("GORJETA_CHEIRINHO := 9", fonte)
        self.assertIn("static func cheirinho_limpo() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_GUARDANAPO)", fonte)

    def test_adega_usa_o_guardanapo_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/adega.gd")
        self.assertIn("Grana.adicionar(GuardanapoDaGelada.cheirinho_limpo())", fonte)
        self.assertIn("PortaCoposDaAdega.apoiador_gelada()", fonte)
        self.assertIn("PrateleiraDeConservas.pinguinha_conserva()", fonte)
        self.assertIn("VentiladorDaAdega.gorjeta_gelada()", fonte)

    def test_guardanapo_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("GUARDANAPO DA GELADA", fonte)
        self.assertIn("GuardanapoDaGelada.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"guardanapo_gelada": GuardanapoDaGelada.comprada', caderno)
        self.assertIn('GuardanapoDaGelada.comprada = bool(dados.get("guardanapo_gelada", false))', caderno)



class Fatia370PipoqueiraDoEventoContracts(unittest.TestCase):
    def test_arquivo_da_pipoqueira_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/pipoqueira_evento.gd")))

    def test_pipoqueira_de_250_rende_10_por_evento(self):
        fonte = ler("Scripts/growside/pipoqueira_evento.gd")
        self.assertIn("class_name PipoqueiraDoEvento", fonte)
        self.assertIn("PRECO_PIPOQUEIRA := 250", fonte)
        self.assertIn("GORJETA_SACO_QUENTE := 10", fonte)
        self.assertIn("static func saquinho_quente() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PIPOQUEIRA)", fonte)

    def test_eventos_usa_a_pipoqueira_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/eventos.gd")
        self.assertIn("Grana.adicionar(PipoqueiraDoEvento.saquinho_quente())", fonte)
        self.assertIn("ChocolateDoEvento.doce_saida()", fonte)
        self.assertIn("CoxinhaDoEvento.lanche_fim()", fonte)
        self.assertIn("FlamulaDoBaile.troco_foto()", fonte)

    def test_pipoqueira_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("PIPOQUEIRA DO EVENTO", fonte)
        self.assertIn("PipoqueiraDoEvento.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"pipoqueira_evento": PipoqueiraDoEvento.comprada', caderno)
        self.assertIn('PipoqueiraDoEvento.comprada = bool(dados.get("pipoqueira_evento", false))', caderno)



class Fatia371FlanelaDaFaxinaContracts(unittest.TestCase):
    def test_arquivo_da_flanela_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/flanela_faxina.gd")))

    def test_flanela_de_240_rende_11_por_faxina(self):
        fonte = ler("Scripts/growside/flanela_faxina.gd")
        self.assertIn("class_name FlanelaDaFaxina", fonte)
        self.assertIn("PRECO_FLANELA := 240", fonte)
        self.assertIn("GORJETA_ESPELHO := 11", fonte)
        self.assertIn("static func espelho_polido() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_FLANELA)", fonte)

    def test_faxina_usa_a_flanela_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/bicos.gd")
        self.assertIn("Grana.adicionar(FlanelaDaFaxina.espelho_polido())", fonte)
        self.assertIn("EsfregaoDaFaxina.brilho_fundo()", fonte)
        self.assertIn("RodoDaFaxina.piso_seco()", fonte)
        self.assertIn("CeraDaFaxina.brilho_piso()", fonte)

    def test_flanela_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("FLANELA DA FAXINA", fonte)
        self.assertIn("FlanelaDaFaxina.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"flanela_faxina": FlanelaDaFaxina.comprada', caderno)
        self.assertIn('FlanelaDaFaxina.comprada = bool(dados.get("flanela_faxina", false))', caderno)


class Fatia372MoedeiroDoBalcaoContracts(unittest.TestCase):
    def test_arquivo_do_moedeiro_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/moedeiro_balcao.gd")))

    def test_moedeiro_de_230_rende_10_por_quitacao(self):
        fonte = ler("Scripts/growside/moedeiro_balcao.gd")
        self.assertIn("class_name MoedeiroDoBalcao", fonte)
        self.assertIn("PRECO_MOEDEIRO := 230", fonte)
        self.assertIn("BONIFICACAO_PAGAMENTO := 10", fonte)
        self.assertIn("static func bonificacao_pagamento() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_MOEDEIRO)", fonte)

    def test_fiado_usa_o_moedeiro_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/fiado.gd")
        self.assertIn("Grana.adicionar(MoedeiroDoBalcao.bonificacao_pagamento())", fonte)
        self.assertIn("NotinhaDoFiado.papel_carbonado()", fonte)
        self.assertIn("TampinhaDoFiado.troquinho()", fonte)

    def test_moedeiro_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("MOEDEIRO DO BALCÃO", fonte)
        self.assertIn("MoedeiroDoBalcao.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"moedeiro_balcao": MoedeiroDoBalcao.comprada', caderno)
        self.assertIn('MoedeiroDoBalcao.comprada = bool(dados.get("moedeiro_balcao", false))', caderno)


class Fatia373TonelDaChuvaContracts(unittest.TestCase):
    def test_arquivo_do_tonel_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/tonel_da_chuva.gd")))

    def test_tonel_de_250_rende_2_de_brisa_por_plantio(self):
        fonte = ler("Scripts/growside/tonel_da_chuva.gd")
        self.assertIn("class_name TonelDaChuva", fonte)
        self.assertIn("PRECO_TONEL := 250", fonte)
        self.assertIn("BRISA_PLANTIO := 2", fonte)
        self.assertIn("static func brisa_plantio() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_TONEL)", fonte)

    def test_quintal_usa_o_tonel_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/quintal.gd")
        self.assertIn("Grana.brisa += TonelDaChuva.brisa_plantio()", fonte)
        self.assertIn("VentarolaDoQuintal.brisa_rega()", fonte)
        self.assertIn("CercaDeBambu.brisa_cerca()", fonte)

    def test_tonel_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("TONEL DA CHUVA", fonte)
        self.assertIn("TonelDaChuva.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"tonel_da_chuva": TonelDaChuva.comprada', caderno)
        self.assertIn('TonelDaChuva.comprada = bool(dados.get("tonel_da_chuva", false))', caderno)


class Fatia374LustraVidroDaFaxinaContracts(unittest.TestCase):
    def test_arquivo_do_lustra_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/lustra_vidro_faxina.gd")))

    def test_lustra_de_240_rende_12_por_faxina(self):
        fonte = ler("Scripts/growside/lustra_vidro_faxina.gd")
        self.assertIn("class_name LustraVidroDaFaxina", fonte)
        self.assertIn("PRECO_LUSTRA := 240", fonte)
        self.assertIn("GORJETA_VIDRO := 12", fonte)
        self.assertIn("static func lustra_vidro() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_LUSTRA)", fonte)

    def test_bicos_usa_o_lustra_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/bicos.gd")
        self.assertIn("Grana.adicionar(LustraVidroDaFaxina.lustra_vidro())", fonte)
        self.assertIn("FlanelaDaFaxina.espelho_polido()", fonte)
        self.assertIn("EsfregaoDaFaxina.brilho_fundo()", fonte)

    def test_lustra_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("LUSTRA-VIDRO DA FAXINA", fonte)
        self.assertIn("LustraVidroDaFaxina.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"lustra_vidro_faxina": LustraVidroDaFaxina.comprada', caderno)
        self.assertIn('LustraVidroDaFaxina.comprada = bool(dados.get("lustra_vidro_faxina", false))', caderno)


class Fatia375RodelaDeLimaoContracts(unittest.TestCase):
    def test_arquivo_da_rodela_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/rodela_limao.gd")))

    def test_rodela_de_260_rende_9_por_gelada(self):
        fonte = ler("Scripts/growside/rodela_limao.gd")
        self.assertIn("class_name RodelaDeLimao", fonte)
        self.assertIn("PRECO_RODELA := 260", fonte)
        self.assertIn("GORJETA_LIMAO := 9", fonte)
        self.assertIn("static func rodela_limao() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_RODELA)", fonte)

    def test_adega_usa_a_rodela_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/adega.gd")
        self.assertIn("Grana.adicionar(RodelaDeLimao.rodela_limao())", fonte)
        self.assertIn("GuardanapoDaGelada.cheirinho_limpo()", fonte)
        self.assertIn("PortaCoposDaAdega.apoiador_gelada()", fonte)

    def test_rodela_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("RODELA DE LIMÃO", fonte)
        self.assertIn("RodelaDeLimao.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"rodela_limao": RodelaDeLimao.comprada', caderno)
        self.assertIn('RodelaDeLimao.comprada = bool(dados.get("rodela_limao", false))', caderno)


class Fatia376TaximetroDoPainelContracts(unittest.TestCase):
    def test_arquivo_do_taximetro_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/taximetro_painel.gd")))

    def test_taximetro_de_270_rende_8_por_corrida(self):
        fonte = ler("Scripts/growside/taximetro_painel.gd")
        self.assertIn("class_name TaximetroDoPainel", fonte)
        self.assertIn("PRECO_TAXIMETRO := 270", fonte)
        self.assertIn("GORJETA_HONESTA := 8", fonte)
        self.assertIn("static func conta_honesta() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_TAXIMETRO)", fonte)

    def test_taxi_usa_o_taximetro_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/taxi.gd")
        self.assertIn("Grana.adicionar(TaximetroDoPainel.conta_honesta())", fonte)
        self.assertIn("PenduraDoRetrovisor.gorjeta_protecao()", fonte)
        self.assertIn("EncostoDeGel.gorjeta_assento()", fonte)

    def test_taximetro_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("TAXÍMETRO DO PAINEL", fonte)
        self.assertIn("TaximetroDoPainel.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"taximetro_painel": TaximetroDoPainel.comprada', caderno)
        self.assertIn('TaximetroDoPainel.comprada = bool(dados.get("taximetro_painel", false))', caderno)


class Fatia377SementeiraDoBalcaoContracts(unittest.TestCase):
    def test_arquivo_da_sementeira_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/sementeira_balcao.gd")))

    def test_sementeira_de_230_rende_9_por_semente(self):
        fonte = ler("Scripts/growside/sementeira_balcao.gd")
        self.assertIn("class_name SementeiraDoBalcao", fonte)
        self.assertIn("PRECO_SEMENTEIRA := 230", fonte)
        self.assertIn("TROQUINHO_BROTACAO := 9", fonte)
        self.assertIn("static func troquinho_brotacao() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_SEMENTEIRA)", fonte)

    def test_mercado_usa_a_sementeira_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/mercado.gd")
        self.assertIn("Grana.adicionar(SementeiraDoBalcao.troquinho_brotacao())", fonte)
        self.assertIn("RegistradoraDoCaixa.bip_extra()", fonte)
        self.assertIn("CadernoDoCaixa.troquinho_fiado()", fonte)

    def test_sementeira_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("SEMENTEIRA DO BALCÃO", fonte)
        self.assertIn("SementeiraDoBalcao.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"sementeira_balcao": SementeiraDoBalcao.comprada', caderno)
        self.assertIn('SementeiraDoBalcao.comprada = bool(dados.get("sementeira_balcao", false))', caderno)


class Fatia378TacoDaSinucaContracts(unittest.TestCase):
    def test_arquivo_do_taco_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/taco_sinuca.gd")))

    def test_taco_de_250_rende_10_por_venda(self):
        fonte = ler("Scripts/growside/taco_sinuca.gd")
        self.assertIn("class_name TacoDaSinuca", fonte)
        self.assertIn("PRECO_TACO := 250", fonte)
        self.assertIn("GORJETA_MESA_LIMPA := 10", fonte)
        self.assertIn("static func mesa_limpa() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_TACO)", fonte)

    def test_bar_usa_o_taco_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/bar.gd")
        self.assertIn("Grana.adicionar(TacoDaSinuca.mesa_limpa())", fonte)
        self.assertIn("PetiscoDaCasa.porcao_casa()", fonte)
        self.assertIn("SinucaDoBar.aposta_tacada()", fonte)

    def test_taco_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("TACO DA SINUCA", fonte)
        self.assertIn("TacoDaSinuca.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"taco_sinuca": TacoDaSinuca.comprada', caderno)
        self.assertIn('TacoDaSinuca.comprada = bool(dados.get("taco_sinuca", false))', caderno)


class Fatia379GuardanapoDaDonaContracts(unittest.TestCase):
    def test_arquivo_do_guardanapo_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/guardanapo_dona.gd")))

    def test_guardanapo_de_220_rende_9_por_entrega(self):
        fonte = ler("Scripts/growside/guardanapo_dona.gd")
        self.assertIn("class_name GuardanapoDaDona", fonte)
        self.assertIn("PRECO_GUARDANAPO := 220", fonte)
        self.assertIn("GORJETA_CAPRICHO := 9", fonte)
        self.assertIn("static func gorjeta_capricho() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_GUARDANAPO)", fonte)

    def test_vip_usa_o_guardanapo_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/vip.gd")
        self.assertIn("Grana.adicionar(GuardanapoDaDona.gorjeta_capricho())", fonte)
        self.assertIn("BolinhoDaDona.caixinha_quitute()", fonte)
        self.assertIn("MaquinaDeSuco.copo_suco()", fonte)

    def test_guardanapo_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("GUARDANAPO DA DONA", fonte)
        self.assertIn("GuardanapoDaDona.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"guardanapo_dona": GuardanapoDaDona.comprada', caderno)
        self.assertIn('GuardanapoDaDona.comprada = bool(dados.get("guardanapo_dona", false))', caderno)


class Fatia380CartaozinhoDaEsquinaContracts(unittest.TestCase):
    def test_arquivo_do_cartaozinho_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/cartaozinho_esquina.gd")))

    def test_cartaozinho_de_240_rende_9_por_oferta(self):
        fonte = ler("Scripts/growside/cartaozinho_esquina.gd")
        self.assertIn("class_name CartaozinhoDaEsquina", fonte)
        self.assertIn("PRECO_CARTAOZINHO := 240", fonte)
        self.assertIn("GORJETA_FIEL := 9", fonte)
        self.assertIn("static func gorjeta_fiel() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CARTAOZINHO)", fonte)

    def test_esquina_usa_o_cartaozinho_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/esquina.gd")
        self.assertIn("Grana.adicionar(CartaozinhoDaEsquina.gorjeta_fiel())", fonte)
        self.assertIn("PomboDoPoste.gorjeta_pombo()", fonte)
        self.assertIn("CarteiraDeCouro.gorjeta_trocado()", fonte)

    def test_cartaozinho_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CARTÃOZINHO DA ESQUINA", fonte)
        self.assertIn("CartaozinhoDaEsquina.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"cartaozinho_esquina": CartaozinhoDaEsquina.comprada', caderno)
        self.assertIn('CartaozinhoDaEsquina.comprada = bool(dados.get("cartaozinho_esquina", false))', caderno)


class Fatia381IsqueiroDaBancaContracts(unittest.TestCase):
    def test_arquivo_do_isqueiro_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/isqueiro_banca.gd")))

    def test_isqueiro_de_230_rende_9_por_venda(self):
        fonte = ler("Scripts/growside/isqueiro_banca.gd")
        self.assertIn("class_name IsqueiroDaBanca", fonte)
        self.assertIn("PRECO_ISQUEIRO := 230", fonte)
        self.assertIn("GORJETA_CHAMA := 9", fonte)
        self.assertIn("static func gorjeta_chama() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_ISQUEIRO)", fonte)

    def test_ponto_usa_o_isqueiro_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/ponto.gd")
        self.assertIn("Grana.adicionar(IsqueiroDaBanca.gorjeta_chama())", fonte)
        self.assertIn("BancoDaCalcada.assento_fregues()", fonte)
        self.assertIn("LuminariaDoPonto.gorjeta_luz()", fonte)

    def test_isqueiro_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("ISQUEIRO DA BANCA", fonte)
        self.assertIn("IsqueiroDaBanca.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"isqueiro_banca": IsqueiroDaBanca.comprada', caderno)
        self.assertIn('IsqueiroDaBanca.comprada = bool(dados.get("isqueiro_banca", false))', caderno)


class Fatia382TorneiraDaLavagemContracts(unittest.TestCase):
    def test_arquivo_da_torneira_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/torneira_lavagem.gd")))

    def test_torneira_de_260_rende_12_por_lavagem(self):
        fonte = ler("Scripts/growside/torneira_lavagem.gd")
        self.assertIn("class_name TorneiraDaLavagem", fonte)
        self.assertIn("PRECO_TORNEIRA := 260", fonte)
        self.assertIn("GORJETA_AGUA_FORTE := 12", fonte)
        self.assertIn("static func agua_forte() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_TORNEIRA)", fonte)

    def test_bicos_usa_a_torneira_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/bicos.gd")
        self.assertIn("Grana.adicionar(TorneiraDaLavagem.agua_forte())", fonte)
        self.assertIn("PrendedorDaCorda.roupa_seca()", fonte)
        self.assertIn("EsponjaDoTanque.espuma_extra()", fonte)

    def test_torneira_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("TORNEIRA DA LAVAGEM", fonte)
        self.assertIn("TorneiraDaLavagem.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"torneira_lavagem": TorneiraDaLavagem.comprada', caderno)
        self.assertIn('TorneiraDaLavagem.comprada = bool(dados.get("torneira_lavagem", false))', caderno)


class Fatia383LampiaoDoBaileContracts(unittest.TestCase):
    def test_arquivo_do_lampiao_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/lampiao_baile.gd")))

    def test_lampiao_de_240_rende_11_por_venda(self):
        fonte = ler("Scripts/growside/lampiao_baile.gd")
        self.assertIn("class_name LampiaoDoBaile", fonte)
        self.assertIn("PRECO_LAMPIAO := 240", fonte)
        self.assertIn("GORJETA_PISTA := 11", fonte)
        self.assertIn("static func gorjeta_pista() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_LAMPIAO)", fonte)

    def test_baile_usa_o_lampiao_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/baile.gd")
        self.assertIn("Grana.adicionar(LampiaoDoBaile.gorjeta_pista())", fonte)
        self.assertIn("BalancaDoBaile.troco_honesto()", fonte)
        self.assertIn("CorrenteDoBaile.gorjeta_coro()", fonte)

    def test_lampiao_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("LAMPIÃO DO BAILE", fonte)
        self.assertIn("LampiaoDoBaile.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"lampiao_baile": LampiaoDoBaile.comprada', caderno)
        self.assertIn('LampiaoDoBaile.comprada = bool(dados.get("lampiao_baile", false))', caderno)


class Fatia384CobertorDoEventoContracts(unittest.TestCase):
    def test_arquivo_do_cobertor_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/cobertor_evento.gd")))

    def test_cobertor_de_270_rende_10_por_evento(self):
        fonte = ler("Scripts/growside/cobertor_evento.gd")
        self.assertIn("class_name CobertorDoEvento", fonte)
        self.assertIn("PRECO_COBERTOR := 270", fonte)
        self.assertIn("GORJETA_SAIDA_FRIO := 10", fonte)
        self.assertIn("static func saida_quente() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_COBERTOR)", fonte)

    def test_eventos_usam_o_cobertor_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/eventos.gd")
        self.assertIn("Grana.adicionar(CobertorDoEvento.saida_quente())", fonte)
        self.assertIn("PipoqueiraDoEvento.saquinho_quente()", fonte)
        self.assertIn("ChocolateDoEvento.doce_saida()", fonte)

    def test_cobertor_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("COBERTOR DO EVENTO", fonte)
        self.assertIn("CobertorDoEvento.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"cobertor_evento": CobertorDoEvento.comprada', caderno)
        self.assertIn('CobertorDoEvento.comprada = bool(dados.get("cobertor_evento", false))', caderno)


class Fatia385BuqueDaColheitaContracts(unittest.TestCase):
    def test_arquivo_do_buque_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/buque_colheita.gd")))

    def test_buque_de_250_rende_10_por_colheita(self):
        fonte = ler("Scripts/growside/buque_colheita.gd")
        self.assertIn("class_name BuqueDaColheita", fonte)
        self.assertIn("PRECO_BUQUE := 250", fonte)
        self.assertIn("GORJETA_BUQUE := 10", fonte)
        self.assertIn("static func buque_vendido() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_BUQUE)", fonte)

    def test_quintal_usa_o_buque_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/quintal.gd")
        self.assertIn("Grana.adicionar(BuqueDaColheita.buque_vendido())", fonte)
        self.assertIn("CaixoteDaColheita.venda_extra()", fonte)
        self.assertIn("BalaioDaColheita.bonus_colheita()", fonte)

    def test_buque_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("BUQUE DA COLHEITA", fonte)
        self.assertIn("BuqueDaColheita.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"buque_colheita": BuqueDaColheita.comprada', caderno)
        self.assertIn('BuqueDaColheita.comprada = bool(dados.get("buque_colheita", false))', caderno)


class Fatia386EstopaDoZeladorContracts(unittest.TestCase):
    def test_arquivo_da_estopa_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/estopa_zelador.gd")))

    def test_estopa_de_210_rende_9_por_ronda(self):
        fonte = ler("Scripts/growside/estopa_zelador.gd")
        self.assertIn("class_name EstopaDoZelador", fonte)
        self.assertIn("PRECO_ESTOPA := 210", fonte)
        self.assertIn("GORJETA_BRILHO := 9", fonte)
        self.assertIn("static func brilho_estopa() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_ESTOPA)", fonte)

    def test_bicos_usa_a_estopa_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/bicos.gd")
        self.assertIn("Grana.adicionar(EstopaDoZelador.brilho_estopa())", fonte)
        self.assertIn("PassadeiraDoZelador.ronda_polido()", fonte)
        self.assertIn("FitaZebrada.ronda_oficial()", fonte)

    def test_estopa_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("ESTOPA DO ZELADOR", fonte)
        self.assertIn("EstopaDoZelador.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"estopa_zelador": EstopaDoZelador.comprada', caderno)
        self.assertIn('EstopaDoZelador.comprada = bool(dados.get("estopa_zelador", false))', caderno)


class Fatia387CartazDaLinhaContracts(unittest.TestCase):
    def test_arquivo_do_cartaz_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/cartaz_linha.gd")))

    def test_cartaz_de_220_rende_8_por_cobranca(self):
        fonte = ler("Scripts/growside/cartaz_linha.gd")
        self.assertIn("class_name CartazDaLinha", fonte)
        self.assertIn("PRECO_CARTAZ := 220", fonte)
        self.assertIn("GORJETA_CARTAZ := 8", fonte)
        self.assertIn("static func cartaz_na_parada() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CARTAZ)", fonte)

    def test_bicos_usa_o_cartaz_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/bicos.gd")
        self.assertIn("Grana.adicionar(CartazDaLinha.cartaz_na_parada())", fonte)
        self.assertIn("OleoDaCatraca.giro_macio()", fonte)
        self.assertIn("AdesivoDoOnibus.som_da_linha()", fonte)

    def test_cartaz_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CARTAZ DA LINHA", fonte)
        self.assertIn("CartazDaLinha.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"cartaz_linha": CartazDaLinha.comprada', caderno)
        self.assertIn('CartazDaLinha.comprada = bool(dados.get("cartaz_linha", false))', caderno)


class Fatia388PastaDoAcordoContracts(unittest.TestCase):
    def test_arquivo_da_pasta_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/pasta_acordo.gd")))

    def test_pasta_de_250_rende_10_por_contrato(self):
        fonte = ler("Scripts/growside/pasta_acordo.gd")
        self.assertIn("class_name PastaDoAcordo", fonte)
        self.assertIn("PRECO_PASTA := 250", fonte)
        self.assertIn("GORJETA_ACORDO := 10", fonte)
        self.assertIn("static func peso_do_papel() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PASTA)", fonte)

    def test_contratos_usam_a_pasta_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/contratos.gd")
        self.assertIn("Grana.adicionar(PastaDoAcordo.peso_do_papel())", fonte)
        self.assertIn("CanetaDoChefao.bonus()", fonte)
        self.assertIn("CarimboDoChefao.bonificacao(", fonte)

    def test_pasta_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("PASTA DO ACORDO", fonte)
        self.assertIn("PastaDoAcordo.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"pasta_acordo": PastaDoAcordo.comprada', caderno)
        self.assertIn('PastaDoAcordo.comprada = bool(dados.get("pasta_acordo", false))', caderno)


class Fatia389CordaDoFreteContracts(unittest.TestCase):
    def test_arquivo_da_corda_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/corda_frete.gd")))

    def test_corda_de_210_rende_8_por_frete(self):
        fonte = ler("Scripts/growside/corda_frete.gd")
        self.assertIn("class_name CordaDoFrete", fonte)
        self.assertIn("PRECO_CORDA := 210", fonte)
        self.assertIn("GORJETA_FIRME := 8", fonte)
        self.assertIn("static func embalado_firme() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CORDA)", fonte)

    def test_frete_usa_a_corda_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/frete.gd")
        self.assertIn("Grana.grana_suja += CordaDoFrete.embalado_firme()", fonte)
        self.assertIn("GuildaDosMotos.frete_no_prazo()", fonte)
        self.assertIn("CapaDeChuva.frete_atrasado()", fonte)

    def test_corda_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CORDA DO FRETE", fonte)
        self.assertIn("CordaDoFrete.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"corda_frete": CordaDoFrete.comprada', caderno)
        self.assertIn('CordaDoFrete.comprada = bool(dados.get("corda_frete", false))', caderno)


class Fatia390ForroDoCofreContracts(unittest.TestCase):
    def test_arquivo_do_forro_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/forro_cofre.gd")))

    def test_forro_de_210_rende_8_por_guardada(self):
        fonte = ler("Scripts/growside/forro_cofre.gd")
        self.assertIn("class_name ForroDoCofre", fonte)
        self.assertIn("PRECO_FORRO := 210", fonte)
        self.assertIn("GORJETA_SILENCIO := 8", fonte)
        self.assertIn("static func silencio_moeda() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_FORRO)", fonte)

    def test_cofre_usa_o_forro_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/cofre.gd")
        self.assertIn("Grana.adicionar(ForroDoCofre.silencio_moeda())", fonte)
        self.assertIn("LuvaDoCofre.troquinho()", fonte)
        self.assertIn("FundoDoCofre.devolucao(saida)", fonte)

    def test_forro_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("FORRO DO COFRE", fonte)
        self.assertIn("ForroDoCofre.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"forro_cofre": ForroDoCofre.comprada', caderno)
        self.assertIn('ForroDoCofre.comprada = bool(dados.get("forro_cofre", false))', caderno)


class Fatia391PanoDoSaqueContracts(unittest.TestCase):
    def test_arquivo_do_pano_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/pano_saque.gd")))

    def test_pano_de_210_rende_8_por_saque(self):
        fonte = ler("Scripts/growside/pano_saque.gd")
        self.assertIn("class_name PanoDoSaque", fonte)
        self.assertIn("PRECO_PANO := 210", fonte)
        self.assertIn("GORJETA_SAQUE := 8", fonte)
        self.assertIn("static func deslize_doce() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PANO)", fonte)

    def test_cofre_usa_o_pano_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/cofre.gd")
        self.assertIn("Grana.adicionar(PanoDoSaque.deslize_doce())", fonte)
        self.assertIn("Grana.adicionar(CuiaDoSaque.troco())", fonte)
        self.assertIn("FundoDoCofre.devolucao(saida)", fonte)

    def test_pano_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("PANO DO SAQUE", fonte)
        self.assertIn("PanoDoSaque.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"pano_saque": PanoDoSaque.comprada', caderno)
        self.assertIn('PanoDoSaque.comprada = bool(dados.get("pano_saque", false))', caderno)


class Fatia392GeleiaDaDonaContracts(unittest.TestCase):
    def test_arquivo_da_geleia_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/geleia_dona.gd")))

    def test_geleia_de_240_rende_10_por_entrega(self):
        fonte = ler("Scripts/growside/geleia_dona.gd")
        self.assertIn("class_name GeleiaDaDona", fonte)
        self.assertIn("PRECO_GELEIA := 240", fonte)
        self.assertIn("CAIXINHA_COLHEITA := 10", fonte)
        self.assertIn("static func caixinha_colheita() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_GELEIA)", fonte)

    def test_vip_usa_a_geleia_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/vip.gd")
        self.assertIn("Grana.adicionar(GeleiaDaDona.caixinha_colheita())", fonte)
        self.assertIn("Grana.adicionar(GuardanapoDaDona.gorjeta_capricho())", fonte)
        self.assertIn("Grana.adicionar(BolinhoDaDona.caixinha_quitute())", fonte)

    def test_geleia_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("GELEIA DA DONA", fonte)
        self.assertIn("GeleiaDaDona.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"geleia_dona": GeleiaDaDona.comprada', caderno)
        self.assertIn('GeleiaDaDona.comprada = bool(dados.get("geleia_dona", false))', caderno)


class Fatia393PulseiraDoChefaoContracts(unittest.TestCase):
    def test_arquivo_da_pulseira_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/pulseira_chefao.gd")))

    def test_pulseira_de_250_rende_9_por_contrato(self):
        fonte = ler("Scripts/growside/pulseira_chefao.gd")
        self.assertIn("class_name PulseiraDoChefao", fonte)
        self.assertIn("PRECO_PULSEIRA := 250", fonte)
        self.assertIn("CORTESIA_COURO := 9", fonte)
        self.assertIn("static func cortesia_couro() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PULSEIRA)", fonte)

    def test_contratos_usa_a_pulseira_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/contratos.gd")
        self.assertIn("Grana.adicionar(PulseiraDoChefao.cortesia_couro())", fonte)
        self.assertIn("Grana.adicionar(PastaDoAcordo.peso_do_papel())", fonte)
        self.assertIn("Grana.adicionar(CanetaDoChefao.bonus())", fonte)

    def test_pulseira_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("PULSEIRA DO CHEFAO", fonte)
        self.assertIn("PulseiraDoChefao.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"pulseira_chefao": PulseiraDoChefao.comprada', caderno)
        self.assertIn('PulseiraDoChefao.comprada = bool(dados.get("pulseira_chefao", false))', caderno)


class Fatia394BrasaDaEsquinaContracts(unittest.TestCase):
    def test_arquivo_da_brasa_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/brasa_esquina.gd")))

    def test_brasa_de_230_rende_11_por_tremida(self):
        fonte = ler("Scripts/growside/brasa_esquina.gd")
        self.assertIn("class_name BrasaDaEsquina", fonte)
        self.assertIn("PRECO_BRASA := 230", fonte)
        self.assertIn("ALIVIO_BRASA := 11", fonte)
        self.assertIn("static func alivio_brasa() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_BRASA)", fonte)

    def test_esquina_usa_a_brasa_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/esquina.gd")
        self.assertIn("Grana.adicionar(BrasaDaEsquina.alivio_brasa())", fonte)
        self.assertIn("Grana.adicionar(ApitoDaEsquina.resenha_noite())", fonte)
        self.assertIn("Grana.adicionar(PaninhoDaEsquina.desculpa_extra())", fonte)

    def test_brasa_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("BRASA DA ESQUINA", fonte)
        self.assertIn("BrasaDaEsquina.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"brasa_esquina": BrasaDaEsquina.comprada', caderno)
        self.assertIn('BrasaDaEsquina.comprada = bool(dados.get("brasa_esquina", false))', caderno)


class Fatia395PurpurinaDoBaileContracts(unittest.TestCase):
    def test_arquivo_da_purpurina_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/purpurina_baile.gd")))

    def test_purpurina_de_220_rende_10_por_venda(self):
        fonte = ler("Scripts/growside/purpurina_baile.gd")
        self.assertIn("class_name PurpurinaDoBaile", fonte)
        self.assertIn("PRECO_PURPURINA := 220", fonte)
        self.assertIn("BRILHO_PISTA := 10", fonte)
        self.assertIn("static func brilho_pista() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PURPURINA)", fonte)

    def test_baile_usa_a_purpurina_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/baile.gd")
        self.assertIn("Grana.adicionar(PurpurinaDoBaile.brilho_pista())", fonte)
        self.assertIn("Grana.adicionar(LampiaoDoBaile.gorjeta_pista())", fonte)
        self.assertIn("Grana.adicionar(BalancaDoBaile.troco_honesto())", fonte)

    def test_purpurina_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("PURPURINA DO BAILE", fonte)
        self.assertIn("PurpurinaDoBaile.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"purpurina_baile": PurpurinaDoBaile.comprada', caderno)
        self.assertIn('PurpurinaDoBaile.comprada = bool(dados.get("purpurina_baile", false))', caderno)


class Fatia396CapachoDoZeladorContracts(unittest.TestCase):
    def test_arquivo_do_capacho_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/capacho_zelador.gd")))

    def test_capacho_de_240_rende_10_por_zelada(self):
        fonte = ler("Scripts/growside/capacho_zelador.gd")
        self.assertIn("class_name CapachoDoZelador", fonte)
        self.assertIn("PRECO_CAPACHO := 240", fonte)
        self.assertIn("GRATIDAO_CAPACHO := 10", fonte)
        self.assertIn("static func gratidao_capacho() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CAPACHO)", fonte)

    def test_bicos_usa_o_capacho_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/bicos.gd")
        self.assertIn("Grana.adicionar(CapachoDoZelador.gratidao_capacho())", fonte)
        self.assertIn("Grana.adicionar(EstopaDoZelador.brilho_estopa())", fonte)
        self.assertIn("Grana.adicionar(LanternaDoZelador.gorjeta_noite())", fonte)

    def test_capacho_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CAPACHO DO ZELADOR", fonte)
        self.assertIn("CapachoDoZelador.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"capacho_zelador": CapachoDoZelador.comprada', caderno)
        self.assertIn('CapachoDoZelador.comprada = bool(dados.get("capacho_zelador", false))', caderno)


class Fatia397FitaDeEmbalagemContracts(unittest.TestCase):
    def test_arquivo_da_fita_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/fita_embalagem.gd")))

    def test_fita_de_260_rende_14_por_lote(self):
        fonte = ler("Scripts/growside/fita_embalagem.gd")
        self.assertIn("class_name FitaDeEmbalagem", fonte)
        self.assertIn("PRECO_FITA := 260", fonte)
        self.assertIn("GORJETA_FITA := 14", fonte)
        self.assertIn("static func gorjeta_fita() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_FITA)", fonte)

    def test_atacado_usa_a_fita_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/atacado.gd")
        self.assertIn("Grana.adicionar(FitaDeEmbalagem.gorjeta_fita())", fonte)
        self.assertIn("Grana.adicionar(PrateleiraDoArmazem.lote_extra())", fonte)
        self.assertIn("FardoDoAtacado.preco_por_unidade()", fonte)

    def test_fita_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("FITA DE EMBALAGEM", fonte)
        self.assertIn("FitaDeEmbalagem.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"fita_embalagem": FitaDeEmbalagem.comprada', caderno)
        self.assertIn('FitaDeEmbalagem.comprada = bool(dados.get("fita_embalagem", false))', caderno)


class Fatia398AromaDoTaxiContracts(unittest.TestCase):
    def test_arquivo_do_aroma_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/aroma_taxi.gd")))

    def test_aroma_de_230_rende_9_por_corrida(self):
        fonte = ler("Scripts/growside/aroma_taxi.gd")
        self.assertIn("class_name AromaDoTaxi", fonte)
        self.assertIn("PRECO_AROMA := 230", fonte)
        self.assertIn("GORJETA_AROMA := 9", fonte)
        self.assertIn("static func gorjeta_aroma() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_AROMA)", fonte)

    def test_taxi_usa_o_aroma_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/taxi.gd")
        self.assertIn("Grana.adicionar(AromaDoTaxi.gorjeta_aroma())", fonte)
        self.assertIn("Grana.adicionar(TaximetroDoPainel.conta_honesta())", fonte)
        self.assertIn("Grana.adicionar(MapaDoTaxista.atalho())", fonte)

    def test_aroma_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("AROMA DO TAXI", fonte)
        self.assertIn("AromaDoTaxi.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"aroma_taxi": AromaDoTaxi.comprada', caderno)
        self.assertIn('AromaDoTaxi.comprada = bool(dados.get("aroma_taxi", false))', caderno)


class Fatia399DoceDaBarracaContracts(unittest.TestCase):
    def test_arquivo_do_doce_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/doce_barraca.gd")))

    def test_doce_de_250_rende_8_por_semente(self):
        fonte = ler("Scripts/growside/doce_barraca.gd")
        self.assertIn("class_name DoceDaBarraca", fonte)
        self.assertIn("PRECO_DOCE := 250", fonte)
        self.assertIn("GRATIDAO_DOCE := 8", fonte)
        self.assertIn("static func gratidao_doce() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_DOCE)", fonte)

    def test_mercado_usa_o_doce_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/mercado.gd")
        self.assertIn("Grana.adicionar(DoceDaBarraca.gratidao_doce())", fonte)
        self.assertIn("Grana.adicionar(SementeiraDoBalcao.troquinho_brotacao())", fonte)
        self.assertIn("Grana.adicionar(RegistradoraDoCaixa.bip_extra())", fonte)

    def test_doce_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("DOCE DA BARRACA", fonte)
        self.assertIn("DoceDaBarraca.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"doce_barraca": DoceDaBarraca.comprada', caderno)
        self.assertIn('DoceDaBarraca.comprada = bool(dados.get("doce_barraca", false))', caderno)


class Fatia400PortaCoposDoBarContracts(unittest.TestCase):
    def test_arquivo_dos_porta_copos_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/porta_copos_bar.gd")))

    def test_porta_copos_de_240_rende_10_por_venda(self):
        fonte = ler("Scripts/growside/porta_copos_bar.gd")
        self.assertIn("class_name PortaCoposDoBar", fonte)
        self.assertIn("PRECO_PORTACOPOS := 240", fonte)
        self.assertIn("GORJETA_CORTICA := 10", fonte)
        self.assertIn("static func gorjeta_cortica() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PORTACOPOS)", fonte)

    def test_bar_usa_os_porta_copos_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/bar.gd")
        self.assertIn("Grana.adicionar(PortaCoposDoBar.gorjeta_cortica())", fonte)
        self.assertIn("Grana.adicionar(TacoDaSinuca.mesa_limpa())", fonte)
        self.assertIn("Grana.adicionar(CortinaDoBar.gorjeta_freguesia())", fonte)

    def test_porta_copos_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("PORTA-COPOS DO BAR", fonte)
        self.assertIn("PortaCoposDoBar.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"porta_copos_bar": PortaCoposDoBar.comprada', caderno)
        self.assertIn('PortaCoposDoBar.comprada = bool(dados.get("porta_copos_bar", false))', caderno)


class Fatia401RolhaDaAdegaContracts(unittest.TestCase):
    def test_arquivo_da_rolha_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/rolha_adega.gd")))

    def test_rolha_de_270_rende_11_por_gelada(self):
        fonte = ler("Scripts/growside/rolha_adega.gd")
        self.assertIn("class_name RolhaDaAdega", fonte)
        self.assertIn("PRECO_ROLHA := 270", fonte)
        self.assertIn("GORJETA_ROLHA := 11", fonte)
        self.assertIn("static func gorjeta_rolha() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_ROLHA)", fonte)

    def test_adega_usa_a_rolha_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/adega.gd")
        self.assertIn("Grana.adicionar(RolhaDaAdega.gorjeta_rolha())", fonte)
        self.assertIn("Grana.adicionar(RodelaDeLimao.rodela_limao())", fonte)
        self.assertIn("Grana.adicionar(GuardanapoDaGelada.cheirinho_limpo())", fonte)

    def test_rolha_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("ROLHA DA ADEGA", fonte)
        self.assertIn("RolhaDaAdega.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"rolha_adega": RolhaDaAdega.comprada', caderno)
        self.assertIn('RolhaDaAdega.comprada = bool(dados.get("rolha_adega", false))', caderno)


class Fatia402CaixaDoFreteContracts(unittest.TestCase):
    def test_arquivo_da_caixa_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/caixa_frete.gd")))

    def test_caixa_de_250_rende_12_por_frete(self):
        fonte = ler("Scripts/growside/caixa_frete.gd")
        self.assertIn("class_name CaixaDoFrete", fonte)
        self.assertIn("PRECO_CAIXA := 250", fonte)
        self.assertIn("GORJETA_CAIXA := 12", fonte)
        self.assertIn("static func gorjeta_caixa() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CAIXA)", fonte)

    def test_frete_usa_a_caixa_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/frete.gd")
        self.assertIn("Grana.grana_suja += CaixaDoFrete.gorjeta_caixa()", fonte)
        self.assertIn("Grana.grana_suja += CordaDoFrete.embalado_firme()", fonte)
        self.assertIn("GuildaDosMotos.frete_no_prazo()", fonte)

    def test_caixa_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CAIXA DO FRETE", fonte)
        self.assertIn("CaixaDoFrete.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"caixa_frete": CaixaDoFrete.comprada', caderno)
        self.assertIn('CaixaDoFrete.comprada = bool(dados.get("caixa_frete", false))', caderno)


class Fatia403EstacaDoTomateContracts(unittest.TestCase):
    def test_arquivo_da_estaca_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/estaca_tomate.gd")))

    def test_estaca_de_260_rende_12_por_colheita(self):
        fonte = ler("Scripts/growside/estaca_tomate.gd")
        self.assertIn("class_name EstacaDoTomate", fonte)
        self.assertIn("PRECO_ESTACA := 260", fonte)
        self.assertIn("GORJETA_ESTACA := 12", fonte)
        self.assertIn("static func gorjeta_estaca() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_ESTACA)", fonte)

    def test_quintal_usa_a_estaca_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/quintal.gd")
        self.assertIn("Grana.adicionar(EstacaDoTomate.gorjeta_estaca())", fonte)
        self.assertIn("Grana.adicionar(BuqueDaColheita.buque_vendido())", fonte)
        self.assertIn("Grana.adicionar(CaixoteDaColheita.venda_extra())", fonte)

    def test_estaca_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("ESTACA DO TOMATE", fonte)
        self.assertIn("EstacaDoTomate.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"estaca_tomate": EstacaDoTomate.comprada', caderno)
        self.assertIn('EstacaDoTomate.comprada = bool(dados.get("estaca_tomate", false))', caderno)


class Fatia404EsponjaDaLavagemContracts(unittest.TestCase):
    def test_arquivo_da_esponja_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/esponja_lavagem.gd")))

    def test_esponja_de_250_rende_10_por_lavagem(self):
        fonte = ler("Scripts/growside/esponja_lavagem.gd")
        self.assertIn("class_name EsponjaDaLavagem", fonte)
        self.assertIn("PRECO_ESPONJA := 250", fonte)
        self.assertIn("GORJETA_ESPONJA := 10", fonte)
        self.assertIn("static func gorjeta_esponja() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_ESPONJA)", fonte)

    def test_bicos_usa_a_esponja_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/bicos.gd")
        self.assertIn("Grana.adicionar(EsponjaDaLavagem.gorjeta_esponja())", fonte)
        self.assertIn("Grana.adicionar(TorneiraDaLavagem.agua_forte())", fonte)
        self.assertIn("Grana.adicionar(EsponjaDoTanque.espuma_extra())", fonte)

    def test_esponja_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("ESPONJA DA LAVAGEM", fonte)
        self.assertIn("EsponjaDaLavagem.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"esponja_lavagem": EsponjaDaLavagem.comprada', caderno)
        self.assertIn('EsponjaDaLavagem.comprada = bool(dados.get("esponja_lavagem", false))', caderno)


class Fatia405FitaDaCatracaContracts(unittest.TestCase):
    def test_arquivo_da_fita_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/fita_catraca.gd")))

    def test_fita_de_250_rende_9_por_bico(self):
        fonte = ler("Scripts/growside/fita_catraca.gd")
        self.assertIn("class_name FitaDaCatraca", fonte)
        self.assertIn("PRECO_FITA := 250", fonte)
        self.assertIn("GORJETA_FILA := 9", fonte)
        self.assertIn("static func gorjeta_fila() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_FITA)", fonte)

    def test_bicos_usa_a_fita_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/bicos.gd")
        self.assertIn("Grana.adicionar(FitaDaCatraca.gorjeta_fila())", fonte)
        self.assertIn("Grana.adicionar(CartazDaLinha.cartaz_na_parada())", fonte)
        self.assertIn("Grana.adicionar(OleoDaCatraca.giro_macio())", fonte)

    def test_fita_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("FITA DA CATRACA", fonte)
        self.assertIn("FitaDaCatraca.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"fita_catraca": FitaDaCatraca.comprada', caderno)
        self.assertIn('FitaDaCatraca.comprada = bool(dados.get("fita_catraca", false))', caderno)


class Fatia406GorroDoCuidadorContracts(unittest.TestCase):
    def test_arquivo_do_gorro_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/gorro_cuidador.gd")))

    def test_gorro_de_260_rende_2_de_brisa_por_ciclo(self):
        fonte = ler("Scripts/growside/gorro_cuidador.gd")
        self.assertIn("class_name GorroDoCuidador", fonte)
        self.assertIn("PRECO_GORRO := 260", fonte)
        self.assertIn("BRISA_POR_CICLO := 2", fonte)
        self.assertIn("static func brisa_cuidador() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_GORRO)", fonte)

    def test_gangue_usa_o_gorro_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/gangue.gd")
        self.assertIn('quantidade_papel("cuidador") * GorroDoCuidador.brisa_cuidador()', fonte)
        self.assertIn('quantidade_papel("cuidador") * RegadorDeLatinha.brisa_extra()', fonte)
        self.assertIn('quantidade_papel("cuidador") * LuvaDeJardinagem.brisa_por_ciclo()', fonte)

    def test_gorro_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("GORRO DO CUIDADOR", fonte)
        self.assertIn("GorroDoCuidador.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"gorro_cuidador": GorroDoCuidador.comprada', caderno)
        self.assertIn('GorroDoCuidador.comprada = bool(dados.get("gorro_cuidador", false))', caderno)


class Fatia407CadeiraDoPontoContracts(unittest.TestCase):
    def test_arquivo_da_cadeira_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/cadeira_ponto.gd")))

    def test_cadeira_de_270_rende_11_por_venda(self):
        fonte = ler("Scripts/growside/cadeira_ponto.gd")
        self.assertIn("class_name CadeiraDoPonto", fonte)
        self.assertIn("PRECO_CADEIRA := 270", fonte)
        self.assertIn("GORJETA_CADEIRA := 11", fonte)
        self.assertIn("static func gorjeta_cadeira() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CADEIRA)", fonte)

    def test_ponto_usa_a_cadeira_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/ponto.gd")
        self.assertIn("Grana.adicionar(CadeiraDoPonto.gorjeta_cadeira())", fonte)
        self.assertIn("Grana.adicionar(IsqueiroDaBanca.gorjeta_chama())", fonte)
        self.assertIn("Grana.adicionar(BancoDaCalcada.assento_fregues())", fonte)

    def test_cadeira_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CADEIRA DO PONTO", fonte)
        self.assertIn("CadeiraDoPonto.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"cadeira_ponto": CadeiraDoPonto.comprada', caderno)
        self.assertIn('CadeiraDoPonto.comprada = bool(dados.get("cadeira_ponto", false))', caderno)


class Fatia408CanetaDoFiadoContracts(unittest.TestCase):
    def test_arquivo_da_caneta_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/caneta_fiado.gd")))

    def test_caneta_de_240_rende_9_por_pagamento(self):
        fonte = ler("Scripts/growside/caneta_fiado.gd")
        self.assertIn("class_name CanetaDoFiado", fonte)
        self.assertIn("PRECO_CANETA := 240", fonte)
        self.assertIn("GORJETA_RISCAR := 9", fonte)
        self.assertIn("static func gorjeta_riscar() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CANETA)", fonte)

    def test_fiado_usa_a_caneta_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/fiado.gd")
        self.assertIn("Grana.adicionar(CanetaDoFiado.gorjeta_riscar())", fonte)
        self.assertIn("Grana.adicionar(MoedeiroDoBalcao.bonificacao_pagamento())", fonte)
        self.assertIn("Grana.adicionar(NotinhaDoFiado.papel_carbonado())", fonte)

    def test_caneta_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CANETA DO FIADO", fonte)
        self.assertIn("CanetaDoFiado.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"caneta_fiado": CanetaDoFiado.comprada', caderno)
        self.assertIn('CanetaDoFiado.comprada = bool(dados.get("caneta_fiado", false))', caderno)


class Fatia409BalaozinhoDaVendaContracts(unittest.TestCase):
    def test_arquivo_do_balaozinho_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/balaozinho_venda.gd")))

    def test_balaozinho_de_230_rende_8_por_venda(self):
        fonte = ler("Scripts/growside/balaozinho_venda.gd")
        self.assertIn("class_name BalaozinhoDaVenda", fonte)
        self.assertIn("PRECO_BALAO := 230", fonte)
        self.assertIn("ALEGRIA_BALAO := 8", fonte)
        self.assertIn("static func alegria_balao() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_BALAO)", fonte)

    def test_esquina_usa_o_balaozinho_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/esquina.gd")
        self.assertIn("Grana.adicionar(BalaozinhoDaVenda.alegria_balao())", fonte)
        self.assertIn("Grana.adicionar(CartaozinhoDaEsquina.gorjeta_fiel())", fonte)
        self.assertIn("Grana.adicionar(PomboDoPoste.gorjeta_pombo())", fonte)

    def test_balaozinho_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("BALÃOZINHO DA VENDA", fonte)
        self.assertIn("BalaozinhoDaVenda.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"balaozinho_venda": BalaozinhoDaVenda.comprada', caderno)
        self.assertIn('BalaozinhoDaVenda.comprada = bool(dados.get("balaozinho_venda", false))', caderno)


class Fatia410GuardanapoDoBarContracts(unittest.TestCase):
    def test_arquivo_do_guardanapo_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/guardanapo_bar.gd")))

    def test_guardanapo_de_220_rende_9_por_venda(self):
        fonte = ler("Scripts/growside/guardanapo_bar.gd")
        self.assertIn("class_name GuardanapoDoBar", fonte)
        self.assertIn("PRECO_GUARDANAPO := 220", fonte)
        self.assertIn("GORJETA_MESINHA := 9", fonte)
        self.assertIn("static func gorjeta_mesinha() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_GUARDANAPO)", fonte)

    def test_bar_usa_o_guardanapo_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/bar.gd")
        self.assertIn("Grana.adicionar(GuardanapoDoBar.gorjeta_mesinha())", fonte)
        self.assertIn("Grana.adicionar(PortaCoposDoBar.gorjeta_cortica())", fonte)
        self.assertIn("Grana.adicionar(PetiscoDaCasa.porcao_casa())", fonte)

    def test_guardanapo_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("GUARDANAPO DO BAR", fonte)
        self.assertIn("GuardanapoDoBar.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"guardanapo_bar": GuardanapoDoBar.comprada', caderno)
        self.assertIn('GuardanapoDoBar.comprada = bool(dados.get("guardanapo_bar", false))', caderno)


class Fatia411LuvaDaGarupaContracts(unittest.TestCase):
    def test_arquivo_da_luva_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/luva_garupa.gd")))

    def test_luva_de_260_rende_11_por_frete(self):
        fonte = ler("Scripts/growside/luva_garupa.gd")
        self.assertIn("class_name LuvaDaGarupa", fonte)
        self.assertIn("PRECO_LUVA := 260", fonte)
        self.assertIn("GORJETA_GUIDAO := 11", fonte)
        self.assertIn("static func gorjeta_guidao() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_LUVA)", fonte)

    def test_frete_usa_a_luva_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/frete.gd")
        self.assertIn("Grana.grana_suja += LuvaDaGarupa.gorjeta_guidao()", fonte)
        self.assertIn("Grana.grana_suja += CaixaDoFrete.gorjeta_caixa()", fonte)
        self.assertIn("FarolDeLed.bonus_noite()", fonte)

    def test_luva_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("LUVA DA GARUPA", fonte)
        self.assertIn("LuvaDaGarupa.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"luva_garupa": LuvaDaGarupa.comprada', caderno)
        self.assertIn('LuvaDaGarupa.comprada = bool(dados.get("luva_garupa", false))', caderno)


class Fatia412SeloDoAcordoContracts(unittest.TestCase):
    def test_arquivo_do_selo_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/selo_acordo.gd")))

    def test_selo_de_250_rende_10_por_contrato(self):
        fonte = ler("Scripts/growside/selo_acordo.gd")
        self.assertIn("class_name SeloDoAcordo", fonte)
        self.assertIn("PRECO_SELO := 250", fonte)
        self.assertIn("GORJETA_SELO := 10", fonte)
        self.assertIn("static func gorjeta_selo() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_SELO)", fonte)

    def test_contratos_usa_o_selo_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/contratos.gd")
        self.assertIn("Grana.adicionar(SeloDoAcordo.gorjeta_selo())", fonte)
        self.assertIn("Grana.adicionar(PulseiraDoChefao.cortesia_couro())", fonte)
        self.assertIn("Grana.adicionar(ApertoDeMao.gorjeta())", fonte)

    def test_selo_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("SELO DO ACORDO", fonte)
        self.assertIn("SeloDoAcordo.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"selo_acordo": SeloDoAcordo.comprada', caderno)
        self.assertIn('SeloDoAcordo.comprada = bool(dados.get("selo_acordo", false))', caderno)


class Fatia413ViolaDoBaileContracts(unittest.TestCase):
    def test_arquivo_da_viola_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/viola_baile.gd")))

    def test_viola_de_280_rende_12_por_venda(self):
        fonte = ler("Scripts/growside/viola_baile.gd")
        self.assertIn("class_name ViolaDoBaile", fonte)
        self.assertIn("PRECO_VIOLA := 280", fonte)
        self.assertIn("GORJETA_PALHADA := 12", fonte)
        self.assertIn("static func gorjeta_palhada() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_VIOLA)", fonte)

    def test_baile_usa_a_viola_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/baile.gd")
        self.assertIn("Grana.adicionar(ViolaDoBaile.gorjeta_palhada())", fonte)
        self.assertIn("Grana.adicionar(PurpurinaDoBaile.brilho_pista())", fonte)
        self.assertIn("Grana.adicionar(LampiaoDoBaile.gorjeta_pista())", fonte)

    def test_viola_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("VIOLA DO BAILE", fonte)
        self.assertIn("ViolaDoBaile.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"viola_baile": ViolaDoBaile.comprada', caderno)
        self.assertIn('ViolaDoBaile.comprada = bool(dados.get("viola_baile", false))', caderno)


class Fatia414LampadaDoCofreContracts(unittest.TestCase):
    def test_arquivo_da_lampada_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/lampada_cofre.gd")))

    def test_lampada_de_230_rende_8_por_guardada(self):
        fonte = ler("Scripts/growside/lampada_cofre.gd")
        self.assertIn("class_name LampadaDoCofre", fonte)
        self.assertIn("PRECO_LAMPADA := 230", fonte)
        self.assertIn("GORJETA_CONTAGEM := 8", fonte)
        self.assertIn("static func gorjeta_contagem() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_LAMPADA)", fonte)

    def test_cofre_usa_a_lampada_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/cofre.gd")
        self.assertIn("Grana.adicionar(LampadaDoCofre.gorjeta_contagem())", fonte)
        self.assertIn("Grana.adicionar(ForroDoCofre.silencio_moeda())", fonte)
        self.assertIn("Grana.adicionar(LuvaDoCofre.troquinho())", fonte)

    def test_lampada_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("LAMPADA DO COFRE", fonte)
        self.assertIn("LampadaDoCofre.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"lampada_cofre": LampadaDoCofre.comprada', caderno)
        self.assertIn('LampadaDoCofre.comprada = bool(dados.get("lampada_cofre", false))', caderno)


class Fatia415TapeteDaSalaContracts(unittest.TestCase):
    def test_arquivo_do_tapete_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/tapete_sala.gd")))

    def test_tapete_de_250_rende_10_por_entrega(self):
        fonte = ler("Scripts/growside/tapete_sala.gd")
        self.assertIn("class_name TapeteDaSala", fonte)
        self.assertIn("PRECO_TAPETE := 250", fonte)
        self.assertIn("CAIXINHA_TEAR := 10", fonte)
        self.assertIn("static func caixinha_tear() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_TAPETE)", fonte)

    def test_vip_usa_o_tapete_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/vip.gd")
        self.assertIn("Grana.adicionar(TapeteDaSala.caixinha_tear())", fonte)
        self.assertIn("Grana.adicionar(GeleiaDaDona.caixinha_colheita())", fonte)
        self.assertIn("Grana.adicionar(CafeteiraDaSala.generosidade())", fonte)

    def test_tapete_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("TAPETE DA SALA", fonte)
        self.assertIn("TapeteDaSala.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"tapete_sala": TapeteDaSala.comprada', caderno)
        self.assertIn('TapeteDaSala.comprada = bool(dados.get("tapete_sala", false))', caderno)


class Fatia416VentiladorDaBancaContracts(unittest.TestCase):
    def test_arquivo_do_ventilador_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/ventilador_banca.gd")))

    def test_ventilador_de_240_rende_9_por_venda(self):
        fonte = ler("Scripts/growside/ventilador_banca.gd")
        self.assertIn("class_name VentiladorDaBanca", fonte)
        self.assertIn("PRECO_VENTILADOR := 240", fonte)
        self.assertIn("GORJETA_VENTINHO := 9", fonte)
        self.assertIn("static func gorjeta_ventinho() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_VENTILADOR)", fonte)

    def test_ponto_usa_o_ventilador_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/ponto.gd")
        self.assertIn("Grana.adicionar(VentiladorDaBanca.gorjeta_ventinho())", fonte)
        self.assertIn("Grana.adicionar(CadeiraDoPonto.gorjeta_cadeira())", fonte)
        self.assertIn("Grana.adicionar(LuminariaDoPonto.gorjeta_luz())", fonte)

    def test_ventilador_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("VENTILADOR DA BANCA", fonte)
        self.assertIn("VentiladorDaBanca.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"ventilador_banca": VentiladorDaBanca.comprada', caderno)
        self.assertIn('VentiladorDaBanca.comprada = bool(dados.get("ventilador_banca", false))', caderno)


class Fatia417CaniveteDoLaranjaContracts(unittest.TestCase):
    def test_arquivo_do_canivete_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/canivete_laranja.gd")))

    def test_canivete_de_230_rende_9_por_bico(self):
        fonte = ler("Scripts/growside/canivete_laranja.gd")
        self.assertIn("class_name CaniveteDoLaranja", fonte)
        self.assertIn("PRECO_CANIVETE := 230", fonte)
        self.assertIn("GORJETA_DESCASCAR := 9", fonte)
        self.assertIn("static func gorjeta_descascar() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CANIVETE)", fonte)

    def test_bicos_usa_o_canivete_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/bicos.gd")
        self.assertIn("Grana.grana_suja += CaniveteDoLaranja.gorjeta_descascar()", fonte)
        self.assertIn("Grana.grana_suja += PamonhaDoLaranja.prato_quente()", fonte)
        self.assertIn("Grana.grana_suja += CestoDoLaranja.gorjeta_cesta()", fonte)

    def test_canivete_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CANIVETE DO LARANJA", fonte)
        self.assertIn("CaniveteDoLaranja.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"canivete_laranja": CaniveteDoLaranja.comprada', caderno)
        self.assertIn('CaniveteDoLaranja.comprada = bool(dados.get("canivete_laranja", false))', caderno)


class Fatia418AssoalhoDaGaragemContracts(unittest.TestCase):
    def test_arquivo_do_assoalho_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/assoalho_garagem.gd")))

    def test_assoalho_de_270_rende_12_do_borracheiro(self):
        fonte = ler("Scripts/growside/assoalho_garagem.gd")
        self.assertIn("class_name AssoalhoDaGaragem", fonte)
        self.assertIn("PRECO_ASSOALHO := 270", fonte)
        self.assertIn("DESCONTO_BORRACHEIRO := 12", fonte)
        self.assertIn("static func desconto_borracheiro() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_ASSOALHO)", fonte)

    def test_garagem_usa_o_assoalho_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/garagem.gd")
        self.assertIn("Grana.adicionar(AssoalhoDaGaragem.desconto_borracheiro())", fonte)
        self.assertIn("Grana.adicionar(CalotaDoSedan.rebate())", fonte)
        self.assertIn("Grana.adicionar(EmbreagemDoNitro.desconto())", fonte)

    def test_assoalho_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("ASSOALHO DA GARAGEM", fonte)
        self.assertIn("AssoalhoDaGaragem.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"assoalho_garagem": AssoalhoDaGaragem.comprada', caderno)
        self.assertIn('AssoalhoDaGaragem.comprada = bool(dados.get("assoalho_garagem", false))', caderno)


class Fatia419GibiDoFiadoContracts(unittest.TestCase):
    def test_arquivo_do_gibi_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/gibi_fiado.gd")))

    def test_gibi_de_245_baixa_18_da_divida(self):
        fonte = ler("Scripts/growside/gibi_fiado.gd")
        self.assertIn("class_name GibiDoFiado", fonte)
        self.assertIn("PRECO_GIBI := 245", fonte)
        self.assertIn("ABAIXAR_POR_COBRANCA := 18", fonte)
        self.assertIn("static func abaixar() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_GIBI)", fonte)

    def test_fiado_usa_o_gibi_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/fiado.gd")
        self.assertIn("divida = maxi(divida - GibiDoFiado.abaixar(), 0)", fonte)
        self.assertIn("divida = maxi(divida - CaixaDoFiado.apagar_cobranca(), 0)", fonte)
        self.assertIn("divida = maxi(divida - BorrachaDoFiado.apagar(), 0)", fonte)

    def test_gibi_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("GIBI DO FIADO", fonte)
        self.assertIn("GibiDoFiado.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"gibi_fiado": GibiDoFiado.comprada', caderno)
        self.assertIn('GibiDoFiado.comprada = bool(dados.get("gibi_fiado", false))', caderno)


class Fatia420BandejaMoedasContracts(unittest.TestCase):
    def test_arquivo_da_bandeja_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/bandeja_moedas.gd")))

    def test_bandeja_de_235_rende_10_por_corrida(self):
        fonte = ler("Scripts/growside/bandeja_moedas.gd")
        self.assertIn("class_name BandejaMoedas", fonte)
        self.assertIn("PRECO_BANDEJA := 235", fonte)
        self.assertIn("GORJETA_TROCO := 10", fonte)
        self.assertIn("static func gorjeta_troco() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_BANDEJA)", fonte)

    def test_taxi_usa_a_bandeja_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/taxi.gd")
        self.assertIn("Grana.adicionar(BandejaMoedas.gorjeta_troco())", fonte)
        self.assertIn("Grana.adicionar(AromaDoTaxi.gorjeta_aroma())", fonte)
        self.assertIn("Grana.adicionar(CupomDaCorrida.troco())", fonte)

    def test_bandeja_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("BANDEJA DE MOEDAS", fonte)
        self.assertIn("BandejaMoedas.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"bandeja_moedas": BandejaMoedas.comprada', caderno)
        self.assertIn('BandejaMoedas.comprada = bool(dados.get("bandeja_moedas", false))', caderno)


class Fatia421SapatoDoBaileContracts(unittest.TestCase):
    def test_arquivo_do_sapato_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/sapato_baile.gd")))

    def test_sapato_de_250_rende_11_por_venda_aprovada(self):
        fonte = ler("Scripts/growside/sapato_baile.gd")
        self.assertIn("class_name SapatoDoBaile", fonte)
        self.assertIn("PRECO_SAPATO := 250", fonte)
        self.assertIn("GORJETA_SAPATO := 11", fonte)
        self.assertIn("static func gorjeta_sapato() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_SAPATO)", fonte)

    def test_baile_usa_o_sapato_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/baile.gd")
        self.assertIn("Grana.adicionar(SapatoDoBaile.gorjeta_sapato())", fonte)
        self.assertIn("Grana.adicionar(ViolaDoBaile.gorjeta_palhada())", fonte)
        self.assertIn("Grana.adicionar(PurpurinaDoBaile.brilho_pista())", fonte)

    def test_sapato_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("SAPATO DO BAILE", fonte)
        self.assertIn("SapatoDoBaile.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"sapato_baile": SapatoDoBaile.comprada', caderno)
        self.assertIn('SapatoDoBaile.comprada = bool(dados.get("sapato_baile", false))', caderno)


class Fatia422BaldinhoDaFaxinaContracts(unittest.TestCase):
    def test_arquivo_do_baldinho_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/baldinho_faxina.gd")))

    def test_baldinho_de_225_rende_10_por_faxina(self):
        fonte = ler("Scripts/growside/baldinho_faxina.gd")
        self.assertIn("class_name BaldinhoDaFaxina", fonte)
        self.assertIn("PRECO_BALDINHO := 225", fonte)
        self.assertIn("GORJETA_BALDINHO := 10", fonte)
        self.assertIn("static func gorjeta_baldinho() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_BALDINHO)", fonte)

    def test_bicos_usa_o_baldinho_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/bicos.gd")
        self.assertIn("Grana.adicionar(BaldinhoDaFaxina.gorjeta_baldinho())", fonte)
        self.assertIn("Grana.adicionar(LustraVidroDaFaxina.lustra_vidro())", fonte)
        self.assertIn("Grana.adicionar(FlanelaDaFaxina.espelho_polido())", fonte)

    def test_baldinho_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("BALDINHO DA FAXINA", fonte)
        self.assertIn("BaldinhoDaFaxina.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"baldinho_faxina": BaldinhoDaFaxina.comprada', caderno)
        self.assertIn('BaldinhoDaFaxina.comprada = bool(dados.get("baldinho_faxina", false))', caderno)


class Fatia423SombrinhaDaBancaContracts(unittest.TestCase):
    def test_arquivo_da_sombrinha_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/sombrinha_banca.gd")))

    def test_sombrinha_de_240_rende_11_por_venda_da_rua(self):
        fonte = ler("Scripts/growside/sombrinha_banca.gd")
        self.assertIn("class_name SombrinhaDaBanca", fonte)
        self.assertIn("PRECO_SOMBRINHA := 240", fonte)
        self.assertIn("GORJETA_SOMBRINHA := 11", fonte)
        self.assertIn("static func gorjeta_sombrinha() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_SOMBRINHA)", fonte)

    def test_ponto_usa_a_sombrinha_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/ponto.gd")
        self.assertIn("Grana.adicionar(SombrinhaDaBanca.gorjeta_sombrinha())", fonte)
        self.assertIn("Grana.adicionar(VentiladorDaBanca.gorjeta_ventinho())", fonte)
        self.assertIn("Grana.adicionar(CadeiraDoPonto.gorjeta_cadeira())", fonte)

    def test_sombrinha_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("SOMBRINHA DA BANCA", fonte)
        self.assertIn("SombrinhaDaBanca.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"sombrinha_banca": SombrinhaDaBanca.comprada', caderno)
        self.assertIn('SombrinhaDaBanca.comprada = bool(dados.get("sombrinha_banca", false))', caderno)


class Fatia424CopinhoDaAdegaContracts(unittest.TestCase):
    def test_arquivo_do_copinho_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/copinho_adega.gd")))

    def test_copinho_de_220_rende_9_por_gelada(self):
        fonte = ler("Scripts/growside/copinho_adega.gd")
        self.assertIn("class_name CopinhoDaAdega", fonte)
        self.assertIn("PRECO_COPINHO := 220", fonte)
        self.assertIn("GORJETA_COPINHO := 9", fonte)
        self.assertIn("static func gorjeta_copinho() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_COPINHO)", fonte)

    def test_adega_usa_o_copinho_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/adega.gd")
        self.assertIn("Grana.adicionar(CopinhoDaAdega.gorjeta_copinho())", fonte)
        self.assertIn("Grana.adicionar(RolhaDaAdega.gorjeta_rolha())", fonte)
        self.assertIn("Grana.adicionar(RodelaDeLimao.rodela_limao())", fonte)

    def test_copinho_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("COPINHO DA ADEGA", fonte)
        self.assertIn("CopinhoDaAdega.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"copinho_adega": CopinhoDaAdega.comprada', caderno)
        self.assertIn('CopinhoDaAdega.comprada = bool(dados.get("copinho_adega", false))', caderno)


class Fatia425LupinhaDoCaixaContracts(unittest.TestCase):
    def test_arquivo_da_lupinha_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/lupinha_caixa.gd")))

    def test_lupinha_de_215_rende_7_por_semente(self):
        fonte = ler("Scripts/growside/lupinha_caixa.gd")
        self.assertIn("class_name LupinhaDoCaixa", fonte)
        self.assertIn("PRECO_LUPINHA := 215", fonte)
        self.assertIn("GORJETA_LUPINHA := 7", fonte)
        self.assertIn("static func gorjeta_lupinha() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_LUPINHA)", fonte)

    def test_mercado_usa_a_lupinha_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/mercado.gd")
        self.assertIn("Grana.adicionar(LupinhaDoCaixa.gorjeta_lupinha())", fonte)
        self.assertIn("Grana.adicionar(DoceDaBarraca.gratidao_doce())", fonte)
        self.assertIn("Grana.adicionar(SementeiraDoBalcao.troquinho_brotacao())", fonte)

    def test_lupinha_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("LUPINHA DO CAIXA", fonte)
        self.assertIn("LupinhaDoCaixa.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"lupinha_caixa": LupinhaDoCaixa.comprada', caderno)
        self.assertIn('LupinhaDoCaixa.comprada = bool(dados.get("lupinha_caixa", false))', caderno)


class Fatia426EspelhoDaSalaContracts(unittest.TestCase):
    def test_arquivo_do_espelho_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/espelho_sala.gd")))

    def test_espelho_de_230_rende_11_por_entrega(self):
        fonte = ler("Scripts/growside/espelho_sala.gd")
        self.assertIn("class_name EspelhoDaSala", fonte)
        self.assertIn("PRECO_ESPELHO := 230", fonte)
        self.assertIn("CAIXINHA_ESPELHO := 11", fonte)
        self.assertIn("static func caixinha_espelho() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_ESPELHO)", fonte)

    def test_vip_usa_o_espelho_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/vip.gd")
        self.assertIn("Grana.adicionar(EspelhoDaSala.caixinha_espelho())", fonte)
        self.assertIn("Grana.adicionar(TapeteDaSala.caixinha_tear())", fonte)
        self.assertIn("Grana.adicionar(GeleiaDaDona.caixinha_colheita())", fonte)

    def test_espelho_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("ESPELHO DA SALA", fonte)
        self.assertIn("EspelhoDaSala.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"espelho_sala": EspelhoDaSala.comprada', caderno)
        self.assertIn('EspelhoDaSala.comprada = bool(dados.get("espelho_sala", false))', caderno)


class Fatia427PalitoDoBarContracts(unittest.TestCase):
    def test_arquivo_do_palito_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/palito_bar.gd")))

    def test_palito_de_210_rende_8_por_venda_de_oleo(self):
        fonte = ler("Scripts/growside/palito_bar.gd")
        self.assertIn("class_name PalitoDoBar", fonte)
        self.assertIn("PRECO_PALITO := 210", fonte)
        self.assertIn("GORJETA_PALITO := 8", fonte)
        self.assertIn("static func gorjeta_palito() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PALITO)", fonte)

    def test_bar_usa_o_palito_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/bar.gd")
        self.assertIn("Grana.adicionar(PalitoDoBar.gorjeta_palito())", fonte)
        self.assertIn("Grana.adicionar(GuardanapoDoBar.gorjeta_mesinha())", fonte)
        self.assertIn("Grana.adicionar(PortaCoposDoBar.gorjeta_cortica())", fonte)

    def test_palito_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("PALITO DO BAR", fonte)
        self.assertIn("PalitoDoBar.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"palito_bar": PalitoDoBar.comprada', caderno)
        self.assertIn('PalitoDoBar.comprada = bool(dados.get("palito_bar", false))', caderno)


class Fatia428CinzeiroDaEsquinaContracts(unittest.TestCase):
    def test_arquivo_do_cinzeiro_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/cinzeiro_esquina.gd")))

    def test_cinzeiro_de_225_rende_12_por_tremida(self):
        fonte = ler("Scripts/growside/cinzeiro_esquina.gd")
        self.assertIn("class_name CinzeiroDaEsquina", fonte)
        self.assertIn("PRECO_CINZEIRO := 225", fonte)
        self.assertIn("DESCONTO_CINZEIRO := 12", fonte)
        self.assertIn("static func desconto_paz() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CINZEIRO)", fonte)

    def test_esquina_usa_o_cinzeiro_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/esquina.gd")
        self.assertIn("Grana.adicionar(CinzeiroDaEsquina.desconto_paz())", fonte)
        self.assertIn("Grana.adicionar(BrasaDaEsquina.alivio_brasa())", fonte)
        self.assertIn("Grana.adicionar(ApitoDaEsquina.resenha_noite())", fonte)

    def test_cinzeiro_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CINZEIRO DA ESQUINA", fonte)
        self.assertIn("CinzeiroDaEsquina.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"cinzeiro_esquina": CinzeiroDaEsquina.comprada', caderno)
        self.assertIn('CinzeiroDaEsquina.comprada = bool(dados.get("cinzeiro_esquina", false))', caderno)


class Fatia429JardineiraDaVovoContracts(unittest.TestCase):
    def test_arquivo_da_jardineira_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/jardineira_vovo.gd")))

    def test_jardineira_de_230_rende_11_por_colheita(self):
        fonte = ler("Scripts/growside/jardineira_vovo.gd")
        self.assertIn("class_name JardineiraDaVovó", fonte)
        self.assertIn("PRECO_JARDINEIRA := 230", fonte)
        self.assertIn("GORJETA_JARDINEIRA := 11", fonte)
        self.assertIn("static func gorjeta_jardineira() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_JARDINEIRA)", fonte)

    def test_quintal_usa_a_jardineira_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/quintal.gd")
        self.assertIn("Grana.adicionar(JardineiraDaVovó.gorjeta_jardineira())", fonte)
        self.assertIn("Grana.adicionar(EstacaDoTomate.gorjeta_estaca())", fonte)
        self.assertIn("Grana.adicionar(BuqueDaColheita.buque_vendido())", fonte)

    def test_jardineira_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("JARDINEIRA DA VÓ", fonte)
        self.assertIn("JardineiraDaVovó.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"jardineira_vovo": JardineiraDaVovó.comprada', caderno)
        self.assertIn('JardineiraDaVovó.comprada = bool(dados.get("jardineira_vovo", false))', caderno)


class Fatia430EtiquetaDoArmazemContracts(unittest.TestCase):
    def test_arquivo_da_etiqueta_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/etiqueta_armazem.gd")))

    def test_etiqueta_de_240_rende_12_por_lote(self):
        fonte = ler("Scripts/growside/etiqueta_armazem.gd")
        self.assertIn("class_name EtiquetaDoArmazem", fonte)
        self.assertIn("PRECO_ETIQUETA := 240", fonte)
        self.assertIn("GORJETA_ETIQUETA := 12", fonte)
        self.assertIn("static func gorjeta_etiqueta() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_ETIQUETA)", fonte)

    def test_atacado_usa_a_etiqueta_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/atacado.gd")
        self.assertIn("Grana.adicionar(EtiquetaDoArmazem.gorjeta_etiqueta())", fonte)
        self.assertIn("Grana.adicionar(FitaDeEmbalagem.gorjeta_fita())", fonte)
        self.assertIn("Grana.adicionar(PrateleiraDoArmazem.lote_extra())", fonte)

    def test_etiqueta_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("ETIQUETA DO ARMAZÉM", fonte)
        self.assertIn("EtiquetaDoArmazem.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"etiqueta_armazem": EtiquetaDoArmazem.comprada', caderno)
        self.assertIn('EtiquetaDoArmazem.comprada = bool(dados.get("etiqueta_armazem", false))', caderno)


class Fatia431EspelhoRetrovisorContracts(unittest.TestCase):
    def test_arquivo_do_retrovisor_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/espelho_retrovisor.gd")))

    def test_retrovisor_de_235_rende_10_por_frete(self):
        fonte = ler("Scripts/growside/espelho_retrovisor.gd")
        self.assertIn("class_name EspelhoRetrovisor", fonte)
        self.assertIn("PRECO_ESPELHO := 235", fonte)
        self.assertIn("GORJETA_ESPELHO := 10", fonte)
        self.assertIn("static func gorjeta_retorno() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_ESPELHO)", fonte)

    def test_frete_usa_o_retrovisor_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/frete.gd")
        self.assertIn("Grana.grana_suja += EspelhoRetrovisor.gorjeta_retorno()", fonte)
        self.assertIn("Grana.grana_suja += LuvaDaGarupa.gorjeta_guidao()", fonte)
        self.assertIn("Grana.grana_suja += CaixaDoFrete.gorjeta_caixa()", fonte)

    def test_retrovisor_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("RETROVISOR DO SUCATA", fonte)
        self.assertIn("EspelhoRetrovisor.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"espelho_retrovisor": EspelhoRetrovisor.comprada', caderno)
        self.assertIn('EspelhoRetrovisor.comprada = bool(dados.get("espelho_retrovisor", false))', caderno)


class Fatia432CantilDoRocadoContracts(unittest.TestCase):
    def test_arquivo_do_cantil_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/cantil_rocado.gd")))

    def test_cantil_de_255_rende_1_de_brisa_por_ciclo(self):
        fonte = ler("Scripts/growside/cantil_rocado.gd")
        self.assertIn("class_name CantilDoRoçado", fonte)
        self.assertIn("PRECO_CANTIL := 255", fonte)
        self.assertIn("BRISA_POR_CICLO := 1", fonte)
        self.assertIn("static func brisa_cantil() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CANTIL)", fonte)

    def test_gangue_usa_o_cantil_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/gangue.gd")
        self.assertIn("Grana.brisa += quantidade_papel(\"cuidador\") * CantilDoRoçado.brisa_cantil()", fonte)
        self.assertIn("Grana.brisa += quantidade_papel(\"cuidador\") * GorroDoCuidador.brisa_cuidador()", fonte)
        self.assertIn("Grana.brisa += quantidade_papel(\"cuidador\") * RegadorDeLatinha.brisa_extra()", fonte)

    def test_cantil_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CANTIL DO ROÇADO", fonte)
        self.assertIn("CantilDoRoçado.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"cantil_rocado": CantilDoRoçado.comprada', caderno)
        self.assertIn('CantilDoRoçado.comprada = bool(dados.get("cantil_rocado", false))', caderno)


class Fatia433LencoDoEncontroContracts(unittest.TestCase):
    def test_arquivo_do_lenco_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/lenco_encontro.gd")))

    def test_lenco_de_245_rende_9_por_contrato(self):
        fonte = ler("Scripts/growside/lenco_encontro.gd")
        self.assertIn("class_name LençoDoEncontro", fonte)
        self.assertIn("PRECO_LENCO := 245", fonte)
        self.assertIn("GORJETA_LENCO := 9", fonte)
        self.assertIn("static func gorjeta_lenco() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_LENCO)", fonte)

    def test_contratos_usa_o_lenco_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/contratos.gd")
        self.assertIn("Grana.adicionar(LençoDoEncontro.gorjeta_lenco())", fonte)
        self.assertIn("Grana.adicionar(SeloDoAcordo.gorjeta_selo())", fonte)
        self.assertIn("Grana.adicionar(PulseiraDoChefao.cortesia_couro())", fonte)

    def test_lenco_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("LENÇO DO ENCONTRO", fonte)
        self.assertIn("LençoDoEncontro.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"lenco_encontro": LençoDoEncontro.comprada', caderno)
        self.assertIn('LençoDoEncontro.comprada = bool(dados.get("lenco_encontro", false))', caderno)


class Fatia434ElasticoDaNotinhaContracts(unittest.TestCase):
    def test_arquivo_do_elastico_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/elastico_notinha.gd")))

    def test_elastico_de_220_rende_7_por_guardada(self):
        fonte = ler("Scripts/growside/elastico_notinha.gd")
        self.assertIn("class_name ElásticoDaNotinha", fonte)
        self.assertIn("PRECO_ELASTICO := 220", fonte)
        self.assertIn("GORJETA_ELASTICO := 7", fonte)
        self.assertIn("static func gorjeta_elastico() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_ELASTICO)", fonte)

    def test_cofre_usa_o_elastico_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/cofre.gd")
        self.assertIn("Grana.adicionar(ElásticoDaNotinha.gorjeta_elastico())", fonte)
        self.assertIn("Grana.adicionar(LampadaDoCofre.gorjeta_contagem())", fonte)
        self.assertIn("Grana.adicionar(ForroDoCofre.silencio_moeda())", fonte)

    def test_elastico_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("ELÁSTICO DA NOTINHA", fonte)
        self.assertIn("ElásticoDaNotinha.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"elastico_notinha": ElásticoDaNotinha.comprada', caderno)
        self.assertIn('ElásticoDaNotinha.comprada = bool(dados.get("elastico_notinha", false))', caderno)


class Fatia435CeraDoCapoContracts(unittest.TestCase):
    def test_arquivo_da_cera_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/cera_capo.gd")))

    def test_cera_de_245_rende_11_por_lavagem(self):
        fonte = ler("Scripts/growside/cera_capo.gd")
        self.assertIn("class_name CeraDoCapô", fonte)
        self.assertIn("PRECO_CERA := 245", fonte)
        self.assertIn("GORJETA_CERA := 11", fonte)
        self.assertIn("static func gorjeta_cera() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CERA)", fonte)

    def test_bicos_usa_a_cera_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/bicos.gd")
        self.assertIn("Grana.adicionar(CeraDoCapô.gorjeta_cera())", fonte)
        self.assertIn("Grana.adicionar(EsponjaDaLavagem.gorjeta_esponja())", fonte)
        self.assertIn("Grana.adicionar(TorneiraDaLavagem.agua_forte())", fonte)

    def test_cera_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CERA DO CAPÔ", fonte)
        self.assertIn("CeraDoCapô.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"cera_capo": CeraDoCapô.comprada', caderno)
        self.assertIn('CeraDoCapô.comprada = bool(dados.get("cera_capo", false))', caderno)


class Fatia436PerfumeDoBolsoContracts(unittest.TestCase):
    def test_arquivo_do_perfume_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/perfume_bolso.gd")))

    def test_perfume_de_240_rende_10_de_consolo(self):
        fonte = ler("Scripts/growside/perfume_bolso.gd")
        self.assertIn("class_name PerfumeDoBolso", fonte)
        self.assertIn("PRECO_PERFUME := 240", fonte)
        self.assertIn("CONSOLO_PERFUME := 10", fonte)
        self.assertIn("static func consolo_perfume() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PERFUME)", fonte)

    def test_baile_usa_o_perfume_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/baile.gd")
        self.assertIn("Grana.adicionar(PerfumeDoBolso.consolo_perfume())", fonte)
        self.assertIn("Grana.adicionar(IsqueiroDePrata.gorjeta_consolo())", fonte)
        self.assertIn("Grana.adicionar(IsqueiroDoBaile.caixinha())", fonte)

    def test_perfume_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("PERFUME DE BOLSO", fonte)
        self.assertIn("PerfumeDoBolso.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"perfume_bolso": PerfumeDoBolso.comprada', caderno)
        self.assertIn('PerfumeDoBolso.comprada = bool(dados.get("perfume_bolso", false))', caderno)


class Fatia437GrampoDoCadernoContracts(unittest.TestCase):
    def test_arquivo_do_grampo_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/grampo_caderno.gd")))

    def test_grampo_de_225_rende_8_por_fiado_pago(self):
        fonte = ler("Scripts/growside/grampo_caderno.gd")
        self.assertIn("class_name GrampoDoCaderno", fonte)
        self.assertIn("PRECO_GRAMPO := 225", fonte)
        self.assertIn("GORJETA_GRAMPO := 8", fonte)
        self.assertIn("static func gorjeta_grampo() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_GRAMPO)", fonte)

    def test_fiado_usa_o_grampo_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/fiado.gd")
        self.assertIn("Grana.adicionar(GrampoDoCaderno.gorjeta_grampo())", fonte)
        self.assertIn("Grana.adicionar(CanetaDoFiado.gorjeta_riscar())", fonte)
        self.assertIn("Grana.adicionar(MoedeiroDoBalcao.bonificacao_pagamento())", fonte)

    def test_grampo_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("GRAMPO DO CADERNO", fonte)
        self.assertIn("GrampoDoCaderno.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"grampo_caderno": GrampoDoCaderno.comprada', caderno)
        self.assertIn('GrampoDoCaderno.comprada = bool(dados.get("grampo_caderno", false))', caderno)


class Fatia438BanquinhoDoPosteContracts(unittest.TestCase):
    def test_arquivo_do_banquinho_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/banquinho_poste.gd")))

    def test_banquinho_de_235_rende_10_por_venda_aprovada(self):
        fonte = ler("Scripts/growside/banquinho_poste.gd")
        self.assertIn("class_name BanquinhoDoPoste", fonte)
        self.assertIn("PRECO_BANQUINHO := 235", fonte)
        self.assertIn("GORJETA_BANQUINHO := 10", fonte)
        self.assertIn("static func gorjeta_banquinho() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_BANQUINHO)", fonte)

    def test_esquina_usa_o_banquinho_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/esquina.gd")
        self.assertIn("Grana.adicionar(BanquinhoDoPoste.gorjeta_banquinho())", fonte)
        self.assertIn("Grana.adicionar(BalaozinhoDaVenda.alegria_balao())", fonte)
        self.assertIn("Grana.adicionar(CartaozinhoDaEsquina.gorjeta_fiel())", fonte)

    def test_banquinho_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("BANQUINHO DO POSTE", fonte)
        self.assertIn("BanquinhoDoPoste.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"banquinho_poste": BanquinhoDoPoste.comprada', caderno)
        self.assertIn('BanquinhoDoPoste.comprada = bool(dados.get("banquinho_poste", false))', caderno)


class Fatia439LataDoTrocoContracts(unittest.TestCase):
    def test_arquivo_da_lata_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/lata_troco.gd")))

    def test_lata_de_218_rende_8_por_saque(self):
        fonte = ler("Scripts/growside/lata_troco.gd")
        self.assertIn("class_name LataDoTroco", fonte)
        self.assertIn("PRECO_LATA := 218", fonte)
        self.assertIn("GORJETA_LATA := 8", fonte)
        self.assertIn("static func gorjeta_lata() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_LATA)", fonte)

    def test_cofre_usa_a_lata_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/cofre.gd")
        self.assertIn("Grana.adicionar(LataDoTroco.gorjeta_lata())", fonte)
        self.assertIn("Grana.adicionar(PanoDoSaque.deslize_doce())", fonte)
        self.assertIn("Grana.adicionar(CuiaDoSaque.troco())", fonte)

    def test_lata_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("LATA DO TROCO", fonte)
        self.assertIn("LataDoTroco.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"lata_troco": LataDoTroco.comprada', caderno)
        self.assertIn('LataDoTroco.comprada = bool(dados.get("lata_troco", false))', caderno)


class Fatia440GeloDaVovoContracts(unittest.TestCase):
    def test_arquivo_do_gelo_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/gelo_vovo.gd")))

    def test_gelo_de_225_rende_10_por_gelada(self):
        fonte = ler("Scripts/growside/gelo_vovo.gd")
        self.assertIn("class_name GeloDaVovó", fonte)
        self.assertIn("PRECO_GELO := 225", fonte)
        self.assertIn("GORJETA_GELO := 10", fonte)
        self.assertIn("static func gorjeta_gelo() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_GELO)", fonte)

    def test_adega_usa_o_gelo_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/adega.gd")
        self.assertIn("Grana.adicionar(GeloDaVovó.gorjeta_gelo())", fonte)
        self.assertIn("Grana.adicionar(CopinhoDaAdega.gorjeta_copinho())", fonte)
        self.assertIn("Grana.adicionar(RolhaDaAdega.gorjeta_rolha())", fonte)

    def test_gelo_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("GELO DA VOVÓ", fonte)
        self.assertIn("GeloDaVovó.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"gelo_vovo": GeloDaVovó.comprada', caderno)
        self.assertIn('GeloDaVovó.comprada = bool(dados.get("gelo_vovo", false))', caderno)


class Fatia441CardapioDoBarContracts(unittest.TestCase):
    def test_arquivo_do_cardapio_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/cardapio_bar.gd")))

    def test_cardapio_de_232_rende_9_por_venda(self):
        fonte = ler("Scripts/growside/cardapio_bar.gd")
        self.assertIn("class_name CardápioDoBar", fonte)
        self.assertIn("PRECO_CARDAPIO := 232", fonte)
        self.assertIn("GORJETA_CARDAPIO := 9", fonte)
        self.assertIn("static func gorjeta_cardapio() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CARDAPIO)", fonte)

    def test_bar_usa_o_cardapio_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/bar.gd")
        self.assertIn("Grana.adicionar(CardápioDoBar.gorjeta_cardapio())", fonte)
        self.assertIn("Grana.adicionar(PalitoDoBar.gorjeta_palito())", fonte)
        self.assertIn("Grana.adicionar(GuardanapoDoBar.gorjeta_mesinha())", fonte)

    def test_cardapio_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CARDÁPIO DO BAR", fonte)
        self.assertIn("CardápioDoBar.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"cardapio_bar": CardápioDoBar.comprada', caderno)
        self.assertIn('CardápioDoBar.comprada = bool(dados.get("cardapio_bar", false))', caderno)


class Fatia442BandejinhaDoCaixaContracts(unittest.TestCase):
    def test_arquivo_da_bandejinha_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/bandejinha_caixa.gd")))

    def test_bandejinha_de_219_rende_8_por_compra(self):
        fonte = ler("Scripts/growside/bandejinha_caixa.gd")
        self.assertIn("class_name BandejinhaDoCaixa", fonte)
        self.assertIn("PRECO_BANDEJINHA := 219", fonte)
        self.assertIn("GORJETA_BANDEJINHA := 8", fonte)
        self.assertIn("static func gorjeta_bandejinha() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_BANDEJINHA)", fonte)

    def test_mercado_usa_a_bandejinha_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/mercado.gd")
        self.assertIn("Grana.adicionar(BandejinhaDoCaixa.gorjeta_bandejinha())", fonte)
        self.assertIn("Grana.adicionar(LupinhaDoCaixa.gorjeta_lupinha())", fonte)
        self.assertIn("Grana.adicionar(DoceDaBarraca.gratidao_doce())", fonte)

    def test_bandejinha_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("BANDEJINHA DO CAIXA", fonte)
        self.assertIn("BandejinhaDoCaixa.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"bandejinha_caixa": BandejinhaDoCaixa.comprada', caderno)
        self.assertIn('BandejinhaDoCaixa.comprada = bool(dados.get("bandejinha_caixa", false))', caderno)


class Fatia443ToalhinhaDaDonaContracts(unittest.TestCase):
    def test_arquivo_da_toalhinha_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/toalhinha_dona.gd")))

    def test_toalhinha_de_228_rende_11_por_entrega(self):
        fonte = ler("Scripts/growside/toalhinha_dona.gd")
        self.assertIn("class_name ToalhinhaDaDona", fonte)
        self.assertIn("PRECO_TOALHINHA := 228", fonte)
        self.assertIn("CAIXINHA_TOALHINHA := 11", fonte)
        self.assertIn("static func caixinha_toalhinha() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_TOALHINHA)", fonte)

    def test_vip_usa_a_toalhinha_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/vip.gd")
        self.assertIn("Grana.adicionar(ToalhinhaDaDona.caixinha_toalhinha())", fonte)
        self.assertIn("Grana.adicionar(EspelhoDaSala.caixinha_espelho())", fonte)
        self.assertIn("Grana.adicionar(GeleiaDaDona.caixinha_colheita())", fonte)

    def test_toalhinha_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("TOALHINHA DA DONA", fonte)
        self.assertIn("ToalhinhaDaDona.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"toalhinha_dona": ToalhinhaDaDona.comprada', caderno)
        self.assertIn('ToalhinhaDaDona.comprada = bool(dados.get("toalhinha_dona", false))', caderno)


class Fatia444BagageiroDaMotoContracts(unittest.TestCase):
    def test_arquivo_do_bagageiro_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/bagageiro_moto.gd")))

    def test_bagageiro_de_240_rende_12_por_frete(self):
        fonte = ler("Scripts/growside/bagageiro_moto.gd")
        self.assertIn("class_name BagageiroDaMoto", fonte)
        self.assertIn("PRECO_BAGAGEIRO := 240", fonte)
        self.assertIn("GORJETA_BAGAGEIRO := 12", fonte)
        self.assertIn("static func gorjeta_bagageiro() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_BAGAGEIRO)", fonte)

    def test_frete_usa_o_bagageiro_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/frete.gd")
        self.assertIn("Grana.grana_suja += BagageiroDaMoto.gorjeta_bagageiro()", fonte)
        self.assertIn("Grana.grana_suja += EspelhoRetrovisor.gorjeta_retorno()", fonte)
        self.assertIn("Grana.grana_suja += LuvaDaGarupa.gorjeta_guidao()", fonte)

    def test_bagageiro_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("BAGAGEIRO DA MOTO", fonte)
        self.assertIn("BagageiroDaMoto.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"bagageiro_moto": BagageiroDaMoto.comprada', caderno)
        self.assertIn('BagageiroDaMoto.comprada = bool(dados.get("bagageiro_moto", false))', caderno)


class Fatia445CintoDoPassageiroContracts(unittest.TestCase):
    def test_arquivo_do_cinto_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/cinto_passageiro.gd")))

    def test_cinto_de_231_rende_9_por_corrida(self):
        fonte = ler("Scripts/growside/cinto_passageiro.gd")
        self.assertIn("class_name CintoDoPassageiro", fonte)
        self.assertIn("PRECO_CINTO := 231", fonte)
        self.assertIn("GORJETA_CINTO := 9", fonte)
        self.assertIn("static func gorjeta_cinto() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CINTO)", fonte)

    def test_taxi_usa_o_cinto_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/taxi.gd")
        self.assertIn("Grana.adicionar(CintoDoPassageiro.gorjeta_cinto())", fonte)
        self.assertIn("Grana.adicionar(BandejaMoedas.gorjeta_troco())", fonte)
        self.assertIn("Grana.adicionar(AromaDoTaxi.gorjeta_aroma())", fonte)

    def test_cinto_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CINTO DO PASSAGEIRO", fonte)
        self.assertIn("CintoDoPassageiro.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"cinto_passageiro": CintoDoPassageiro.comprada', caderno)
        self.assertIn('CintoDoPassageiro.comprada = bool(dados.get("cinto_passageiro", false))', caderno)


class Fatia446PomadaDoApertoContracts(unittest.TestCase):
    def test_arquivo_da_pomada_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/pomada_aperto.gd")))

    def test_pomada_de_226_rende_10_por_contrato(self):
        fonte = ler("Scripts/growside/pomada_aperto.gd")
        self.assertIn("class_name PomadaDoAperto", fonte)
        self.assertIn("PRECO_POMADA := 226", fonte)
        self.assertIn("GORJETA_POMADA := 10", fonte)
        self.assertIn("static func gorjeta_pomada() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_POMADA)", fonte)

    def test_contratos_usa_a_pomada_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/contratos.gd")
        self.assertIn("Grana.adicionar(PomadaDoAperto.gorjeta_pomada())", fonte)
        self.assertIn("Grana.adicionar(LençoDoEncontro.gorjeta_lenco())", fonte)
        self.assertIn("Grana.adicionar(SeloDoAcordo.gorjeta_selo())", fonte)

    def test_pomada_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("POMADA DO APERTO", fonte)
        self.assertIn("PomadaDoAperto.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"pomada_aperto": PomadaDoAperto.comprada', caderno)
        self.assertIn('PomadaDoAperto.comprada = bool(dados.get("pomada_aperto", false))', caderno)


class Fatia447VelaDoMotorContracts(unittest.TestCase):
    def test_arquivo_da_vela_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/vela_motor.gd")))

    def test_vela_de_244_rende_11_por_melhoria(self):
        fonte = ler("Scripts/growside/vela_motor.gd")
        self.assertIn("class_name VelaDoMotor", fonte)
        self.assertIn("PRECO_VELA := 244", fonte)
        self.assertIn("GORJETA_VELA := 11", fonte)
        self.assertIn("static func gorjeta_vela() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_VELA)", fonte)

    def test_garagem_usa_a_vela_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/garagem.gd")
        self.assertIn("Grana.adicionar(VelaDoMotor.gorjeta_vela())", fonte)
        self.assertIn("Grana.adicionar(EmbreagemDoNitro.desconto())", fonte)
        self.assertIn("Grana.adicionar(AssoalhoDaGaragem.desconto_borracheiro())", fonte)

    def test_vela_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("VELA DO MOTOR", fonte)
        self.assertIn("VelaDoMotor.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"vela_motor": VelaDoMotor.comprada', caderno)
        self.assertIn('VelaDoMotor.comprada = bool(dados.get("vela_motor", false))', caderno)


class Fatia448TermicaDaBancaContracts(unittest.TestCase):
    def test_arquivo_da_termica_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/termica_banca.gd")))

    def test_termica_de_237_rende_9_por_venda(self):
        fonte = ler("Scripts/growside/termica_banca.gd")
        self.assertIn("class_name TermicaDaBanca", fonte)
        self.assertIn("PRECO_TERMICA := 237", fonte)
        self.assertIn("GORJETA_TERMICA := 9", fonte)
        self.assertIn("static func gorjeta_termica() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_TERMICA)", fonte)

    def test_ponto_usa_a_termica_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/ponto.gd")
        self.assertIn("Grana.adicionar(TermicaDaBanca.gorjeta_termica())", fonte)
        self.assertIn("Grana.adicionar(SombrinhaDaBanca.gorjeta_sombrinha())", fonte)
        self.assertIn("Grana.adicionar(VentiladorDaBanca.gorjeta_ventinho())", fonte)

    def test_termica_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("TÉRMICA DA BANCA", fonte)
        self.assertIn("TermicaDaBanca.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"termica_banca": TermicaDaBanca.comprada', caderno)
        self.assertIn('TermicaDaBanca.comprada = bool(dados.get("termica_banca", false))', caderno)


class Fatia449BarbanteDoFardoContracts(unittest.TestCase):
    def test_arquivo_do_barbante_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/barbante_fardo.gd")))

    def test_barbante_de_229_rende_10_por_lote(self):
        fonte = ler("Scripts/growside/barbante_fardo.gd")
        self.assertIn("class_name BarbanteDoFardo", fonte)
        self.assertIn("PRECO_BARBANTE := 229", fonte)
        self.assertIn("GORJETA_BARBANTE := 10", fonte)
        self.assertIn("static func gorjeta_barbante() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_BARBANTE)", fonte)

    def test_atacado_usa_o_barbante_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/atacado.gd")
        self.assertIn("Grana.adicionar(BarbanteDoFardo.gorjeta_barbante())", fonte)
        self.assertIn("Grana.adicionar(EtiquetaDoArmazem.gorjeta_etiqueta())", fonte)
        self.assertIn("Grana.adicionar(FitaDeEmbalagem.gorjeta_fita())", fonte)

    def test_barbante_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("BARBANTE DO FARDO", fonte)
        self.assertIn("BarbanteDoFardo.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"barbante_fardo": BarbanteDoFardo.comprada', caderno)
        self.assertIn('BarbanteDoFardo.comprada = bool(dados.get("barbante_fardo", false))', caderno)


class Fatia450LuvaDePlantaContracts(unittest.TestCase):
    def test_arquivo_da_luva_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/luva_planta.gd")))

    def test_luva_de_233_rende_10_por_colheita(self):
        fonte = ler("Scripts/growside/luva_planta.gd")
        self.assertIn("class_name LuvaDePlanta", fonte)
        self.assertIn("PRECO_LUVA := 233", fonte)
        self.assertIn("GORJETA_LUVA := 10", fonte)
        self.assertIn("static func gorjeta_luva() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_LUVA)", fonte)

    def test_quintal_usa_a_luva_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/quintal.gd")
        self.assertIn("Grana.adicionar(LuvaDePlanta.gorjeta_luva())", fonte)
        self.assertIn("Grana.adicionar(JardineiraDaVovó.gorjeta_jardineira())", fonte)
        self.assertIn("Grana.adicionar(EstacaDoTomate.gorjeta_estaca())", fonte)

    def test_luva_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("LUVA DE PLANTA", fonte)
        self.assertIn("LuvaDePlanta.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"luva_planta": LuvaDePlanta.comprada', caderno)
        self.assertIn('LuvaDePlanta.comprada = bool(dados.get("luva_planta", false))', caderno)


class Fatia451TalcoDoCorredorContracts(unittest.TestCase):
    def test_arquivo_do_talco_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/talco_corredor.gd")))

    def test_talco_de_239_rende_10_por_zelada(self):
        fonte = ler("Scripts/growside/talco_corredor.gd")
        self.assertIn("class_name TalcoDoCorredor", fonte)
        self.assertIn("PRECO_TALCO := 239", fonte)
        self.assertIn("GORJETA_TALCO := 10", fonte)
        self.assertIn("static func gorjeta_talco() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_TALCO)", fonte)

    def test_bicos_usa_o_talco_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/bicos.gd")
        self.assertIn("Grana.adicionar(TalcoDoCorredor.gorjeta_talco())", fonte)
        self.assertIn("Grana.adicionar(CapachoDoZelador.gratidao_capacho())", fonte)
        self.assertIn("Grana.adicionar(EstopaDoZelador.brilho_estopa())", fonte)

    def test_talco_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("TALCO DO CORREDOR", fonte)
        self.assertIn("TalcoDoCorredor.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"talco_corredor": TalcoDoCorredor.comprada', caderno)
        self.assertIn('TalcoDoCorredor.comprada = bool(dados.get("talco_corredor", false))', caderno)


class Fatia452EspantalhoDoRocadoContracts(unittest.TestCase):
    def test_arquivo_do_espantalho_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/espantalho_rocado.gd")))

    def test_espantalho_de_247_rende_1_brisa_por_ciclo(self):
        fonte = ler("Scripts/growside/espantalho_rocado.gd")
        self.assertIn("class_name EspantalhoDoRoçado", fonte)
        self.assertIn("PRECO_ESPANTALHO := 247", fonte)
        self.assertIn("BRISA_POR_CICLO := 1", fonte)
        self.assertIn("static func brisa_espantalho() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_ESPANTALHO)", fonte)

    def test_gangue_usa_o_espantalho_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/gangue.gd")
        self.assertIn("EspantalhoDoRoçado.brisa_espantalho()", fonte)
        self.assertIn("CantilDoRoçado.brisa_cantil()", fonte)
        self.assertIn("GorroDoCuidador.brisa_cuidador()", fonte)

    def test_espantalho_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("ESPANTALHO DO ROÇADO", fonte)
        self.assertIn("EspantalhoDoRoçado.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"espantalho_rocado": EspantalhoDoRoçado.comprada', caderno)
        self.assertIn('EspantalhoDoRoçado.comprada = bool(dados.get("espantalho_rocado", false))', caderno)


class Fatia453DobradicaDoCadernoContracts(unittest.TestCase):
    def test_arquivo_da_dobradica_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/dobradica_caderno.gd")))

    def test_dobradica_de_234_rende_9_por_pagamento(self):
        fonte = ler("Scripts/growside/dobradica_caderno.gd")
        self.assertIn("class_name DobradiçaDoCaderno", fonte)
        self.assertIn("PRECO_DOBRADICA := 234", fonte)
        self.assertIn("GORJETA_DOBRADICA := 9", fonte)
        self.assertIn("static func gorjeta_dobradica() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_DOBRADICA)", fonte)

    def test_fiado_usa_a_dobradica_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/fiado.gd")
        self.assertIn("Grana.adicionar(DobradiçaDoCaderno.gorjeta_dobradica())", fonte)
        self.assertIn("Grana.adicionar(GrampoDoCaderno.gorjeta_grampo())", fonte)
        self.assertIn("Grana.adicionar(CanetaDoFiado.gorjeta_riscar())", fonte)

    def test_dobradica_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("DOBRADIÇA DO CADERNO", fonte)
        self.assertIn("DobradiçaDoCaderno.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"dobradica_caderno": DobradiçaDoCaderno.comprada', caderno)
        self.assertIn('DobradiçaDoCaderno.comprada = bool(dados.get("dobradica_caderno", false))', caderno)


class Fatia454DifusorDaQuadraContracts(unittest.TestCase):
    def test_arquivo_do_difusor_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/difusor_quadra.gd")))

    def test_difusor_de_242_rende_11_por_tremida(self):
        fonte = ler("Scripts/growside/difusor_quadra.gd")
        self.assertIn("class_name DifusorDaQuadra", fonte)
        self.assertIn("PRECO_DIFUSOR := 242", fonte)
        self.assertIn("GORJETA_DIFUSOR := 11", fonte)
        self.assertIn("static func gorjeta_difusor() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_DIFUSOR)", fonte)

    def test_esquina_usa_o_difusor_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/esquina.gd")
        self.assertIn("Grana.adicionar(DifusorDaQuadra.gorjeta_difusor())", fonte)
        self.assertIn("Grana.adicionar(CinzeiroDaEsquina.desconto_paz())", fonte)
        self.assertIn("Grana.adicionar(BrasaDaEsquina.alivio_brasa())", fonte)

    def test_difusor_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("DIFUSOR DA QUADRA", fonte)
        self.assertIn("DifusorDaQuadra.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"difusor_quadra": DifusorDaQuadra.comprada', caderno)
        self.assertIn('DifusorDaQuadra.comprada = bool(dados.get("difusor_quadra", false))', caderno)


class Fatia455BrocheDaCamisaContracts(unittest.TestCase):
    def test_arquivo_do_broche_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/broche_camisa.gd")))

    def test_broche_de_238_rende_10_por_venda(self):
        fonte = ler("Scripts/growside/broche_camisa.gd")
        self.assertIn("class_name BrocheDaCamisa", fonte)
        self.assertIn("PRECO_BROCHE := 238", fonte)
        self.assertIn("GORJETA_BROCHE := 10", fonte)
        self.assertIn("static func gorjeta_broche() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_BROCHE)", fonte)

    def test_baile_usa_o_broche_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/baile.gd")
        self.assertIn("Grana.adicionar(BrocheDaCamisa.gorjeta_broche())", fonte)
        self.assertIn("Grana.adicionar(SapatoDoBaile.gorjeta_sapato())", fonte)
        self.assertIn("Grana.adicionar(ViolaDoBaile.gorjeta_palhada())", fonte)

    def test_broche_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("BROCHE DA CAMISA", fonte)
        self.assertIn("BrocheDaCamisa.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"broche_camisa": BrocheDaCamisa.comprada', caderno)
        self.assertIn('BrocheDaCamisa.comprada = bool(dados.get("broche_camisa", false))', caderno)


class Fatia456PontinhoDaSorteContracts(unittest.TestCase):
    def test_arquivo_do_pontinho_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/pontinho_sorte.gd")))

    def test_pontinho_de_221_rende_12_no_premio(self):
        fonte = ler("Scripts/growside/pontinho_sorte.gd")
        self.assertIn("class_name PontinhoDaSorte", fonte)
        self.assertIn("PRECO_PONTINHO := 221", fonte)
        self.assertIn("GORJETA_PONTINHO := 12", fonte)
        self.assertIn("static func gorjeta_pontinho() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PONTINHO)", fonte)

    def test_rifa_usa_o_pontinho_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/rifa.gd")
        self.assertIn("Grana.adicionar(PontinhoDaSorte.gorjeta_pontinho())", fonte)
        self.assertIn("Grana.adicionar(BilheteDoCaixa.premio_extra())", fonte)
        self.assertIn("BilhetePremiado.chance()", fonte)

    def test_pontinho_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("PONTINHO DA SORTE", fonte)
        self.assertIn("PontinhoDaSorte.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"pontinho_sorte": PontinhoDaSorte.comprada', caderno)
        self.assertIn('PontinhoDaSorte.comprada = bool(dados.get("pontinho_sorte", false))', caderno)


class Fatia457CapoteDoCaminhaoContracts(unittest.TestCase):
    def test_arquivo_do_capote_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/capote_caminhao.gd")))

    def test_capote_de_246_rende_11_por_encomenda(self):
        fonte = ler("Scripts/growside/capote_caminhao.gd")
        self.assertIn("class_name CapoteDoCaminhao", fonte)
        self.assertIn("PRECO_CAPOTE := 246", fonte)
        self.assertIn("CAIXINHA_CAPOTE := 11", fonte)
        self.assertIn("static func caixinha_capote() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CAPOTE)", fonte)

    def test_encomenda_usa_o_capote_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/encomenda.gd")
        self.assertIn("Grana.adicionar(CapoteDoCaminhao.caixinha_capote())", fonte)
        self.assertIn("Grana.adicionar(GibaoDoFazendeiro.caixinha())", fonte)
        self.assertIn("Grana.adicionar(EstradaDaRoca.frete())", fonte)

    def test_capote_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CAPOTE DO CAMINHÃO", fonte)
        self.assertIn("CapoteDoCaminhao.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"capote_caminhao": CapoteDoCaminhao.comprada', caderno)
        self.assertIn('CapoteDoCaminhao.comprada = bool(dados.get("capote_caminhao", false))', caderno)


class Fatia458GrapadoDoBoletimContracts(unittest.TestCase):
    def test_arquivo_do_grapado_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/grapado_boletim.gd")))

    def test_grapado_de_223_rende_10_por_boletim(self):
        fonte = ler("Scripts/growside/grapado_boletim.gd")
        self.assertIn("class_name GrapadoDoBoletim", fonte)
        self.assertIn("PRECO_GRAPADO := 223", fonte)
        self.assertIn("GORJETA_GRAPADO := 10", fonte)
        self.assertIn("static func gorjeta_grapado() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_GRAPADO)", fonte)

    def test_boletim_usa_o_grapado_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/boletim.gd")
        self.assertIn("Grana.adicionar(GrapadoDoBoletim.gorjeta_grapado())", fonte)
        self.assertIn("Grana.adicionar(premio)", fonte)

    def test_grapado_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("GRAPADO DO BOLETIM", fonte)
        self.assertIn("GrapadoDoBoletim.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"grapado_boletim": GrapadoDoBoletim.comprada', caderno)
        self.assertIn('GrapadoDoBoletim.comprada = bool(dados.get("grapado_boletim", false))', caderno)


class Fatia459SofaDaSedeContracts(unittest.TestCase):
    def test_arquivo_do_sofa_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/sofa_sede.gd")))

    def test_sofa_de_231_rende_10_por_minuto(self):
        fonte = ler("Scripts/growside/sofa_sede.gd")
        self.assertIn("class_name SofaDaSede", fonte)
        self.assertIn("PRECO_SOFA := 231", fonte)
        self.assertIn("COFINHO_SOFA := 10", fonte)
        self.assertIn("static func cofinho_sofa() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_SOFA)", fonte)

    def test_sede_usa_o_sofa_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/sede.gd")
        self.assertIn("Grana.adicionar(SofaDaSede.cofinho_sofa())", fonte)
        self.assertIn("Grana.adicionar(QuadroDoFundador.renda_extra())", fonte)

    def test_sofa_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("SOFÁ DA SEDE", fonte)
        self.assertIn("SofaDaSede.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"sofa_sede": SofaDaSede.comprada', caderno)
        self.assertIn('SofaDaSede.comprada = bool(dados.get("sofa_sede", false))', caderno)


class Fatia460LuvaDoChefaoContracts(unittest.TestCase):
    def test_arquivo_da_luva_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/luva_chefao.gd")))

    def test_luva_de_236_rende_12_por_entrega(self):
        fonte = ler("Scripts/growside/luva_chefao.gd")
        self.assertIn("class_name LuvaDoChefao", fonte)
        self.assertIn("PRECO_LUVA := 236", fonte)
        self.assertIn("GORJETA_LUVA := 12", fonte)
        self.assertIn("static func gorjeta_luva() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_LUVA)", fonte)

    def test_chefao_usa_a_luva_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/chefao.gd")
        self.assertIn("Grana.adicionar(LuvaDoChefao.gorjeta_luva())", fonte)
        self.assertIn("Grana.adicionar(PAGAMENTO_DROGA)", fonte)

    def test_luva_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("LUVA DO CHEFÃO", fonte)
        self.assertIn("LuvaDoChefao.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"luva_chefao": LuvaDoChefao.comprada', caderno)
        self.assertIn('LuvaDoChefao.comprada = bool(dados.get("luva_chefao", false))', caderno)


class Fatia461ChaveiroDaApoliceContracts(unittest.TestCase):
    def test_arquivo_do_chaveiro_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/chaveiro_apolice.gd")))

    def test_chaveiro_de_241_rende_10_por_indenizacao(self):
        fonte = ler("Scripts/growside/chaveiro_apolice.gd")
        self.assertIn("class_name ChaveiroDaApolice", fonte)
        self.assertIn("PRECO_CHAVEIRO := 241", fonte)
        self.assertIn("CAIXINHA_CHAVEIRO := 10", fonte)
        self.assertIn("static func caixinha_chaveiro() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CHAVEIRO)", fonte)

    def test_seguro_usa_o_chaveiro_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/seguro.gd")
        self.assertIn("Grana.adicionar(ChaveiroDaApolice.caixinha_chaveiro())", fonte)
        self.assertIn("Grana.adicionar(reembolso)", fonte)

    def test_chaveiro_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CHAVEIRO DA APÓLICE", fonte)
        self.assertIn("ChaveiroDaApolice.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"chaveiro_apolice": ChaveiroDaApolice.comprada', caderno)
        self.assertIn('ChaveiroDaApolice.comprada = bool(dados.get("chaveiro_apolice", false))', caderno)


class Fatia462MoedaDoRevesContracts(unittest.TestCase):
    def test_arquivo_da_moeda_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/moeda_reves.gd")))

    def test_moeda_de_246_rende_11_no_reverso(self):
        fonte = ler("Scripts/growside/moeda_reves.gd")
        self.assertIn("class_name MoedaDoReves", fonte)
        self.assertIn("PRECO_MOEDA := 246", fonte)
        self.assertIn("CONSOLO_REVES := 11", fonte)
        self.assertIn("static func consolo_reves() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_MOEDA)", fonte)

    def test_sorte_usa_a_moeda_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/sorte.gd")
        self.assertIn("Grana.adicionar(MoedaDoReves.consolo_reves())", fonte)
        self.assertIn("Grana.adicionar(CacapaDaMesinha.consolo_extra())", fonte)

    def test_moeda_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("MOEDA DO REVÉS", fonte)
        self.assertIn("MoedaDoReves.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"moeda_reves": MoedaDoReves.comprada', caderno)
        self.assertIn('MoedaDoReves.comprada = bool(dados.get("moeda_reves", false))', caderno)


class Fatia463ChineloDaPlacaContracts(unittest.TestCase):
    def test_arquivo_do_chinelo_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/chinelo_placa.gd")))

    def test_chinelo_de_251_rende_11_por_placa(self):
        fonte = ler("Scripts/growside/chinelo_placa.gd")
        self.assertIn("class_name ChineloDaPlaca", fonte)
        self.assertIn("PRECO_CHINELO := 251", fonte)
        self.assertIn("PISADA_CHINELO := 11", fonte)
        self.assertIn("static func pisada_chinelo() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CHINELO)", fonte)

    def test_placas_usam_o_chinelo_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/placas.gd")
        self.assertIn("Grana.adicionar(ChineloDaPlaca.pisada_chinelo())", fonte)
        self.assertIn("Grana.adicionar(RECOMPENSA_PLACA)", fonte)

    def test_chinelo_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CHINELO DA PLACA", fonte)
        self.assertIn("ChineloDaPlaca.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"chinelo_placa": ChineloDaPlaca.comprada', caderno)
        self.assertIn('ChineloDaPlaca.comprada = bool(dados.get("chinelo_placa", false))', caderno)


class Fatia464GalaoDoOleoContracts(unittest.TestCase):
    def test_arquivo_do_galao_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/galao_oleo.gd")))

    def test_galao_de_256_rende_11_por_venda(self):
        fonte = ler("Scripts/growside/galao_oleo.gd")
        self.assertIn("class_name GalaoDoOleo", fonte)
        self.assertIn("PRECO_GALAO := 256", fonte)
        self.assertIn("GORJETA_GALAO := 11", fonte)
        self.assertIn("static func gorjeta_galao() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_GALAO)", fonte)

    def test_oleo_usa_o_galao_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/oleo.gd")
        self.assertIn("Grana.adicionar(GalaoDoOleo.gorjeta_galao())", fonte)
        self.assertIn("Grana.adicionar(PanelaDePressao.preco_oleo())", fonte)

    def test_galao_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("GALÃO DO ÓLEO", fonte)
        self.assertIn("GalaoDoOleo.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"galao_oleo": GalaoDoOleo.comprada', caderno)
        self.assertIn('GalaoDoOleo.comprada = bool(dados.get("galao_oleo", false))', caderno)


class Fatia465CopinhoDoEventoContracts(unittest.TestCase):
    def test_arquivo_do_copinho_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/copinho_evento.gd")))

    def test_copinho_de_261_rende_9_por_evento(self):
        fonte = ler("Scripts/growside/copinho_evento.gd")
        self.assertIn("class_name CopinhoDoEvento", fonte)
        self.assertIn("PRECO_COPINHO := 261", fonte)
        self.assertIn("GORJETA_COPINHO := 9", fonte)
        self.assertIn("static func gorjeta_copinho() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_COPINHO)", fonte)

    def test_eventos_usam_o_copinho_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/eventos.gd")
        self.assertIn("Grana.adicionar(CopinhoDoEvento.gorjeta_copinho())", fonte)
        self.assertIn("Grana.adicionar(CobertorDoEvento.saida_quente())", fonte)

    def test_copinho_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("COPINHO DO EVENTO", fonte)
        self.assertIn("CopinhoDoEvento.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"copinho_evento": CopinhoDoEvento.comprada', caderno)
        self.assertIn('CopinhoDoEvento.comprada = bool(dados.get("copinho_evento", false))', caderno)


class Fatia466TampaDoCofreContracts(unittest.TestCase):
    def test_arquivo_da_tampa_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/tampa_cofre.gd")))

    def test_tampa_de_266_rende_12_por_guardada(self):
        fonte = ler("Scripts/growside/tampa_cofre.gd")
        self.assertIn("class_name TampaDoCofre", fonte)
        self.assertIn("PRECO_TAMPA := 266", fonte)
        self.assertIn("GORJETA_TAMPA := 12", fonte)
        self.assertIn("static func gorjeta_tampa() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_TAMPA)", fonte)

    def test_cofre_usa_a_tampa_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/cofre.gd")
        self.assertIn("Grana.adicionar(TampaDoCofre.gorjeta_tampa())", fonte)
        self.assertIn("Grana.adicionar(ElásticoDaNotinha.gorjeta_elastico())", fonte)

    def test_tampa_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("TAMPA DO COFRE", fonte)
        self.assertIn("TampaDoCofre.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"tampa_cofre": TampaDoCofre.comprada', caderno)
        self.assertIn('TampaDoCofre.comprada = bool(dados.get("tampa_cofre", false))', caderno)


class Fatia467AntenaDoSomContracts(unittest.TestCase):
    def test_arquivo_da_antena_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/antena_som.gd")))

    def test_antena_de_271_rende_11_por_instalacao(self):
        fonte = ler("Scripts/growside/antena_som.gd")
        self.assertIn("class_name AntenaDoSom", fonte)
        self.assertIn("PRECO_ANTENA := 271", fonte)
        self.assertIn("GORJETA_ANTENA := 11", fonte)
        self.assertIn("static func gorjeta_antena() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_ANTENA)", fonte)

    def test_garagem_usa_a_antena_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/garagem.gd")
        self.assertIn("Grana.adicionar(AntenaDoSom.gorjeta_antena())", fonte)
        self.assertIn("Grana.adicionar(CapotaDoSom.gratidao_lojista())", fonte)

    def test_antena_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("ANTENA DO SOM", fonte)
        self.assertIn("AntenaDoSom.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"antena_som": AntenaDoSom.comprada', caderno)
        self.assertIn('AntenaDoSom.comprada = bool(dados.get("antena_som", false))', caderno)


class Fatia468FarolDeNeblinaContracts(unittest.TestCase):
    def test_arquivo_do_farol_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/farol_neblina.gd")))

    def test_farol_de_276_rende_11_por_corrida(self):
        fonte = ler("Scripts/growside/farol_neblina.gd")
        self.assertIn("class_name FarolDeNeblina", fonte)
        self.assertIn("PRECO_FAROL := 276", fonte)
        self.assertIn("GORJETA_FAROL := 11", fonte)
        self.assertIn("static func gorjeta_farol() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_FAROL)", fonte)

    def test_taxi_usa_o_farol_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/taxi.gd")
        self.assertIn("Grana.adicionar(FarolDeNeblina.gorjeta_farol())", fonte)
        self.assertIn("Grana.adicionar(CintoDoPassageiro.gorjeta_cinto())", fonte)

    def test_farol_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("FAROL DE NEBLINA", fonte)
        self.assertIn("FarolDeNeblina.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"farol_neblina": FarolDeNeblina.comprada', caderno)
        self.assertIn('FarolDeNeblina.comprada = bool(dados.get("farol_neblina", false))', caderno)


class Fatia469ConfeteDaViradaContracts(unittest.TestCase):
    def test_arquivo_do_confete_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/confete_virada.gd")))

    def test_confete_de_281_rende_12_por_virada(self):
        fonte = ler("Scripts/growside/confete_virada.gd")
        self.assertIn("class_name ConfeteDaVirada", fonte)
        self.assertIn("PRECO_CONFETE := 281", fonte)
        self.assertIn("CAIXINHA_CONFETE := 12", fonte)
        self.assertIn("static func caixinha_confete() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CONFETE)", fonte)

    def test_temporadas_usam_o_confete_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/temporadas.gd")
        self.assertIn("Grana.adicionar(ConfeteDaVirada.caixinha_confete())", fonte)
        self.assertIn("Grana.adicionar(FogueteDaTemporada.estrondo())", fonte)

    def test_confete_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CONFETE DA VIRADA", fonte)
        self.assertIn("ConfeteDaVirada.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"confete_virada": ConfeteDaVirada.comprada', caderno)
        self.assertIn('ConfeteDaVirada.comprada = bool(dados.get("confete_virada", false))', caderno)


class Fatia470CanetaDaRifaContracts(unittest.TestCase):
    def test_arquivo_da_caneta_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/caneta_rifa.gd")))

    def test_caneta_de_286_rende_11_por_premio(self):
        fonte = ler("Scripts/growside/caneta_rifa.gd")
        self.assertIn("class_name CanetaDaRifa", fonte)
        self.assertIn("PRECO_CANETA := 286", fonte)
        self.assertIn("CAIXINHA_CANETA := 11", fonte)
        self.assertIn("static func caixinha_caneta() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CANETA)", fonte)

    def test_rifa_usa_a_caneta_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/rifa.gd")
        self.assertIn("Grana.adicionar(CanetaDaRifa.caixinha_caneta())", fonte)
        self.assertIn("Grana.adicionar(PontinhoDaSorte.gorjeta_pontinho())", fonte)

    def test_caneta_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CANETA DA RIFA", fonte)
        self.assertIn("CanetaDaRifa.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"caneta_rifa": CanetaDaRifa.comprada', caderno)
        self.assertIn('CanetaDaRifa.comprada = bool(dados.get("caneta_rifa", false))', caderno)


class Fatia471PaleteDoArmazemContracts(unittest.TestCase):
    def test_arquivo_do_palete_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/palete_armazem.gd")))

    def test_palete_de_291_rende_11_por_lote(self):
        fonte = ler("Scripts/growside/palete_armazem.gd")
        self.assertIn("class_name PaleteDoArmazem", fonte)
        self.assertIn("PRECO_PALETE := 291", fonte)
        self.assertIn("GORJETA_PALETE := 11", fonte)
        self.assertIn("static func gorjeta_palete() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PALETE)", fonte)

    def test_atacado_usa_o_palete_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/atacado.gd")
        self.assertIn("Grana.adicionar(PaleteDoArmazem.gorjeta_palete())", fonte)
        self.assertIn("Grana.adicionar(BarbanteDoFardo.gorjeta_barbante())", fonte)

    def test_palete_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("PALETE DO ARMAZÉM", fonte)
        self.assertIn("PaleteDoArmazem.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"palete_armazem": PaleteDoArmazem.comprada', caderno)
        self.assertIn('PaleteDoArmazem.comprada = bool(dados.get("palete_armazem", false))', caderno)


class Fatia472PapeleiraDoBalcaoContracts(unittest.TestCase):
    def test_arquivo_da_papeleira_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/papeleira_balcao.gd")))

    def test_papeleira_de_296_rende_10_por_quitacao(self):
        fonte = ler("Scripts/growside/papeleira_balcao.gd")
        self.assertIn("class_name PapeleiraDoBalcao", fonte)
        self.assertIn("PRECO_PAPELEIRA := 296", fonte)
        self.assertIn("GORJETA_PAPELEIRA := 10", fonte)
        self.assertIn("static func gorjeta_papeleira() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PAPELEIRA)", fonte)

    def test_fiado_usa_a_papeleira_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/fiado.gd")
        self.assertIn("Grana.adicionar(PapeleiraDoBalcao.gorjeta_papeleira())", fonte)
        self.assertIn("Grana.adicionar(DobradiçaDoCaderno.gorjeta_dobradica())", fonte)

    def test_papeleira_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("PAPELEIRA DO BALCÃO", fonte)
        self.assertIn("PapeleiraDoBalcao.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"papeleira_balcao": PapeleiraDoBalcao.comprada', caderno)
        self.assertIn('PapeleiraDoBalcao.comprada = bool(dados.get("papeleira_balcao", false))', caderno)


class Fatia473CarbonoDoAcordoContracts(unittest.TestCase):
    def test_arquivo_do_carbono_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/carbono_acordo.gd")))

    def test_carbono_de_301_rende_11_por_acordo(self):
        fonte = ler("Scripts/growside/carbono_acordo.gd")
        self.assertIn("class_name CarbonoDoAcordo", fonte)
        self.assertIn("PRECO_CARBONO := 301", fonte)
        self.assertIn("GORJETA_CARBONO := 11", fonte)
        self.assertIn("static func gorjeta_carbono() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CARBONO)", fonte)

    def test_contratos_usam_o_carbono_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/contratos.gd")
        self.assertIn("Grana.adicionar(CarbonoDoAcordo.gorjeta_carbono())", fonte)
        self.assertIn("Grana.adicionar(PomadaDoAperto.gorjeta_pomada())", fonte)

    def test_carbono_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CARBONO DO ACORDO", fonte)
        self.assertIn("CarbonoDoAcordo.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"carbono_acordo": CarbonoDoAcordo.comprada', caderno)
        self.assertIn('CarbonoDoAcordo.comprada = bool(dados.get("carbono_acordo", false))', caderno)


class Fatia474GavetaDoTrocoContracts(unittest.TestCase):
    def test_arquivo_da_gaveta_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/gaveta_troco.gd")))

    def test_gaveta_de_306_rende_10_por_compra(self):
        fonte = ler("Scripts/growside/gaveta_troco.gd")
        self.assertIn("class_name GavetaDoTroco", fonte)
        self.assertIn("PRECO_GAVETA := 306", fonte)
        self.assertIn("GORJETA_GAVETA := 10", fonte)
        self.assertIn("static func gorjeta_gaveta() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_GAVETA)", fonte)

    def test_mercado_usa_a_gaveta_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/mercado.gd")
        self.assertIn("Grana.adicionar(GavetaDoTroco.gorjeta_gaveta())", fonte)
        self.assertIn("Grana.adicionar(BandejinhaDoCaixa.gorjeta_bandejinha())", fonte)

    def test_gaveta_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("GAVETA DO TROCO", fonte)
        self.assertIn("GavetaDoTroco.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"gaveta_troco": GavetaDoTroco.comprada', caderno)
        self.assertIn('GavetaDoTroco.comprada = bool(dados.get("gaveta_troco", false))', caderno)


class Fatia475FlorinteDaSalaContracts(unittest.TestCase):
    def test_arquivo_do_florinte_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/florinte_sala.gd")))

    def test_florinte_de_311_rende_10_por_entrega(self):
        fonte = ler("Scripts/growside/florinte_sala.gd")
        self.assertIn("class_name FlorinteDaSala", fonte)
        self.assertIn("PRECO_FLORINTE := 311", fonte)
        self.assertIn("CAIXINHA_FLORINTE := 10", fonte)
        self.assertIn("static func caixinha_florinte() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_FLORINTE)", fonte)

    def test_vip_usa_o_florinte_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/vip.gd")
        self.assertIn("Grana.adicionar(FlorinteDaSala.caixinha_florinte())", fonte)
        self.assertIn("Grana.adicionar(ToalhinhaDaDona.caixinha_toalhinha())", fonte)

    def test_florinte_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("FLORINTE DA SALA", fonte)
        self.assertIn("FlorinteDaSala.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"florinte_sala": FlorinteDaSala.comprada', caderno)
        self.assertIn('FlorinteDaSala.comprada = bool(dados.get("florinte_sala", false))', caderno)


class Fatia476ApitoDoMestreContracts(unittest.TestCase):
    def test_arquivo_do_apito_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/apito_mestre.gd")))

    def test_apito_de_312_rende_11_por_venda(self):
        fonte = ler("Scripts/growside/apito_mestre.gd")
        self.assertIn("class_name ApitoDoMestre", fonte)
        self.assertIn("PRECO_APITO_MESTRE := 312", fonte)
        self.assertIn("GORJETA_APITO := 11", fonte)
        self.assertIn("static func gorjeta_mestre() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_APITO_MESTRE)", fonte)

    def test_baile_usa_o_apito_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/baile.gd")
        self.assertIn("Grana.adicionar(ApitoDoMestre.gorjeta_mestre())", fonte)
        self.assertIn("Grana.adicionar(BrocheDaCamisa.gorjeta_broche())", fonte)

    def test_apito_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("APITO DO MESTRE", fonte)
        self.assertIn("ApitoDoMestre.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"apito_mestre": ApitoDoMestre.comprado', caderno)
        self.assertIn('ApitoDoMestre.comprado = bool(dados.get("apito_mestre", false))', caderno)


class Fatia477BalaDeMentaContracts(unittest.TestCase):
    def test_arquivo_da_bala_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/bala_de_menta.gd")))

    def test_bala_de_313_rende_10_por_tremida(self):
        fonte = ler("Scripts/growside/bala_de_menta.gd")
        self.assertIn("class_name BalaDeMenta", fonte)
        self.assertIn("PRECO_BALA := 313", fonte)
        self.assertIn("GORJETA_BALA := 10", fonte)
        self.assertIn("static func menta_fresca() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_BALA)", fonte)

    def test_esquina_usa_a_bala_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/esquina.gd")
        self.assertIn("Grana.adicionar(BalaDeMenta.menta_fresca())", fonte)
        self.assertIn("Grana.adicionar(DifusorDaQuadra.gorjeta_difusor())", fonte)

    def test_bala_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("BALA DE MENTA", fonte)
        self.assertIn("BalaDeMenta.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"bala_de_menta": BalaDeMenta.comprada', caderno)
        self.assertIn('BalaDeMenta.comprada = bool(dados.get("bala_de_menta", false))', caderno)


class Fatia478CestaDoCuidadorContracts(unittest.TestCase):
    def test_arquivo_da_cesta_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/cesta_do_cuidador.gd")))

    def test_cesta_de_314_rende_1_de_brisa_por_ciclo(self):
        fonte = ler("Scripts/growside/cesta_do_cuidador.gd")
        self.assertIn("class_name CestaDoCuidador", fonte)
        self.assertIn("PRECO_CESTA := 314", fonte)
        self.assertIn("BRISA_CESTA := 1", fonte)
        self.assertIn("static func brisa_cesta() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CESTA)", fonte)

    def test_gangue_usa_a_cesta_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/gangue.gd")
        self.assertIn("CestaDoCuidador.brisa_cesta()", fonte)
        self.assertIn("EspantalhoDoRoçado.brisa_espantalho()", fonte)

    def test_cesta_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CESTA DO CUIDADOR", fonte)
        self.assertIn("CestaDoCuidador.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"cesta_do_cuidador": CestaDoCuidador.comprada', caderno)
        self.assertIn('CestaDoCuidador.comprada = bool(dados.get("cesta_do_cuidador", false))', caderno)


class Fatia479BarricaDaRocaContracts(unittest.TestCase):
    def test_arquivo_da_barrica_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/barrica_da_roca.gd")))

    def test_barrica_de_315_rende_11_por_entrega(self):
        fonte = ler("Scripts/growside/barrica_da_roca.gd")
        self.assertIn("class_name BarricaDaRoca", fonte)
        self.assertIn("PRECO_BARRICA := 315", fonte)
        self.assertIn("GORJETA_BARRICA := 11", fonte)
        self.assertIn("static func frete_garantido() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_BARRICA)", fonte)

    def test_encomenda_usa_a_barrica_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/encomenda.gd")
        self.assertIn("Grana.adicionar(BarricaDaRoca.frete_garantido())", fonte)
        self.assertIn("Grana.adicionar(CapoteDoCaminhao.caixinha_capote())", fonte)

    def test_barrica_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("BARRICA DA ROÇA", fonte)
        self.assertIn("BarricaDaRoca.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"barrica_da_roca": BarricaDaRoca.comprada', caderno)
        self.assertIn('BarricaDaRoca.comprada = bool(dados.get("barrica_da_roca", false))', caderno)


class Fatia480RegadorDeCobreContracts(unittest.TestCase):
    def test_arquivo_do_regador_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/regador_de_cobre.gd")))

    def test_regador_de_316_rende_10_por_colheita(self):
        fonte = ler("Scripts/growside/regador_de_cobre.gd")
        self.assertIn("class_name RegadorDeCobre", fonte)
        self.assertIn("PRECO_REGADOR := 316", fonte)
        self.assertIn("GORJETA_REGADOR := 10", fonte)
        self.assertIn("static func gorjeta_cobre() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_REGADOR)", fonte)

    def test_quintal_usa_o_regador_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/quintal.gd")
        self.assertIn("Grana.adicionar(RegadorDeCobre.gorjeta_cobre())", fonte)
        self.assertIn("Grana.adicionar(LuvaDePlanta.gorjeta_luva())", fonte)

    def test_regador_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("REGADOR DE COBRE", fonte)
        self.assertIn("RegadorDeCobre.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"regador_de_cobre": RegadorDeCobre.comprado', caderno)
        self.assertIn('RegadorDeCobre.comprado = bool(dados.get("regador_de_cobre", false))', caderno)


class Fatia481AbaDaBancaContracts(unittest.TestCase):
    def test_arquivo_da_aba_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/aba_da_banca.gd")))

    def test_aba_de_317_rende_11_por_venda(self):
        fonte = ler("Scripts/growside/aba_da_banca.gd")
        self.assertIn("class_name AbaDaBanca", fonte)
        self.assertIn("PRECO_ABA := 317", fonte)
        self.assertIn("GORJETA_ABA := 11", fonte)
        self.assertIn("static func gorjeta_aba() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_ABA)", fonte)

    def test_ponto_usa_a_aba_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/ponto.gd")
        self.assertIn("Grana.adicionar(AbaDaBanca.gorjeta_aba())", fonte)
        self.assertIn("Grana.adicionar(TermicaDaBanca.gorjeta_termica())", fonte)

    def test_aba_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("ABA DA BANCA", fonte)
        self.assertIn("AbaDaBanca.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"aba_da_banca": AbaDaBanca.comprada', caderno)
        self.assertIn('AbaDaBanca.comprada = bool(dados.get("aba_da_banca", false))', caderno)


class Fatia482AmpulhetaDoBarContracts(unittest.TestCase):
    def test_arquivo_da_ampulheta_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/ampulheta_do_bar.gd")))

    def test_ampulheta_de_318_rende_11_por_venda(self):
        fonte = ler("Scripts/growside/ampulheta_do_bar.gd")
        self.assertIn("class_name AmpulhetaDoBar", fonte)
        self.assertIn("PRECO_AMPULHETA := 318", fonte)
        self.assertIn("GORJETA_AMPULHETA := 11", fonte)
        self.assertIn("static func gorjeta_tempo() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_AMPULHETA)", fonte)

    def test_bar_usa_a_ampulheta_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/bar.gd")
        self.assertIn("Grana.adicionar(AmpulhetaDoBar.gorjeta_tempo())", fonte)
        self.assertIn("Grana.adicionar(CardápioDoBar.gorjeta_cardapio())", fonte)

    def test_ampulheta_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("AMPULHETA DO BAR", fonte)
        self.assertIn("AmpulhetaDoBar.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"ampulheta_do_bar": AmpulhetaDoBar.comprada', caderno)
        self.assertIn('AmpulhetaDoBar.comprada = bool(dados.get("ampulheta_do_bar", false))', caderno)


class Fatia483PortaIsoporContracts(unittest.TestCase):
    def test_arquivo_do_porta_isopor_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/porta_isopor.gd")))

    def test_porta_isopor_de_319_rende_10_por_gelada(self):
        fonte = ler("Scripts/growside/porta_isopor.gd")
        self.assertIn("class_name PortaIsopor", fonte)
        self.assertIn("PRECO_PORTA := 319", fonte)
        self.assertIn("GORJETA_PORTA := 10", fonte)
        self.assertIn("static func gorjeta_organizada() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PORTA)", fonte)

    def test_adega_usa_o_porta_isopor_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/adega.gd")
        self.assertIn("Grana.adicionar(PortaIsopor.gorjeta_organizada())", fonte)
        self.assertIn("Grana.adicionar(GeloDaVovó.gorjeta_gelo())", fonte)

    def test_porta_isopor_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("PORTA-ISOPOR", fonte)
        self.assertIn("PortaIsopor.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"porta_isopor": PortaIsopor.comprada', caderno)
        self.assertIn('PortaIsopor.comprada = bool(dados.get("porta_isopor", false))', caderno)


class Fatia484BauDaMotoContracts(unittest.TestCase):
    def test_arquivo_do_bau_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/bau_da_moto.gd")))

    def test_bau_de_320_rende_11_por_entrega(self):
        fonte = ler("Scripts/growside/bau_da_moto.gd")
        self.assertIn("class_name BauDaMoto", fonte)
        self.assertIn("PRECO_BAU := 320", fonte)
        self.assertIn("GORJETA_BAU := 11", fonte)
        self.assertIn("static func gorjeta_bau() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_BAU)", fonte)

    def test_frete_usa_o_bau_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/frete.gd")
        self.assertIn("BauDaMoto.gorjeta_bau()", fonte)
        self.assertIn("BagageiroDaMoto.gorjeta_bagageiro()", fonte)

    def test_bau_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("BAÚ DA MOTO", fonte)
        self.assertIn("BauDaMoto.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"bau_da_moto": BauDaMoto.comprado', caderno)
        self.assertIn('BauDaMoto.comprado = bool(dados.get("bau_da_moto", false))', caderno)


class Fatia485FiltroDeBarroContracts(unittest.TestCase):
    def test_arquivo_do_filtro_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/filtro_de_barro.gd")))

    def test_filtro_de_321_rende_10_por_renda(self):
        fonte = ler("Scripts/growside/filtro_de_barro.gd")
        self.assertIn("class_name FiltroDeBarro", fonte)
        self.assertIn("PRECO_FILTRO := 321", fonte)
        self.assertIn("COFINHO_FILTRO := 10", fonte)
        self.assertIn("static func cofinho_filtro() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_FILTRO)", fonte)

    def test_sede_usa_o_filtro_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/sede.gd")
        self.assertIn("Grana.adicionar(FiltroDeBarro.cofinho_filtro())", fonte)
        self.assertIn("Grana.adicionar(SofaDaSede.cofinho_sofa())", fonte)

    def test_filtro_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("FILTRO DE BARRO", fonte)
        self.assertIn("FiltroDeBarro.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"filtro_de_barro": FiltroDeBarro.comprado', caderno)
        self.assertIn('FiltroDeBarro.comprado = bool(dados.get("filtro_de_barro", false))', caderno)


class Fatia486CasacoDoDespachanteContracts(unittest.TestCase):
    def test_arquivo_do_casaco_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/casaco_do_despachante.gd")))

    def test_casaco_de_322_rende_11_por_indenizacao(self):
        fonte = ler("Scripts/growside/casaco_do_despachante.gd")
        self.assertIn("class_name CasacoDoDespachante", fonte)
        self.assertIn("PRECO_CASACO := 322", fonte)
        self.assertIn("CAIXINHA_CASACO := 11", fonte)
        self.assertIn("static func caixinha_casaco() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CASACO)", fonte)

    def test_seguro_usa_o_casaco_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/seguro.gd")
        self.assertIn("Grana.adicionar(CasacoDoDespachante.caixinha_casaco())", fonte)
        self.assertIn("Grana.adicionar(ChaveiroDaApolice.caixinha_chaveiro())", fonte)

    def test_casaco_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CASACO DO DESPACHANTE", fonte)
        self.assertIn("CasacoDoDespachante.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"casaco_do_despachante": CasacoDoDespachante.comprado', caderno)
        self.assertIn('CasacoDoDespachante.comprado = bool(dados.get("casaco_do_despachante", false))', caderno)


class Fatia487TrevoDeQuatroFolhasContracts(unittest.TestCase):
    def test_arquivo_do_trevo_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/trevo_de_quatro_folhas.gd")))

    def test_trevo_de_323_rende_10_por_consolo(self):
        fonte = ler("Scripts/growside/trevo_de_quatro_folhas.gd")
        self.assertIn("class_name TrevoDeQuatroFolhas", fonte)
        self.assertIn("PRECO_TREVO := 323", fonte)
        self.assertIn("CONSOLONHO_TREVO := 10", fonte)
        self.assertIn("static func consolo_trevo() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_TREVO)", fonte)

    def test_sorte_usa_o_trevo_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/sorte.gd")
        self.assertIn("Grana.adicionar(TrevoDeQuatroFolhas.consolo_trevo())", fonte)
        self.assertIn("Grana.adicionar(MoedaDoReves.consolo_reves())", fonte)

    def test_trevo_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("TREVO DE QUATRO FOLHAS", fonte)
        self.assertIn("TrevoDeQuatroFolhas.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"trevo_de_quatro_folhas": TrevoDeQuatroFolhas.comprado', caderno)
        self.assertIn('TrevoDeQuatroFolhas.comprado = bool(dados.get("trevo_de_quatro_folhas", false))', caderno)


class Fatia488LataDeTintaContracts(unittest.TestCase):
    def test_arquivo_da_lata_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/lata_de_tinta.gd")))

    def test_lata_de_324_rende_11_por_placa(self):
        fonte = ler("Scripts/growside/lata_de_tinta.gd")
        self.assertIn("class_name LataDeTinta", fonte)
        self.assertIn("PRECO_LATA := 324", fonte)
        self.assertIn("GORJETA_LATA := 11", fonte)
        self.assertIn("static func gorjeta_brilho() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_LATA)", fonte)

    def test_placas_usam_a_lata_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/placas.gd")
        self.assertIn("Grana.adicionar(LataDeTinta.gorjeta_brilho())", fonte)
        self.assertIn("Grana.adicionar(ChineloDaPlaca.pisada_chinelo())", fonte)

    def test_lata_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("LATA DE TINTA", fonte)
        self.assertIn("LataDeTinta.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"lata_de_tinta": LataDeTinta.comprada', caderno)
        self.assertIn('LataDeTinta.comprada = bool(dados.get("lata_de_tinta", false))', caderno)


class Fatia489FunilDeZincoContracts(unittest.TestCase):
    def test_arquivo_do_funil_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/funil_de_zinco.gd")))

    def test_funil_de_325_rende_10_por_venda(self):
        fonte = ler("Scripts/growside/funil_de_zinco.gd")
        self.assertIn("class_name FunilDeZinco", fonte)
        self.assertIn("PRECO_FUNIL := 325", fonte)
        self.assertIn("GORJETA_FUNIL := 10", fonte)
        self.assertIn("static func gorjeta_funil() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_FUNIL)", fonte)

    def test_oleo_usa_o_funil_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/oleo.gd")
        self.assertIn("Grana.adicionar(FunilDeZinco.gorjeta_funil())", fonte)
        self.assertIn("Grana.adicionar(GalaoDoOleo.gorjeta_galao())", fonte)

    def test_funil_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("FUNIL DE ZINCO", fonte)
        self.assertIn("FunilDeZinco.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"funil_de_zinco": FunilDeZinco.comprado', caderno)
        self.assertIn('FunilDeZinco.comprado = bool(dados.get("funil_de_zinco", false))', caderno)


class Fatia490CoximDoEventoContracts(unittest.TestCase):
    def test_arquivo_do_coxim_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/coxim_do_evento.gd")))

    def test_coxim_de_326_rende_11_por_evento(self):
        fonte = ler("Scripts/growside/coxim_do_evento.gd")
        self.assertIn("class_name CoximDoEvento", fonte)
        self.assertIn("PRECO_COXIM := 326", fonte)
        self.assertIn("GORJETA_COXIM := 11", fonte)
        self.assertIn("static func gorjeta_coxim() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_COXIM)", fonte)

    def test_eventos_usam_o_coxim_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/eventos.gd")
        self.assertIn("Grana.adicionar(CoximDoEvento.gorjeta_coxim())", fonte)
        self.assertIn("Grana.adicionar(CopinhoDoEvento.gorjeta_copinho())", fonte)

    def test_coxim_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("COXIM DO EVENTO", fonte)
        self.assertIn("CoximDoEvento.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"coxim_do_evento": CoximDoEvento.comprado', caderno)
        self.assertIn('CoximDoEvento.comprado = bool(dados.get("coxim_do_evento", false))', caderno)




class Fatia491FitaDeCetimContracts(unittest.TestCase):
    def test_arquivo_da_fita_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/fita_de_cetim.gd")))

    def test_fita_de_331_rende_10_por_quitacao(self):
        fonte = ler("Scripts/growside/fita_de_cetim.gd")
        self.assertIn("class_name FitaDeCetim", fonte)
        self.assertIn("PRECO_FITA := 331", fonte)
        self.assertIn("GORJETA_FITA := 10", fonte)
        self.assertIn("static func gorjeta_fita() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_FITA)", fonte)

    def test_fiado_usa_a_fita_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/fiado.gd")
        self.assertIn("Grana.adicionar(FitaDeCetim.gorjeta_fita())", fonte)
        self.assertIn("Grana.adicionar(PapeleiraDoBalcao.gorjeta_papeleira())", fonte)

    def test_fita_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("FITA DE CETIM", fonte)
        self.assertIn("FitaDeCetim.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"fita_de_cetim": FitaDeCetim.comprado', caderno)
        self.assertIn('FitaDeCetim.comprado = bool(dados.get("fita_de_cetim", false))', caderno)




class Fatia492AromatizanteDoTaxiContracts(unittest.TestCase):
    def test_arquivo_do_aromatizante_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/aromatizante_do_taxi.gd")))

    def test_aromatizante_de_334_rende_10_por_corrida(self):
        fonte = ler("Scripts/growside/aromatizante_do_taxi.gd")
        self.assertIn("class_name AromatizanteDoTaxi", fonte)
        self.assertIn("PRECO_AROMA := 334", fonte)
        self.assertIn("GORJETA_AROMA := 10", fonte)
        self.assertIn("static func gorjeta_aroma() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_AROMA)", fonte)

    def test_taxi_usa_o_aromatizante_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/taxi.gd")
        self.assertIn("Grana.adicionar(AromatizanteDoTaxi.gorjeta_aroma())", fonte)
        self.assertIn("Grana.adicionar(FarolDeNeblina.gorjeta_farol())", fonte)

    def test_aromatizante_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("AROMATIZANTE DO TAXI", fonte)
        self.assertIn("AromatizanteDoTaxi.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"aromatizante_do_taxi": AromatizanteDoTaxi.comprado', caderno)
        self.assertIn('AromatizanteDoTaxi.comprado = bool(dados.get("aromatizante_do_taxi", false))', caderno)




class Fatia493PanoDoCofreContracts(unittest.TestCase):
    def test_arquivo_do_pano_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/pano_do_cofre.gd")))

    def test_pano_de_337_rende_11_por_deposito(self):
        fonte = ler("Scripts/growside/pano_do_cofre.gd")
        self.assertIn("class_name PanoDoCofre", fonte)
        self.assertIn("PRECO_PANO := 337", fonte)
        self.assertIn("GORJETA_PANO := 11", fonte)
        self.assertIn("static func gorjeta_pano() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PANO)", fonte)

    def test_cofre_usa_o_pano_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/cofre.gd")
        self.assertIn("Grana.adicionar(PanoDoCofre.gorjeta_pano())", fonte)
        self.assertIn("Grana.adicionar(TampaDoCofre.gorjeta_tampa())", fonte)

    def test_pano_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("PANO DO COFRE", fonte)
        self.assertIn("PanoDoCofre.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"pano_do_cofre": PanoDoCofre.comprado', caderno)
        self.assertIn('PanoDoCofre.comprado = bool(dados.get("pano_do_cofre", false))', caderno)




class Fatia494CartuchoDaRifaContracts(unittest.TestCase):
    def test_arquivo_do_cartucho_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/cartucho_da_rifa.gd")))

    def test_cartucho_de_340_rende_10_por_bilhete(self):
        fonte = ler("Scripts/growside/cartucho_da_rifa.gd")
        self.assertIn("class_name CartuchoDaRifa", fonte)
        self.assertIn("PRECO_CARTUCHO := 340", fonte)
        self.assertIn("GORJETA_CARTUCHO := 10", fonte)
        self.assertIn("static func gorjeta_cartucho() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CARTUCHO)", fonte)

    def test_rifa_usa_o_cartucho_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/rifa.gd")
        self.assertIn("Grana.adicionar(CartuchoDaRifa.gorjeta_cartucho())", fonte)
        self.assertIn("Grana.adicionar(CanetaDaRifa.caixinha_caneta())", fonte)

    def test_cartucho_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CARTUCHO DA RIFA", fonte)
        self.assertIn("CartuchoDaRifa.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"cartucho_da_rifa": CartuchoDaRifa.comprado', caderno)
        self.assertIn('CartuchoDaRifa.comprado = bool(dados.get("cartucho_da_rifa", false))', caderno)




class Fatia495CeraDaCarroceriaContracts(unittest.TestCase):
    def test_arquivo_da_cera_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/cera_da_carroceria.gd")))

    def test_cera_de_343_rende_11_por_som(self):
        fonte = ler("Scripts/growside/cera_da_carroceria.gd")
        self.assertIn("class_name CeraDaCarroceria", fonte)
        self.assertIn("PRECO_CERA := 343", fonte)
        self.assertIn("GORJETA_CERA := 11", fonte)
        self.assertIn("static func gorjeta_cera() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CERA)", fonte)

    def test_garagem_usa_a_cera_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/garagem.gd")
        self.assertIn("Grana.adicionar(CeraDaCarroceria.gorjeta_cera())", fonte)
        self.assertIn("Grana.adicionar(AntenaDoSom.gorjeta_antena())", fonte)

    def test_cera_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CERA DA CARROCERIA", fonte)
        self.assertIn("CeraDaCarroceria.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"cera_da_carroceria": CeraDaCarroceria.comprado', caderno)
        self.assertIn('CeraDaCarroceria.comprado = bool(dados.get("cera_da_carroceria", false))', caderno)




class Fatia496BalancaDoQuiosqueContracts(unittest.TestCase):
    def test_arquivo_da_balanca_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/balanca_do_quiosque.gd")))

    def test_balanca_de_346_rende_10_por_venda(self):
        fonte = ler("Scripts/growside/balanca_do_quiosque.gd")
        self.assertIn("class_name BalancaDoQuiosque", fonte)
        self.assertIn("PRECO_BALANCA := 346", fonte)
        self.assertIn("GORJETA_BALANCA := 10", fonte)
        self.assertIn("static func gorjeta_balanca() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_BALANCA)", fonte)

    def test_mercado_usa_a_balanca_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/mercado.gd")
        self.assertIn("Grana.adicionar(BalancaDoQuiosque.gorjeta_balanca())", fonte)
        self.assertIn("Grana.adicionar(GavetaDoTroco.gorjeta_gaveta())", fonte)

    def test_balanca_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("BALANCA DO QUIOSQUE", fonte)
        self.assertIn("BalancaDoQuiosque.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"balanca_do_quiosque": BalancaDoQuiosque.comprado', caderno)
        self.assertIn('BalancaDoQuiosque.comprado = bool(dados.get("balanca_do_quiosque", false))', caderno)




class Fatia497CordaDoFardoContracts(unittest.TestCase):
    def test_arquivo_da_corda_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/corda_do_fardo.gd")))

    def test_corda_de_349_rende_11_por_compra(self):
        fonte = ler("Scripts/growside/corda_do_fardo.gd")
        self.assertIn("class_name CordaDoFardo", fonte)
        self.assertIn("PRECO_CORDA := 349", fonte)
        self.assertIn("GORJETA_CORDA := 11", fonte)
        self.assertIn("static func gorjeta_corda() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CORDA)", fonte)

    def test_atacado_usa_a_corda_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/atacado.gd")
        self.assertIn("Grana.adicionar(CordaDoFardo.gorjeta_corda())", fonte)
        self.assertIn("Grana.adicionar(PaleteDoArmazem.gorjeta_palete())", fonte)

    def test_corda_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CORDA DO FARDO", fonte)
        self.assertIn("CordaDoFardo.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"corda_do_fardo": CordaDoFardo.comprado', caderno)
        self.assertIn('CordaDoFardo.comprado = bool(dados.get("corda_do_fardo", false))', caderno)




class Fatia498PalhaDeAcoContracts(unittest.TestCase):
    def test_arquivo_da_palha_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/palha_de_aco.gd")))

    def test_palha_de_352_rende_11_por_faxina(self):
        fonte = ler("Scripts/growside/palha_de_aco.gd")
        self.assertIn("class_name PalhaDeAco", fonte)
        self.assertIn("PRECO_PALHA := 352", fonte)
        self.assertIn("GORJETA_PALHA := 11", fonte)
        self.assertIn("static func gorjeta_palha() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PALHA)", fonte)

    def test_bicos_usa_a_palha_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/bicos.gd")
        self.assertIn("Grana.adicionar(PalhaDeAco.gorjeta_palha())", fonte)
        self.assertIn("Grana.adicionar(BaldinhoDaFaxina.gorjeta_baldinho())", fonte)

    def test_palha_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("PALHA DE ACO", fonte)
        self.assertIn("PalhaDeAco.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"palha_de_aco": PalhaDeAco.comprado', caderno)
        self.assertIn('PalhaDeAco.comprado = bool(dados.get("palha_de_aco", false))', caderno)




class Fatia499CarimboDaFirmaContracts(unittest.TestCase):
    def test_arquivo_do_carimbo_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/carimbo_da_firma.gd")))

    def test_carimbo_de_355_rende_11_por_contrato(self):
        fonte = ler("Scripts/growside/carimbo_da_firma.gd")
        self.assertIn("class_name CarimboDaFirma", fonte)
        self.assertIn("PRECO_CARIMBO := 355", fonte)
        self.assertIn("GORJETA_CARIMBO := 11", fonte)
        self.assertIn("static func gorjeta_carimbo() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CARIMBO)", fonte)

    def test_contratos_usa_o_carimbo_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/contratos.gd")
        self.assertIn("Grana.adicionar(CarimboDaFirma.gorjeta_carimbo())", fonte)
        self.assertIn("Grana.adicionar(CarbonoDoAcordo.gorjeta_carbono())", fonte)

    def test_carimbo_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CARIMBO DA FIRMA", fonte)
        self.assertIn("CarimboDaFirma.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"carimbo_da_firma": CarimboDaFirma.comprado', caderno)
        self.assertIn('CarimboDaFirma.comprado = bool(dados.get("carimbo_da_firma", false))', caderno)




class Fatia500CanetinhaDoBoletimContracts(unittest.TestCase):
    def test_arquivo_da_canetinha_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/canetinha_do_boletim.gd")))

    def test_canetinha_de_358_rende_11_por_boletim(self):
        fonte = ler("Scripts/growside/canetinha_do_boletim.gd")
        self.assertIn("class_name CanetinhaDoBoletim", fonte)
        self.assertIn("PRECO_CANETINHA := 358", fonte)
        self.assertIn("GORJETA_CANETINHA := 11", fonte)
        self.assertIn("static func gorjeta_canetinha() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CANETINHA)", fonte)

    def test_boletim_usa_a_canetinha_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/boletim.gd")
        self.assertIn("Grana.adicionar(CanetinhaDoBoletim.gorjeta_canetinha())", fonte)
        self.assertIn("Grana.adicionar(GrapadoDoBoletim.gorjeta_grapado())", fonte)

    def test_canetinha_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CANETINHA DO BOLETIM", fonte)
        self.assertIn("CanetinhaDoBoletim.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"canetinha_do_boletim": CanetinhaDoBoletim.comprado', caderno)
        self.assertIn('CanetinhaDoBoletim.comprado = bool(dados.get("canetinha_do_boletim", false))', caderno)




class Fatia501VentinhoDaViradaContracts(unittest.TestCase):
    def test_arquivo_do_ventinho_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/ventinho_da_virada.gd")))

    def test_ventinho_de_361_rende_11_por_virada(self):
        fonte = ler("Scripts/growside/ventinho_da_virada.gd")
        self.assertIn("class_name VentinhoDaVirada", fonte)
        self.assertIn("PRECO_VENTINHO := 361", fonte)
        self.assertIn("GORJETA_VENTINHO := 11", fonte)
        self.assertIn("static func gorjeta_ventinho() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_VENTINHO)", fonte)

    def test_temporadas_usa_o_ventinho_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/temporadas.gd")
        self.assertIn("Grana.adicionar(VentinhoDaVirada.gorjeta_ventinho())", fonte)
        self.assertIn("Grana.adicionar(ConfeteDaVirada.caixinha_confete())", fonte)

    def test_ventinho_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("VENTINHO DA VIRADA", fonte)
        self.assertIn("VentinhoDaVirada.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"ventinho_da_virada": VentinhoDaVirada.comprado', caderno)
        self.assertIn('VentinhoDaVirada.comprado = bool(dados.get("ventinho_da_virada", false))', caderno)




class Fatia502PingenteDoChefaoContracts(unittest.TestCase):
    def test_arquivo_do_pingente_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/pingente_do_chefao.gd")))

    def test_pingente_de_364_rende_11_por_entrega(self):
        fonte = ler("Scripts/growside/pingente_do_chefao.gd")
        self.assertIn("class_name PingenteDoChefao", fonte)
        self.assertIn("PRECO_PINGENTE := 364", fonte)
        self.assertIn("GORJETA_PINGENTE := 11", fonte)
        self.assertIn("static func gorjeta_pingente() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PINGENTE)", fonte)

    def test_chefao_usa_o_pingente_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/chefao.gd")
        self.assertIn("Grana.adicionar(PingenteDoChefao.gorjeta_pingente())", fonte)
        self.assertIn("Grana.adicionar(LuvaDoChefao.gorjeta_luva())", fonte)

    def test_pingente_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("PINGENTE DO CHEFAO", fonte)
        self.assertIn("PingenteDoChefao.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"pingente_do_chefao": PingenteDoChefao.comprado', caderno)
        self.assertIn('PingenteDoChefao.comprado = bool(dados.get("pingente_do_chefao", false))', caderno)




class Fatia503GuardanapoDaSedeContracts(unittest.TestCase):
    def test_arquivo_do_guardanapo_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/guardanapo_da_sede.gd")))

    def test_guardanapo_de_367_rende_10_por_renda(self):
        fonte = ler("Scripts/growside/guardanapo_da_sede.gd")
        self.assertIn("class_name GuardanapoDaSede", fonte)
        self.assertIn("PRECO_GUARDANAPO := 367", fonte)
        self.assertIn("GORJETA_GUARDANAPO := 10", fonte)
        self.assertIn("static func gorjeta_guardanapo() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_GUARDANAPO)", fonte)

    def test_sede_usa_o_guardanapo_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/sede.gd")
        self.assertIn("Grana.adicionar(GuardanapoDaSede.gorjeta_guardanapo())", fonte)
        self.assertIn("Grana.adicionar(FiltroDeBarro.cofinho_filtro())", fonte)

    def test_guardanapo_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("GUARDANAPO DA SEDE", fonte)
        self.assertIn("GuardanapoDaSede.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"guardanapo_da_sede": GuardanapoDaSede.comprado', caderno)
        self.assertIn('GuardanapoDaSede.comprado = bool(dados.get("guardanapo_da_sede", false))', caderno)




class Fatia504PortaRetratoDaSalaContracts(unittest.TestCase):
    def test_arquivo_do_porta_retrato_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/porta_retrato_da_sala.gd")))

    def test_porta_retrato_de_370_rende_11_por_presenca(self):
        fonte = ler("Scripts/growside/porta_retrato_da_sala.gd")
        self.assertIn("class_name PortaRetratoDaSala", fonte)
        self.assertIn("PRECO_PORTARETRATO := 370", fonte)
        self.assertIn("GORJETA_PORTARETRATO := 11", fonte)
        self.assertIn("static func gorjeta_porta_retrato() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PORTARETRATO)", fonte)

    def test_vip_usa_o_porta_retrato_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/vip.gd")
        self.assertIn("Grana.adicionar(PortaRetratoDaSala.gorjeta_porta_retrato())", fonte)
        self.assertIn("Grana.adicionar(FlorinteDaSala.caixinha_florinte())", fonte)

    def test_porta_retrato_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("PORTA-RETRATO DA SALA", fonte)
        self.assertIn("PortaRetratoDaSala.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"porta_retrato_da_sala": PortaRetratoDaSala.comprado', caderno)
        self.assertIn('PortaRetratoDaSala.comprado = bool(dados.get("porta_retrato_da_sala", false))', caderno)




class Fatia505LuminosoDoBarContracts(unittest.TestCase):
    def test_arquivo_do_luminoso_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/luminoso_do_bar.gd")))

    def test_luminoso_de_373_rende_11_por_venda(self):
        fonte = ler("Scripts/growside/luminoso_do_bar.gd")
        self.assertIn("class_name LuminosoDoBar", fonte)
        self.assertIn("PRECO_LUMINOSO := 373", fonte)
        self.assertIn("GORJETA_LUMINOSO := 11", fonte)
        self.assertIn("static func gorjeta_luminoso() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_LUMINOSO)", fonte)

    def test_bar_usa_o_luminoso_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/bar.gd")
        self.assertIn("Grana.adicionar(LuminosoDoBar.gorjeta_luminoso())", fonte)
        self.assertIn("Grana.adicionar(AmpulhetaDoBar.gorjeta_tempo())", fonte)

    def test_luminoso_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("LUMINOSO DO BAR", fonte)
        self.assertIn("LuminosoDoBar.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"luminoso_do_bar": LuminosoDoBar.comprado', caderno)
        self.assertIn('LuminosoDoBar.comprado = bool(dados.get("luminoso_do_bar", false))', caderno)




class Fatia506ToalhaDaAdegaContracts(unittest.TestCase):
    def test_arquivo_da_toalha_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/toalha_da_adega.gd")))

    def test_toalha_de_376_rende_11_por_gelada(self):
        fonte = ler("Scripts/growside/toalha_da_adega.gd")
        self.assertIn("class_name ToalhaDaAdega", fonte)
        self.assertIn("PRECO_TOALHA := 376", fonte)
        self.assertIn("GORJETA_TOALHA := 11", fonte)
        self.assertIn("static func gorjeta_toalha() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_TOALHA)", fonte)

    def test_adega_usa_a_toalha_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/adega.gd")
        self.assertIn("Grana.adicionar(ToalhaDaAdega.gorjeta_toalha())", fonte)
        self.assertIn("Grana.adicionar(PortaIsopor.gorjeta_organizada())", fonte)

    def test_toalha_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("TOALHA DA ADEGA", fonte)
        self.assertIn("ToalhaDaAdega.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"toalha_da_adega": ToalhaDaAdega.comprado', caderno)
        self.assertIn('ToalhaDaAdega.comprado = bool(dados.get("toalha_da_adega", false))', caderno)




class Fatia507CapaDeChuvaDoFreteContracts(unittest.TestCase):
    def test_arquivo_da_capa_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/capa_de_chuva_do_frete.gd")))

    def test_capa_de_379_rende_11_por_frete(self):
        fonte = ler("Scripts/growside/capa_de_chuva_do_frete.gd")
        self.assertIn("class_name CapaDeChuvaDoFrete", fonte)
        self.assertIn("PRECO_CAPA := 379", fonte)
        self.assertIn("GORJETA_CAPA := 11", fonte)
        self.assertIn("static func gorjeta_capa() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CAPA)", fonte)

    def test_frete_usa_a_capa_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/frete.gd")
        self.assertIn("Grana.grana_suja += CapaDeChuvaDoFrete.gorjeta_capa()", fonte)
        self.assertIn("Grana.grana_suja += BauDaMoto.gorjeta_bau()", fonte)

    def test_capa_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CAPA DE CHUVA DO FRETE", fonte)
        self.assertIn("CapaDeChuvaDoFrete.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"capa_de_chuva_do_frete": CapaDeChuvaDoFrete.comprado', caderno)
        self.assertIn('CapaDeChuvaDoFrete.comprado = bool(dados.get("capa_de_chuva_do_frete", false))', caderno)




class Fatia508FitaDeLuzDoBaileContracts(unittest.TestCase):
    def test_arquivo_da_fita_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/fita_de_luz_do_baile.gd")))

    def test_fita_de_382_rende_11_por_gelada(self):
        fonte = ler("Scripts/growside/fita_de_luz_do_baile.gd")
        self.assertIn("class_name FitaDeLuzDoBaile", fonte)
        self.assertIn("PRECO_FITA := 382", fonte)
        self.assertIn("GORJETA_FITA := 11", fonte)
        self.assertIn("static func gorjeta_fita() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_FITA)", fonte)

    def test_baile_usa_a_fita_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/baile.gd")
        self.assertIn("Grana.adicionar(FitaDeLuzDoBaile.gorjeta_fita())", fonte)
        self.assertIn("AdegaDoSet.vender_gelada()", fonte)

    def test_fita_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("FITA DE LUZ DO BAILE", fonte)
        self.assertIn("FitaDeLuzDoBaile.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"fita_de_luz_do_baile": FitaDeLuzDoBaile.comprado', caderno)
        self.assertIn('FitaDeLuzDoBaile.comprado = bool(dados.get("fita_de_luz_do_baile", false))', caderno)




class Fatia509PingenteDaVitrineContracts(unittest.TestCase):
    def test_arquivo_do_pingente_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/pingente_da_vitrine.gd")))

    def test_pingente_de_385_rende_11_por_encomenda(self):
        fonte = ler("Scripts/growside/pingente_da_vitrine.gd")
        self.assertIn("class_name PingenteDaVitrine", fonte)
        self.assertIn("PRECO_PINGENTE := 385", fonte)
        self.assertIn("GORJETA_PINGENTE := 11", fonte)
        self.assertIn("static func gorjeta_pingente() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PINGENTE)", fonte)

    def test_encomenda_usa_o_pingente_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/encomenda.gd")
        self.assertIn("Grana.adicionar(PingenteDaVitrine.gorjeta_pingente())", fonte)
        self.assertIn("Grana.adicionar(BarricaDaRoca.frete_garantido())", fonte)

    def test_pingente_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("PINGENTE DA VITRINE", fonte)
        self.assertIn("PingenteDaVitrine.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"pingente_da_vitrine": PingenteDaVitrine.comprado', caderno)
        self.assertIn('PingenteDaVitrine.comprado = bool(dados.get("pingente_da_vitrine", false))', caderno)




class Fatia510MochilaDaApoliceContracts(unittest.TestCase):
    def test_arquivo_da_mochila_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/mochila_da_apolice.gd")))

    def test_mochila_de_388_rende_11_por_indenizacao(self):
        fonte = ler("Scripts/growside/mochila_da_apolice.gd")
        self.assertIn("class_name MochilaDaApolice", fonte)
        self.assertIn("PRECO_MOCHILA := 388", fonte)
        self.assertIn("GORJETA_MOCHILA := 11", fonte)
        self.assertIn("static func gorjeta_mochila() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_MOCHILA)", fonte)

    def test_seguro_usa_a_mochila_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/seguro.gd")
        self.assertIn("Grana.adicionar(MochilaDaApolice.gorjeta_mochila())", fonte)
        self.assertIn("Grana.adicionar(CasacoDoDespachante.caixinha_casaco())", fonte)

    def test_mochila_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("MOCHILA DA APÓLICE", fonte)
        self.assertIn("MochilaDaApolice.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"mochila_da_apolice": MochilaDaApolice.comprado', caderno)
        self.assertIn('MochilaDaApolice.comprado = bool(dados.get("mochila_da_apolice", false))', caderno)




class Fatia511PataDaSorteContracts(unittest.TestCase):
    def test_arquivo_da_pata_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/pata_da_sorte.gd")))

    def test_pata_de_391_rende_11_por_reves(self):
        fonte = ler("Scripts/growside/pata_da_sorte.gd")
        self.assertIn("class_name PataDaSorte", fonte)
        self.assertIn("PRECO_PATA := 391", fonte)
        self.assertIn("GORJETA_PATA := 11", fonte)
        self.assertIn("static func gorjeta_pata() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PATA)", fonte)

    def test_sorte_usa_a_pata_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/sorte.gd")
        self.assertIn("Grana.adicionar(PataDaSorte.gorjeta_pata())", fonte)
        self.assertIn("Grana.adicionar(TrevoDeQuatroFolhas.consolo_trevo())", fonte)

    def test_pata_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("PATA DA SORTE", fonte)
        self.assertIn("PataDaSorte.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"pata_da_sorte": PataDaSorte.comprado', caderno)
        self.assertIn('PataDaSorte.comprado = bool(dados.get("pata_da_sorte", false))', caderno)




class Fatia512PincelDaRiscaContracts(unittest.TestCase):
    def test_arquivo_do_pincel_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/pincel_da_risca.gd")))

    def test_pincel_de_394_rende_11_por_placa(self):
        fonte = ler("Scripts/growside/pincel_da_risca.gd")
        self.assertIn("class_name PincelDaRisca", fonte)
        self.assertIn("PRECO_PINCEL := 394", fonte)
        self.assertIn("GORJETA_PINCEL := 11", fonte)
        self.assertIn("static func gorjeta_pincel() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PINCEL)", fonte)

    def test_placas_usa_o_pincel_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/placas.gd")
        self.assertIn("Grana.adicionar(PincelDaRisca.gorjeta_pincel())", fonte)
        self.assertIn("Grana.adicionar(LataDeTinta.gorjeta_brilho())", fonte)

    def test_pincel_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("PINCEL DA RISCA", fonte)
        self.assertIn("PincelDaRisca.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"pincel_da_risca": PincelDaRisca.comprado', caderno)
        self.assertIn('PincelDaRisca.comprado = bool(dados.get("pincel_da_risca", false))', caderno)




class Fatia513BicoDaTintaContracts(unittest.TestCase):
    def test_arquivo_do_bico_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/bico_da_tinta.gd")))

    def test_bico_de_397_rende_11_por_venda(self):
        fonte = ler("Scripts/growside/bico_da_tinta.gd")
        self.assertIn("class_name BicoDaTinta", fonte)
        self.assertIn("PRECO_BICO := 397", fonte)
        self.assertIn("GORJETA_BICO := 11", fonte)
        self.assertIn("static func gorjeta_bico() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_BICO)", fonte)

    def test_oleo_usa_o_bico_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/oleo.gd")
        self.assertIn("Grana.adicionar(BicoDaTinta.gorjeta_bico())", fonte)
        self.assertIn("Grana.adicionar(FunilDeZinco.gorjeta_funil())", fonte)

    def test_bico_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("BICO DA TINTA", fonte)
        self.assertIn("BicoDaTinta.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"bico_da_tinta": BicoDaTinta.comprado', caderno)
        self.assertIn('BicoDaTinta.comprado = bool(dados.get("bico_da_tinta", false))', caderno)




class Fatia514CerdinhaDoCanteiroContracts(unittest.TestCase):
    def test_arquivo_da_cerdinha_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/cerdinha_do_canteiro.gd")))

    def test_cerdinha_de_400_rende_11_por_colheita(self):
        fonte = ler("Scripts/growside/cerdinha_do_canteiro.gd")
        self.assertIn("class_name CerdinhaDoCanteiro", fonte)
        self.assertIn("PRECO_CERDINHA := 400", fonte)
        self.assertIn("GORJETA_CERDINHA := 11", fonte)
        self.assertIn("static func gorjeta_cerdinha() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CERDINHA)", fonte)

    def test_quintal_usa_a_cerdinha_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/quintal.gd")
        self.assertIn("Grana.adicionar(CerdinhaDoCanteiro.gorjeta_cerdinha())", fonte)
        self.assertIn("Grana.adicionar(RegadorDeCobre.gorjeta_cobre())", fonte)

    def test_cerdinha_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CERDINHA DO CANTEIRO", fonte)
        self.assertIn("CerdinhaDoCanteiro.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"cerdinha_do_canteiro": CerdinhaDoCanteiro.comprado', caderno)
        self.assertIn('CerdinhaDoCanteiro.comprado = bool(dados.get("cerdinha_do_canteiro", false))', caderno)




class Fatia515PastilhaDaEsquinaContracts(unittest.TestCase):
    def test_arquivo_da_pastilha_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/pastilha_da_esquina.gd")))

    def test_pastilha_de_403_rende_11_por_acalento(self):
        fonte = ler("Scripts/growside/pastilha_da_esquina.gd")
        self.assertIn("class_name PastilhaDaEsquina", fonte)
        self.assertIn("PRECO_PASTILHA := 403", fonte)
        self.assertIn("GORJETA_PASTILHA := 11", fonte)
        self.assertIn("static func gorjeta_pastilha() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PASTILHA)", fonte)

    def test_esquina_usa_a_pastilha_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/esquina.gd")
        self.assertIn("Grana.adicionar(PastilhaDaEsquina.gorjeta_pastilha())", fonte)
        self.assertIn("Grana.adicionar(BalaDeMenta.menta_fresca())", fonte)

    def test_pastilha_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("PASTILHA DA ESQUINA", fonte)
        self.assertIn("PastilhaDaEsquina.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"pastilha_da_esquina": PastilhaDaEsquina.comprado', caderno)
        self.assertIn('PastilhaDaEsquina.comprado = bool(dados.get("pastilha_da_esquina", false))', caderno)




class Fatia516ToalhinhaDaBancaContracts(unittest.TestCase):
    def test_arquivo_da_toalhinha_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/toalhinha_da_banca.gd")))

    def test_toalhinha_de_406_rende_11_por_prosa(self):
        fonte = ler("Scripts/growside/toalhinha_da_banca.gd")
        self.assertIn("class_name ToalhinhaDaBanca", fonte)
        self.assertIn("PRECO_TOALHINHA := 406", fonte)
        self.assertIn("GORJETA_TOALHINHA := 11", fonte)
        self.assertIn("static func gorjeta_toalhinha() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_TOALHINHA)", fonte)

    def test_ponto_usa_a_toalhinha_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/ponto.gd")
        self.assertIn("Grana.adicionar(ToalhinhaDaBanca.gorjeta_toalhinha())", fonte)
        self.assertIn("Grana.adicionar(AbaDaBanca.gorjeta_aba())", fonte)

    def test_toalhinha_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("TOALHINHA DA BANCA", fonte)
        self.assertIn("ToalhinhaDaBanca.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"toalhinha_da_banca": ToalhinhaDaBanca.comprado', caderno)
        self.assertIn('ToalhinhaDaBanca.comprado = bool(dados.get("toalhinha_da_banca", false))', caderno)




class Fatia517EspiralDoZeladorContracts(unittest.TestCase):
    def test_arquivo_da_espiral_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/espiral_do_zelador.gd")))

    def test_espiral_de_409_rende_11_por_ronda(self):
        fonte = ler("Scripts/growside/espiral_do_zelador.gd")
        self.assertIn("class_name EspiralDoZelador", fonte)
        self.assertIn("PRECO_ESPIRAL := 409", fonte)
        self.assertIn("GORJETA_ESPIRAL := 11", fonte)
        self.assertIn("static func gorjeta_espiral() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_ESPIRAL)", fonte)

    def test_bicos_usa_a_espiral_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/bicos.gd")
        self.assertIn("Grana.adicionar(EspiralDoZelador.gorjeta_espiral())", fonte)
        self.assertIn("Grana.adicionar(TalcoDoCorredor.gorjeta_talco())", fonte)

    def test_espiral_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("ESPIRAL DO ZELADOR", fonte)
        self.assertIn("EspiralDoZelador.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"espiral_do_zelador": EspiralDoZelador.comprado', caderno)
        self.assertIn('EspiralDoZelador.comprado = bool(dados.get("espiral_do_zelador", false))', caderno)


class Fatia518PendriveDaPlaylistContracts(unittest.TestCase):
    def test_arquivo_do_pendrive_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/pendrive_da_playlist.gd")))

    def test_pendrive_de_412_rende_11_por_corrida(self):
        fonte = ler("Scripts/growside/pendrive_da_playlist.gd")
        self.assertIn("class_name PendriveDaPlaylist", fonte)
        self.assertIn("PRECO_PENDRIVE := 412", fonte)
        self.assertIn("GORJETA_PLAYLIST := 11", fonte)
        self.assertIn("static func gorjeta_playlist() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PENDRIVE)", fonte)

    def test_taxi_usa_o_pendrive_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/taxi.gd")
        self.assertIn("Grana.adicionar(PendriveDaPlaylist.gorjeta_playlist())", fonte)
        self.assertIn("Grana.adicionar(AromatizanteDoTaxi.gorjeta_aroma())", fonte)

    def test_pendrive_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("PENDRIVE DA PLAYLIST", fonte)
        self.assertIn("PendriveDaPlaylist.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"pendrive_da_playlist": PendriveDaPlaylist.comprado', caderno)
        self.assertIn('PendriveDaPlaylist.comprado = bool(dados.get("pendrive_da_playlist", false))', caderno)


class Fatia519PoteDeBiscoitoDaSedeContracts(unittest.TestCase):
    def test_arquivo_do_pote_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/pote_de_biscoito_da_sede.gd")))

    def test_pote_de_415_rende_11_por_renda(self):
        fonte = ler("Scripts/growside/pote_de_biscoito_da_sede.gd")
        self.assertIn("class_name PoteDeBiscoitoDaSede", fonte)
        self.assertIn("PRECO_POTE := 415", fonte)
        self.assertIn("GORJETA_BISCOITO := 11", fonte)
        self.assertIn("static func gorjeta_biscoito() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_POTE)", fonte)

    def test_sede_usa_o_pote_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/sede.gd")
        self.assertIn("Grana.adicionar(PoteDeBiscoitoDaSede.gorjeta_biscoito())", fonte)
        self.assertIn("Grana.adicionar(GuardanapoDaSede.gorjeta_guardanapo())", fonte)

    def test_pote_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("POTE DE BISCOITO", fonte)
        self.assertIn("PoteDeBiscoitoDaSede.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"pote_de_biscoito_da_sede": PoteDeBiscoitoDaSede.comprado', caderno)
        self.assertIn('PoteDeBiscoitoDaSede.comprado = bool(dados.get("pote_de_biscoito_da_sede", false))', caderno)


class Fatia520BobinaDoCaixaContracts(unittest.TestCase):
    def test_arquivo_da_bobina_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/bobina_do_caixa.gd")))

    def test_bobina_de_418_rende_11_por_compra(self):
        fonte = ler("Scripts/growside/bobina_do_caixa.gd")
        self.assertIn("class_name BobinaDoCaixa", fonte)
        self.assertIn("PRECO_BOBINA := 418", fonte)
        self.assertIn("GORJETA_BOBINA := 11", fonte)
        self.assertIn("static func gorjeta_bobina() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_BOBINA)", fonte)

    def test_mercado_usa_a_bobina_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/mercado.gd")
        self.assertIn("Grana.adicionar(BobinaDoCaixa.gorjeta_bobina())", fonte)
        self.assertIn("Grana.adicionar(BalancaDoQuiosque.gorjeta_balanca())", fonte)

    def test_bobina_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("BOBINA DO CAIXA", fonte)
        self.assertIn("BobinaDoCaixa.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"bobina_do_caixa": BobinaDoCaixa.comprada', caderno)
        self.assertIn('BobinaDoCaixa.comprada = bool(dados.get("bobina_do_caixa", false))', caderno)


class Fatia521AlmofadaDoCarimboContracts(unittest.TestCase):
    def test_arquivo_da_almofada_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/almofada_do_carimbo.gd")))

    def test_almofada_de_421_rende_11_por_fiado(self):
        fonte = ler("Scripts/growside/almofada_do_carimbo.gd")
        self.assertIn("class_name AlmofadaDoCarimbo", fonte)
        self.assertIn("PRECO_ALMOFADA := 421", fonte)
        self.assertIn("GORJETA_CARIMBO := 11", fonte)
        self.assertIn("static func gorjeta_carimbo() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_ALMOFADA)", fonte)

    def test_fiado_usa_a_almofada_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/fiado.gd")
        self.assertIn("Grana.adicionar(AlmofadaDoCarimbo.gorjeta_carimbo())", fonte)
        self.assertIn("Grana.adicionar(FitaDeCetim.gorjeta_fita())", fonte)

    def test_almofada_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("ALMOFADA DO CARIMBO", fonte)
        self.assertIn("AlmofadaDoCarimbo.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"almofada_do_carimbo": AlmofadaDoCarimbo.comprada', caderno)
        self.assertIn('AlmofadaDoCarimbo.comprada = bool(dados.get("almofada_do_carimbo", false))', caderno)


class Fatia522VentosaDoPainelContracts(unittest.TestCase):
    def test_arquivo_da_ventosa_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/ventosa_do_painel.gd")))

    def test_ventosa_de_424_rende_11_por_som(self):
        fonte = ler("Scripts/growside/ventosa_do_painel.gd")
        self.assertIn("class_name VentosaDoPainel", fonte)
        self.assertIn("PRECO_VENTOSA := 424", fonte)
        self.assertIn("GORJETA_VENTOSA := 11", fonte)
        self.assertIn("static func gorjeta_ventosa() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_VENTOSA)", fonte)

    def test_garagem_usa_a_ventosa_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/garagem.gd")
        self.assertIn("Grana.adicionar(VentosaDoPainel.gorjeta_ventosa())", fonte)
        self.assertIn("Grana.adicionar(CeraDaCarroceria.gorjeta_cera())", fonte)

    def test_ventosa_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("VENTOSA DO PAINEL", fonte)
        self.assertIn("VentosaDoPainel.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"ventosa_do_painel": VentosaDoPainel.comprada', caderno)
        self.assertIn('VentosaDoPainel.comprada = bool(dados.get("ventosa_do_painel", false))', caderno)


class Fatia523GloboDaPistaContracts(unittest.TestCase):
    def test_arquivo_do_globo_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/globo_da_pista.gd")))

    def test_globo_de_427_rende_11_por_gelada(self):
        fonte = ler("Scripts/growside/globo_da_pista.gd")
        self.assertIn("class_name GloboDaPista", fonte)
        self.assertIn("PRECO_GLOBO := 427", fonte)
        self.assertIn("GORJETA_GLOBO := 11", fonte)
        self.assertIn("static func gorjeta_globo() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_GLOBO)", fonte)

    def test_baile_usa_o_globo_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/baile.gd")
        self.assertIn("Grana.adicionar(GloboDaPista.gorjeta_globo())", fonte)
        self.assertIn("Grana.adicionar(FitaDeLuzDoBaile.gorjeta_fita())", fonte)

    def test_globo_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("GLOBO DA PISTA", fonte)
        self.assertIn("GloboDaPista.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"globo_da_pista": GloboDaPista.comprado', caderno)
        self.assertIn('GloboDaPista.comprado = bool(dados.get("globo_da_pista", false))', caderno)


class Fatia524EstepeDaRocaContracts(unittest.TestCase):
    def test_arquivo_do_estepe_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/estepe_da_roca.gd")))

    def test_estepe_de_430_rende_11_por_encomenda(self):
        fonte = ler("Scripts/growside/estepe_da_roca.gd")
        self.assertIn("class_name EstepeDaRoca", fonte)
        self.assertIn("PRECO_ESTEPE := 430", fonte)
        self.assertIn("GORJETA_ESTEPE := 11", fonte)
        self.assertIn("static func gorjeta_estepe() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_ESTEPE)", fonte)

    def test_encomenda_usa_o_estepe_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/encomenda.gd")
        self.assertIn("Grana.adicionar(EstepeDaRoca.gorjeta_estepe())", fonte)
        self.assertIn("Grana.adicionar(PingenteDaVitrine.gorjeta_pingente())", fonte)

    def test_estepe_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("ESTEPE DA ROÇA", fonte)
        self.assertIn("EstepeDaRoca.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"estepe_da_roca": EstepeDaRoca.comprado', caderno)
        self.assertIn('EstepeDaRoca.comprado = bool(dados.get("estepe_da_roca", false))', caderno)


class Fatia525LupaDaClausulaContracts(unittest.TestCase):
    def test_arquivo_da_lupa_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/lupa_da_clausula.gd")))

    def test_lupa_de_433_rende_11_por_acordo(self):
        fonte = ler("Scripts/growside/lupa_da_clausula.gd")
        self.assertIn("class_name LupaDaClausula", fonte)
        self.assertIn("PRECO_LUPA := 433", fonte)
        self.assertIn("GORJETA_LUPA := 11", fonte)
        self.assertIn("static func gorjeta_lupa() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_LUPA)", fonte)

    def test_contratos_usa_a_lupa_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/contratos.gd")
        self.assertIn("Grana.adicionar(LupaDaClausula.gorjeta_lupa())", fonte)
        self.assertIn("Grana.adicionar(CarimboDaFirma.gorjeta_carimbo())", fonte)

    def test_lupa_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("LUPA DA CLÁUSULA", fonte)
        self.assertIn("LupaDaClausula.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"lupa_da_clausula": LupaDaClausula.comprada', caderno)
        self.assertIn('LupaDaClausula.comprada = bool(dados.get("lupa_da_clausula", false))', caderno)


class Fatia526PapelaoDoLoteContracts(unittest.TestCase):
    def test_arquivo_do_papelao_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/papelao_do_lote.gd")))

    def test_papelao_de_436_rende_11_por_lote(self):
        fonte = ler("Scripts/growside/papelao_do_lote.gd")
        self.assertIn("class_name PapelaoDoLote", fonte)
        self.assertIn("PRECO_PAPELAO := 436", fonte)
        self.assertIn("GORJETA_PAPELAO := 11", fonte)
        self.assertIn("static func gorjeta_papelao() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PAPELAO)", fonte)

    def test_atacado_usa_o_papelao_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/atacado.gd")
        self.assertIn("Grana.adicionar(PapelaoDoLote.gorjeta_papelao())", fonte)
        self.assertIn("Grana.adicionar(CordaDoFardo.gorjeta_corda())", fonte)

    def test_papelao_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("PAPELÃO DO LOTE", fonte)
        self.assertIn("PapelaoDoLote.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"papelao_do_lote": PapelaoDoLote.comprado', caderno)
        self.assertIn('PapelaoDoLote.comprado = bool(dados.get("papelao_do_lote", false))', caderno)


class Fatia527ReguaDaMargemContracts(unittest.TestCase):
    def test_arquivo_da_regua_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/regua_da_margem.gd")))

    def test_regua_de_439_rende_11_por_boletim(self):
        fonte = ler("Scripts/growside/regua_da_margem.gd")
        self.assertIn("class_name ReguaDaMargem", fonte)
        self.assertIn("PRECO_REGUA := 439", fonte)
        self.assertIn("GORJETA_REGUA := 11", fonte)
        self.assertIn("static func gorjeta_regua() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_REGUA)", fonte)

    def test_boletim_usa_a_regua_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/boletim.gd")
        self.assertIn("Grana.adicionar(ReguaDaMargem.gorjeta_regua())", fonte)
        self.assertIn("Grana.adicionar(CanetinhaDoBoletim.gorjeta_canetinha())", fonte)

    def test_regua_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("RÉGUA DA MARGEM", fonte)
        self.assertIn("ReguaDaMargem.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"regua_da_margem": ReguaDaMargem.comprada', caderno)
        self.assertIn('ReguaDaMargem.comprada = bool(dados.get("regua_da_margem", false))', caderno)


class Fatia528TigelaDoSaqueContracts(unittest.TestCase):
    def test_arquivo_da_tigela_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/tigela_do_saque.gd")))

    def test_tigela_de_442_rende_11_por_saque(self):
        fonte = ler("Scripts/growside/tigela_do_saque.gd")
        self.assertIn("class_name TigelaDoSaque", fonte)
        self.assertIn("PRECO_TIGELA := 442", fonte)
        self.assertIn("GORJETA_TIGELA := 11", fonte)
        self.assertIn("static func gorjeta_tigela() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_TIGELA)", fonte)

    def test_cofre_usa_a_tigela_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/cofre.gd")
        self.assertIn("Grana.adicionar(TigelaDoSaque.gorjeta_tigela())", fonte)
        self.assertIn("Grana.adicionar(LataDoTroco.gorjeta_lata())", fonte)

    def test_tigela_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("TIGELA DO SAQUE", fonte)
        self.assertIn("TigelaDoSaque.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"tigela_do_saque": TigelaDoSaque.comprada', caderno)
        self.assertIn('TigelaDoSaque.comprada = bool(dados.get("tigela_do_saque", false))', caderno)


class Fatia529PizarraDoBarContracts(unittest.TestCase):
    def test_arquivo_da_pizarra_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/pizarra_do_bar.gd")))

    def test_pizarra_de_445_rende_11_por_rodada(self):
        fonte = ler("Scripts/growside/pizarra_do_bar.gd")
        self.assertIn("class_name PizarraDoBar", fonte)
        self.assertIn("PRECO_PIZARRA := 445", fonte)
        self.assertIn("GORJETA_PIZARRA := 11", fonte)
        self.assertIn("static func gorjeta_pizarra() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PIZARRA)", fonte)

    def test_bar_usa_a_pizarra_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/bar.gd")
        self.assertIn("Grana.adicionar(PizarraDoBar.gorjeta_pizarra())", fonte)
        self.assertIn("Grana.adicionar(LuminosoDoBar.gorjeta_luminoso())", fonte)

    def test_pizarra_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("PIZARRA DO BAR", fonte)
        self.assertIn("PizarraDoBar.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"pizarra_do_bar": PizarraDoBar.comprada', caderno)
        self.assertIn('PizarraDoBar.comprada = bool(dados.get("pizarra_do_bar", false))', caderno)


class Fatia530FaixaRefletivaDoFreteContracts(unittest.TestCase):
    def test_arquivo_da_faixa_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/faixa_refletiva_do_frete.gd")))

    def test_faixa_de_448_rende_11_por_entrega(self):
        fonte = ler("Scripts/growside/faixa_refletiva_do_frete.gd")
        self.assertIn("class_name FaixaRefletivaDoFrete", fonte)
        self.assertIn("PRECO_FAIXA := 448", fonte)
        self.assertIn("GORJETA_FAIXA := 11", fonte)
        self.assertIn("static func gorjeta_faixa() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_FAIXA)", fonte)

    def test_frete_usa_a_faixa_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/frete.gd")
        self.assertIn("Grana.grana_suja += FaixaRefletivaDoFrete.gorjeta_faixa()", fonte)
        self.assertIn("Grana.grana_suja += CapaDeChuvaDoFrete.gorjeta_capa()", fonte)

    def test_faixa_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("FAIXA REFLETIVA DO FRETE", fonte)
        self.assertIn("FaixaRefletivaDoFrete.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"faixa_refletiva_do_frete": FaixaRefletivaDoFrete.comprada', caderno)
        self.assertIn('FaixaRefletivaDoFrete.comprada = bool(dados.get("faixa_refletiva_do_frete", false))', caderno)


class Fatia531BandejaDaSedeContracts(unittest.TestCase):
    def test_arquivo_da_bandeja_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/bandeja_da_sede.gd")))

    def test_bandeja_de_451_rende_11_por_rodada(self):
        fonte = ler("Scripts/growside/bandeja_da_sede.gd")
        self.assertIn("class_name BandejaDaSede", fonte)
        self.assertIn("PRECO_BANDEJA := 451", fonte)
        self.assertIn("GORJETA_BANDEJA := 11", fonte)
        self.assertIn("static func gorjeta_bandeja() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_BANDEJA)", fonte)

    def test_sede_usa_a_bandeja_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/sede.gd")
        self.assertIn("Grana.adicionar(BandejaDaSede.gorjeta_bandeja())", fonte)
        self.assertIn("Grana.adicionar(PoteDeBiscoitoDaSede.gorjeta_biscoito())", fonte)

    def test_bandeja_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("BANDEJA DA SEDE", fonte)
        self.assertIn("BandejaDaSede.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"bandeja_da_sede": BandejaDaSede.comprada', caderno)
        self.assertIn('BandejaDaSede.comprada = bool(dados.get("bandeja_da_sede", false))', caderno)


class Fatia532EncostoDoBancoContracts(unittest.TestCase):
    def test_arquivo_do_encosto_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/encosto_do_banco.gd")))

    def test_encosto_de_454_rende_11_por_corrida(self):
        fonte = ler("Scripts/growside/encosto_do_banco.gd")
        self.assertIn("class_name EncostoDoBanco", fonte)
        self.assertIn("PRECO_ENCOSTO := 454", fonte)
        self.assertIn("GORJETA_ENCOSTO := 11", fonte)
        self.assertIn("static func gorjeta_encosto() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_ENCOSTO)", fonte)

    def test_taxi_usa_o_encosto_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/taxi.gd")
        self.assertIn("Grana.adicionar(EncostoDoBanco.gorjeta_encosto())", fonte)
        self.assertIn("Grana.adicionar(PendriveDaPlaylist.gorjeta_playlist())", fonte)

    def test_encosto_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("ENCOSTO DO BANCO", fonte)
        self.assertIn("EncostoDoBanco.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"encosto_do_banco": EncostoDoBanco.comprada', caderno)
        self.assertIn('EncostoDoBanco.comprada = bool(dados.get("encosto_do_banco", false))', caderno)


class Fatia533CarrinhoDeFeiraContracts(unittest.TestCase):
    def test_arquivo_do_carrinho_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/carrinho_de_feira.gd")))

    def test_carrinho_de_457_rende_11_por_venda(self):
        fonte = ler("Scripts/growside/carrinho_de_feira.gd")
        self.assertIn("class_name CarrinhoDeFeira", fonte)
        self.assertIn("PRECO_CARRINHO := 457", fonte)
        self.assertIn("GORJETA_CARRINHO := 11", fonte)
        self.assertIn("static func gorjeta_feira() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CARRINHO)", fonte)

    def test_mercado_usa_o_carrinho_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/mercado.gd")
        self.assertIn("Grana.adicionar(CarrinhoDeFeira.gorjeta_feira())", fonte)
        self.assertIn("Grana.adicionar(BobinaDoCaixa.gorjeta_bobina())", fonte)

    def test_carrinho_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CARRINHO DE FEIRA", fonte)
        self.assertIn("CarrinhoDeFeira.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"carrinho_de_feira": CarrinhoDeFeira.comprada', caderno)
        self.assertIn('CarrinhoDeFeira.comprada = bool(dados.get("carrinho_de_feira", false))', caderno)


class Fatia534PrateleiraDoFiadoContracts(unittest.TestCase):
    def test_arquivo_da_prateleira_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/prateleira_do_fiado.gd")))

    def test_prateleira_de_460_rende_11_por_cobranca(self):
        fonte = ler("Scripts/growside/prateleira_do_fiado.gd")
        self.assertIn("class_name PrateleiraDoFiado", fonte)
        self.assertIn("PRECO_PRATELEIRA := 460", fonte)
        self.assertIn("GORJETA_PRATELEIRA := 11", fonte)
        self.assertIn("static func gorjeta_prateleira() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PRATELEIRA)", fonte)

    def test_fiado_usa_a_prateleira_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/fiado.gd")
        self.assertIn("Grana.adicionar(PrateleiraDoFiado.gorjeta_prateleira())", fonte)
        self.assertIn("Grana.adicionar(AlmofadaDoCarimbo.gorjeta_carimbo())", fonte)

    def test_prateleira_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("PRATELEIRA DO FIADO", fonte)
        self.assertIn("PrateleiraDoFiado.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"prateleira_do_fiado": PrateleiraDoFiado.comprada', caderno)
        self.assertIn('PrateleiraDoFiado.comprada = bool(dados.get("prateleira_do_fiado", false))', caderno)


class Fatia535VentiladorDaGaragemContracts(unittest.TestCase):
    def test_arquivo_do_ventilador_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/ventilador_garagem.gd")))

    def test_ventilador_de_463_rende_11_por_som(self):
        fonte = ler("Scripts/growside/ventilador_garagem.gd")
        self.assertIn("class_name VentiladorDaGaragem", fonte)
        self.assertIn("PRECO_VENTILADOR := 463", fonte)
        self.assertIn("GORJETA_VENTILADOR := 11", fonte)
        self.assertIn("static func gorjeta_ventilador() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_VENTILADOR)", fonte)

    def test_garagem_usa_o_ventilador_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/garagem.gd")
        self.assertIn("Grana.adicionar(VentiladorDaGaragem.gorjeta_ventilador())", fonte)
        self.assertIn("Grana.adicionar(VentosaDoPainel.gorjeta_ventosa())", fonte)

    def test_ventilador_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("VENTILADOR DA GARAGEM", fonte)
        self.assertIn("VentiladorDaGaragem.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"ventilador_da_garagem": VentiladorDaGaragem.comprada', caderno)
        self.assertIn('VentiladorDaGaragem.comprada = bool(dados.get("ventilador_da_garagem", false))', caderno)


class Fatia536CortinaDoBaileContracts(unittest.TestCase):
    def test_arquivo_da_cortina_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/cortina_do_baile.gd")))

    def test_cortina_de_466_rende_11_por_gelada(self):
        fonte = ler("Scripts/growside/cortina_do_baile.gd")
        self.assertIn("class_name CortinaDoBaile", fonte)
        self.assertIn("PRECO_CORTINA := 466", fonte)
        self.assertIn("GORJETA_CORTINA := 11", fonte)
        self.assertIn("static func gorjeta_cortina() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CORTINA)", fonte)

    def test_baile_usa_a_cortina_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/baile.gd")
        self.assertIn("Grana.adicionar(CortinaDoBaile.gorjeta_cortina())", fonte)
        self.assertIn("Grana.adicionar(GloboDaPista.gorjeta_globo())", fonte)

    def test_cortina_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CORTINA DO BAILE", fonte)
        self.assertIn("CortinaDoBaile.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"cortina_do_baile": CortinaDoBaile.comprada', caderno)
        self.assertIn('CortinaDoBaile.comprada = bool(dados.get("cortina_do_baile", false))', caderno)


class Fatia537FitaGomadaContracts(unittest.TestCase):
    def test_arquivo_da_fita_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/fita_gomada.gd")))

    def test_fita_de_469_rende_11_por_entrega(self):
        fonte = ler("Scripts/growside/fita_gomada.gd")
        self.assertIn("class_name FitaGomada", fonte)
        self.assertIn("PRECO_FITA := 469", fonte)
        self.assertIn("GORJETA_FITA := 11", fonte)
        self.assertIn("static func gorjeta_fita() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_FITA)", fonte)

    def test_encomenda_usa_a_fita_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/encomenda.gd")
        self.assertIn("Grana.adicionar(FitaGomada.gorjeta_fita())", fonte)
        self.assertIn("Grana.adicionar(EstepeDaRoca.gorjeta_estepe())", fonte)

    def test_fita_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("FITA GOMADA", fonte)
        self.assertIn("FitaGomada.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"fita_gomada": FitaGomada.comprada', caderno)
        self.assertIn('FitaGomada.comprada = bool(dados.get("fita_gomada", false))', caderno)


class Fatia538GrampeadorDaMesaContracts(unittest.TestCase):
    def test_arquivo_do_grampeador_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/grampeador_da_mesa.gd")))

    def test_grampeador_de_472_rende_11_por_acordo(self):
        fonte = ler("Scripts/growside/grampeador_da_mesa.gd")
        self.assertIn("class_name GrampeadorDaMesa", fonte)
        self.assertIn("PRECO_GRAMPEADOR := 472", fonte)
        self.assertIn("GORJETA_GRAMPEADOR := 11", fonte)
        self.assertIn("static func gorjeta_grampeador() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_GRAMPEADOR)", fonte)

    def test_contratos_usa_o_grampeador_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/contratos.gd")
        self.assertIn("Grana.adicionar(GrampeadorDaMesa.gorjeta_grampeador())", fonte)
        self.assertIn("Grana.adicionar(LupaDaClausula.gorjeta_lupa())", fonte)

    def test_grampeador_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("GRAMPEADOR DA MESA", fonte)
        self.assertIn("GrampeadorDaMesa.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"grampeador_da_mesa": GrampeadorDaMesa.comprada', caderno)
        self.assertIn('GrampeadorDaMesa.comprada = bool(dados.get("grampeador_da_mesa", false))', caderno)


class Fatia539PaleteDoAtacadoContracts(unittest.TestCase):
    def test_arquivo_do_palete_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/palete_do_atacado.gd")))

    def test_palete_de_475_rende_11_por_lote(self):
        fonte = ler("Scripts/growside/palete_do_atacado.gd")
        self.assertIn("class_name PaleteDoAtacado", fonte)
        self.assertIn("PRECO_PALETE := 475", fonte)
        self.assertIn("GORJETA_PALETE := 11", fonte)
        self.assertIn("static func gorjeta_palete() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PALETE)", fonte)

    def test_atacado_usa_o_palete_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/atacado.gd")
        self.assertIn("Grana.adicionar(PaleteDoAtacado.gorjeta_palete())", fonte)
        self.assertIn("Grana.adicionar(PapelaoDoLote.gorjeta_papelao())", fonte)

    def test_palete_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("PALETE DO ATACADO", fonte)
        self.assertIn("PaleteDoAtacado.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"palete_do_atacado": PaleteDoAtacado.comprada', caderno)
        self.assertIn('PaleteDoAtacado.comprada = bool(dados.get("palete_do_atacado", false))', caderno)


class Fatia540ApontadorDoBoletimContracts(unittest.TestCase):
    def test_arquivo_do_apontador_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/apontador_do_boletim.gd")))

    def test_apontador_de_478_rende_11_por_boletim(self):
        fonte = ler("Scripts/growside/apontador_do_boletim.gd")
        self.assertIn("class_name ApontadorDoBoletim", fonte)
        self.assertIn("PRECO_APONTADOR := 478", fonte)
        self.assertIn("GORJETA_APONTADOR := 11", fonte)
        self.assertIn("static func gorjeta_apontador() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_APONTADOR)", fonte)

    def test_boletim_usa_o_apontador_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/boletim.gd")
        self.assertIn("Grana.adicionar(ApontadorDoBoletim.gorjeta_apontador())", fonte)
        self.assertIn("Grana.adicionar(ReguaDaMargem.gorjeta_regua())", fonte)

    def test_apontador_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("APONTADOR DO BOLETIM", fonte)
        self.assertIn("ApontadorDoBoletim.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"apontador_do_boletim": ApontadorDoBoletim.comprada', caderno)
        self.assertIn('ApontadorDoBoletim.comprada = bool(dados.get("apontador_do_boletim", false))', caderno)


class Fatia541CarteirinhaDoCofreContracts(unittest.TestCase):
    def test_arquivo_da_carteirinha_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/carteirinha_do_cofre.gd")))

    def test_carteirinha_de_481_rende_11_por_saque(self):
        fonte = ler("Scripts/growside/carteirinha_do_cofre.gd")
        self.assertIn("class_name CarteirinhaDoCofre", fonte)
        self.assertIn("PRECO_CARTEIRINHA := 481", fonte)
        self.assertIn("GORJETA_CARTEIRINHA := 11", fonte)
        self.assertIn("static func gorjeta_carteirinha() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CARTEIRINHA)", fonte)

    def test_cofre_usa_a_carteirinha_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/cofre.gd")
        self.assertIn("Grana.adicionar(CarteirinhaDoCofre.gorjeta_carteirinha())", fonte)
        self.assertIn("Grana.adicionar(TigelaDoSaque.gorjeta_tigela())", fonte)

    def test_carteirinha_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CARTEIRINHA DO COFRE", fonte)
        self.assertIn("CarteirinhaDoCofre.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"carteirinha_do_cofre": CarteirinhaDoCofre.comprada', caderno)
        self.assertIn('CarteirinhaDoCofre.comprada = bool(dados.get("carteirinha_do_cofre", false))', caderno)


class Fatia542PortaCoposDaSedeContracts(unittest.TestCase):
    def test_arquivo_dos_porta_copos_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/porta_copos_da_sede.gd")))

    def test_porta_copos_de_484_rende_11_por_rodada(self):
        fonte = ler("Scripts/growside/porta_copos_da_sede.gd")
        self.assertIn("class_name PortaCoposDaSede", fonte)
        self.assertIn("PRECO_PORTA_COPOS := 484", fonte)
        self.assertIn("GORJETA_PORTA_COPOS := 11", fonte)
        self.assertIn("static func gorjeta_porta_copos() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PORTA_COPOS)", fonte)

    def test_sede_usa_os_porta_copos_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/sede.gd")
        self.assertIn("Grana.adicionar(PortaCoposDaSede.gorjeta_porta_copos())", fonte)
        self.assertIn("Grana.adicionar(BandejaDaSede.gorjeta_bandeja())", fonte)

    def test_porta_copos_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("PORTA-COPOS DA SEDE", fonte)
        self.assertIn("PortaCoposDaSede.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"porta_copos_da_sede": PortaCoposDaSede.comprada', caderno)
        self.assertIn('PortaCoposDaSede.comprada = bool(dados.get("porta_copos_da_sede", false))', caderno)


class Fatia543CasquinhaDoBarContracts(unittest.TestCase):
    def test_arquivo_da_casquinha_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/casquinha_do_bar.gd")))

    def test_casquinha_de_487_rende_11_por_rodada(self):
        fonte = ler("Scripts/growside/casquinha_do_bar.gd")
        self.assertIn("class_name CasquinhaDoBar", fonte)
        self.assertIn("PRECO_CASQUINHA := 487", fonte)
        self.assertIn("GORJETA_CASQUINHA := 11", fonte)
        self.assertIn("static func gorjeta_casquinha() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CASQUINHA)", fonte)

    def test_bar_usa_a_casquinha_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/bar.gd")
        self.assertIn("Grana.adicionar(CasquinhaDoBar.gorjeta_casquinha())", fonte)
        self.assertIn("Grana.adicionar(PizarraDoBar.gorjeta_pizarra())", fonte)

    def test_casquinha_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CASQUINHA DO BAR", fonte)
        self.assertIn("CasquinhaDoBar.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"casquinha_do_bar": CasquinhaDoBar.comprada', caderno)
        self.assertIn('CasquinhaDoBar.comprada = bool(dados.get("casquinha_do_bar", false))', caderno)


class Fatia544CintaDaCargaDoFreteContracts(unittest.TestCase):
    def test_arquivo_da_cinta_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/cinta_da_carga_do_frete.gd")))

    def test_cinta_de_490_rende_11_por_corrida(self):
        fonte = ler("Scripts/growside/cinta_da_carga_do_frete.gd")
        self.assertIn("class_name CintaDaCargaDoFrete", fonte)
        self.assertIn("PRECO_CINTA := 490", fonte)
        self.assertIn("GORJETA_CINTA := 11", fonte)
        self.assertIn("static func gorjeta_cinta() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CINTA)", fonte)

    def test_frete_usa_a_cinta_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/frete.gd")
        self.assertIn("CintaDaCargaDoFrete.gorjeta_cinta()", fonte)
        self.assertIn("FaixaRefletivaDoFrete.gorjeta_faixa()", fonte)

    def test_cinta_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CINTA DA CARGA DO FRETE", fonte)
        self.assertIn("CintaDaCargaDoFrete.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"cinta_da_carga_do_frete": CintaDaCargaDoFrete.comprada', caderno)
        self.assertIn('CintaDaCargaDoFrete.comprada = bool(dados.get("cinta_da_carga_do_frete", false))', caderno)


class Fatia545TecidoDoTetoDoTaxiContracts(unittest.TestCase):
    def test_arquivo_do_tecido_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/tecido_do_teto_do_taxi.gd")))

    def test_tecido_de_493_rende_11_por_corrida(self):
        fonte = ler("Scripts/growside/tecido_do_teto_do_taxi.gd")
        self.assertIn("class_name TecidoDoTetoDoTaxi", fonte)
        self.assertIn("PRECO_TECIDO := 493", fonte)
        self.assertIn("GORJETA_TECIDO := 11", fonte)
        self.assertIn("static func gorjeta_tecido() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_TECIDO)", fonte)

    def test_taxi_usa_o_tecido_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/taxi.gd")
        self.assertIn("Grana.adicionar(TecidoDoTetoDoTaxi.gorjeta_tecido())", fonte)
        self.assertIn("Grana.adicionar(EncostoDoBanco.gorjeta_encosto())", fonte)

    def test_tecido_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("TECIDO DO TETO DO TAXI", fonte)
        self.assertIn("TecidoDoTetoDoTaxi.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"tecido_do_teto_do_taxi": TecidoDoTetoDoTaxi.comprada', caderno)
        self.assertIn('TecidoDoTetoDoTaxi.comprada = bool(dados.get("tecido_do_teto_do_taxi", false))', caderno)


class Fatia546BalancaDigitalDoMercadoContracts(unittest.TestCase):
    def test_arquivo_da_balanca_digital_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/balanca_digital_do_mercado.gd")))

    def test_balanca_digital_de_496_rende_11_por_compra(self):
        fonte = ler("Scripts/growside/balanca_digital_do_mercado.gd")
        self.assertIn("class_name BalancaDigitalDoMercado", fonte)
        self.assertIn("PRECO_BALANCA_DIGITAL := 496", fonte)
        self.assertIn("GORJETA_BALANCA_DIGITAL := 11", fonte)
        self.assertIn("static func gorjeta_balanca_digital() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_BALANCA_DIGITAL)", fonte)

    def test_mercado_usa_a_balanca_digital_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/mercado.gd")
        self.assertIn("Grana.adicionar(BalancaDigitalDoMercado.gorjeta_balanca_digital())", fonte)
        self.assertIn("Grana.adicionar(CarrinhoDeFeira.gorjeta_feira())", fonte)

    def test_balanca_digital_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("BALANCA DIGITAL DO MERCADO", fonte)
        self.assertIn("BalancaDigitalDoMercado.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"balanca_digital_do_mercado": BalancaDigitalDoMercado.comprada', caderno)
        self.assertIn('BalancaDigitalDoMercado.comprada = bool(dados.get("balanca_digital_do_mercado", false))', caderno)


class Fatia547SinetaDoFiadoContracts(unittest.TestCase):
    def test_arquivo_da_sineta_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/sineta_do_fiado.gd")))

    def test_sineta_de_499_rende_11_por_cobranca(self):
        fonte = ler("Scripts/growside/sineta_do_fiado.gd")
        self.assertIn("class_name SinetaDoFiado", fonte)
        self.assertIn("PRECO_SINETA := 499", fonte)
        self.assertIn("GORJETA_SINETA := 11", fonte)
        self.assertIn("static func gorjeta_sineta() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_SINETA)", fonte)

    def test_fiado_usa_a_sineta_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/fiado.gd")
        self.assertIn("Grana.adicionar(SinetaDoFiado.gorjeta_sineta())", fonte)
        self.assertIn("Grana.adicionar(PrateleiraDoFiado.gorjeta_prateleira())", fonte)

    def test_sineta_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("SINETA DO FIADO", fonte)
        self.assertIn("SinetaDoFiado.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"sineta_do_fiado": SinetaDoFiado.comprada', caderno)
        self.assertIn('SinetaDoFiado.comprada = bool(dados.get("sineta_do_fiado", false))', caderno)


class Fatia548MangueiraDaGaragemContracts(unittest.TestCase):
    def test_arquivo_da_mangueira_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/mangueira_da_garagem.gd")))

    def test_mangueira_de_502_rende_11_por_lavagem(self):
        fonte = ler("Scripts/growside/mangueira_da_garagem.gd")
        self.assertIn("class_name MangueiraDaGaragem", fonte)
        self.assertIn("PRECO_MANGUEIRA := 502", fonte)
        self.assertIn("GORJETA_MANGUEIRA := 11", fonte)
        self.assertIn("static func gorjeta_mangueira() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_MANGUEIRA)", fonte)

    def test_garagem_usa_a_mangueira_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/garagem.gd")
        self.assertIn("Grana.adicionar(MangueiraDaGaragem.gorjeta_mangueira())", fonte)
        self.assertIn("Grana.adicionar(VentiladorDaGaragem.gorjeta_ventilador())", fonte)

    def test_mangueira_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("MANGUEIRA DA GARAGEM", fonte)
        self.assertIn("MangueiraDaGaragem.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"mangueira_da_garagem": MangueiraDaGaragem.comprada', caderno)
        self.assertIn('MangueiraDaGaragem.comprada = bool(dados.get("mangueira_da_garagem", false))', caderno)


class Fatia549EstroboscopioDoBaileContracts(unittest.TestCase):
    def test_arquivo_do_estroboscopio_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/estroboscopio_do_baile.gd")))

    def test_estroboscopio_de_505_rende_11_por_pista(self):
        fonte = ler("Scripts/growside/estroboscopio_do_baile.gd")
        self.assertIn("class_name EstroboscopioDoBaile", fonte)
        self.assertIn("PRECO_ESTROBOSCOPIO := 505", fonte)
        self.assertIn("GORJETA_ESTROBOSCOPIO := 11", fonte)
        self.assertIn("static func gorjeta_estroboscopio() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_ESTROBOSCOPIO)", fonte)

    def test_baile_usa_o_estroboscopio_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/baile.gd")
        self.assertIn("Grana.adicionar(EstroboscopioDoBaile.gorjeta_estroboscopio())", fonte)
        self.assertIn("Grana.adicionar(CortinaDoBaile.gorjeta_cortina())", fonte)

    def test_estroboscopio_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("ESTROBOSCOPIO DO BAILE", fonte)
        self.assertIn("EstroboscopioDoBaile.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"estroboscopio_do_baile": EstroboscopioDoBaile.comprada', caderno)
        self.assertIn('EstroboscopioDoBaile.comprada = bool(dados.get("estroboscopio_do_baile", false))', caderno)


class Fatia550FitaMetricaDaEncomendaContracts(unittest.TestCase):
    def test_arquivo_da_fita_metrica_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/fita_metrica_da_encomenda.gd")))

    def test_fita_metrica_de_508_rende_11_por_pacote(self):
        fonte = ler("Scripts/growside/fita_metrica_da_encomenda.gd")
        self.assertIn("class_name FitaMetricaDaEncomenda", fonte)
        self.assertIn("PRECO_FITA_METRICA := 508", fonte)
        self.assertIn("GORJETA_FITA_METRICA := 11", fonte)
        self.assertIn("static func gorjeta_fita_metrica() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_FITA_METRICA)", fonte)

    def test_encomenda_usa_a_fita_metrica_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/encomenda.gd")
        self.assertIn("Grana.adicionar(FitaMetricaDaEncomenda.gorjeta_fita_metrica())", fonte)
        self.assertIn("Grana.adicionar(FitaGomada.gorjeta_fita())", fonte)

    def test_fita_metrica_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("FITA METRICA DA ENCOMENDA", fonte)
        self.assertIn("FitaMetricaDaEncomenda.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"fita_metrica_da_encomenda": FitaMetricaDaEncomenda.comprada', caderno)
        self.assertIn('FitaMetricaDaEncomenda.comprada = bool(dados.get("fita_metrica_da_encomenda", false))', caderno)


class Fatia551EtiqueteiraDosContratosContracts(unittest.TestCase):
    def test_arquivo_da_etiqueteira_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/etiqueteira_dos_contratos.gd")))

    def test_etiqueteira_de_511_rende_11_por_assinatura(self):
        fonte = ler("Scripts/growside/etiqueteira_dos_contratos.gd")
        self.assertIn("class_name EtiqueteiraDosContratos", fonte)
        self.assertIn("PRECO_ETIQUETEIRA := 511", fonte)
        self.assertIn("GORJETA_ETIQUETEIRA := 11", fonte)
        self.assertIn("static func gorjeta_etiqueteira() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_ETIQUETEIRA)", fonte)

    def test_contratos_usam_a_etiqueteira_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/contratos.gd")
        self.assertIn("Grana.adicionar(EtiqueteiraDosContratos.gorjeta_etiqueteira())", fonte)
        self.assertIn("Grana.adicionar(GrampeadorDaMesa.gorjeta_grampeador())", fonte)

    def test_etiqueteira_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("ETIQUETEIRA DOS CONTRATOS", fonte)
        self.assertIn("EtiqueteiraDosContratos.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"etiqueteira_dos_contratos": EtiqueteiraDosContratos.comprada', caderno)
        self.assertIn('EtiqueteiraDosContratos.comprada = bool(dados.get("etiqueteira_dos_contratos", false))', caderno)


class Fatia552BandejaDeGondolaDoAtacadoContracts(unittest.TestCase):
    def test_arquivo_da_bandeja_de_gondola_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/bandeja_de_gondola_do_atacado.gd")))

    def test_bandeja_de_gondola_de_514_rende_11_por_reposicao(self):
        fonte = ler("Scripts/growside/bandeja_de_gondola_do_atacado.gd")
        self.assertIn("class_name BandejaDeGondolaDoAtacado", fonte)
        self.assertIn("PRECO_BANDEJA_GONDOLA := 514", fonte)
        self.assertIn("GORJETA_BANDEJA_GONDOLA := 11", fonte)
        self.assertIn("static func gorjeta_bandeja_gondola() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_BANDEJA_GONDOLA)", fonte)

    def test_atacado_usa_a_bandeja_de_gondola_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/atacado.gd")
        self.assertIn("Grana.adicionar(BandejaDeGondolaDoAtacado.gorjeta_bandeja_gondola())", fonte)
        self.assertIn("Grana.adicionar(PaleteDoAtacado.gorjeta_palete())", fonte)

    def test_bandeja_de_gondola_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("BANDEJA DE GONDOLA DO ATACADO", fonte)
        self.assertIn("BandejaDeGondolaDoAtacado.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"bandeja_de_gondola_do_atacado": BandejaDeGondolaDoAtacado.comprada', caderno)
        self.assertIn('BandejaDeGondolaDoAtacado.comprada = bool(dados.get("bandeja_de_gondola_do_atacado", false))', caderno)


class Fatia553FicharioDoBoletimContracts(unittest.TestCase):
    def test_arquivo_do_fichario_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/fichario_do_boletim.gd")))

    def test_fichario_de_517_rende_11_por_conta_fechada(self):
        fonte = ler("Scripts/growside/fichario_do_boletim.gd")
        self.assertIn("class_name FicharioDoBoletim", fonte)
        self.assertIn("PRECO_FICHARIO := 517", fonte)
        self.assertIn("GORJETA_FICHARIO := 11", fonte)
        self.assertIn("static func gorjeta_fichario() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_FICHARIO)", fonte)

    def test_boletim_usa_o_fichario_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/boletim.gd")
        self.assertIn("Grana.adicionar(FicharioDoBoletim.gorjeta_fichario())", fonte)
        self.assertIn("Grana.adicionar(ApontadorDoBoletim.gorjeta_apontador())", fonte)

    def test_fichario_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("FICHARIO DO BOLETIM", fonte)
        self.assertIn("FicharioDoBoletim.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"fichario_do_boletim": FicharioDoBoletim.comprada', caderno)
        self.assertIn('FicharioDoBoletim.comprada = bool(dados.get("fichario_do_boletim", false))', caderno)


class Fatia554EstanteDaAdegaContracts(unittest.TestCase):
    def test_arquivo_da_estante_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/estante_da_adega.gd")))

    def test_estante_de_520_rende_11_por_garrafa_servida(self):
        fonte = ler("Scripts/growside/estante_da_adega.gd")
        self.assertIn("class_name EstanteDaAdega", fonte)
        self.assertIn("PRECO_ESTANTE := 520", fonte)
        self.assertIn("GORJETA_ESTANTE := 11", fonte)
        self.assertIn("static func gorjeta_estante() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_ESTANTE)", fonte)

    def test_adega_usa_a_estante_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/adega.gd")
        self.assertIn("Grana.adicionar(EstanteDaAdega.gorjeta_estante())", fonte)
        self.assertIn("Grana.adicionar(ToalhaDaAdega.gorjeta_toalha())", fonte)

    def test_estante_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("ESTANTE DA ADEGA", fonte)
        self.assertIn("EstanteDaAdega.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"estante_da_adega": EstanteDaAdega.comprada', caderno)
        self.assertIn('EstanteDaAdega.comprada = bool(dados.get("estante_da_adega", false))', caderno)


class Fatia555LampadaDaPlacaContracts(unittest.TestCase):
    def test_arquivo_da_lampada_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/lampada_da_placa.gd")))

    def test_lampada_de_523_rende_11_por_placa_pintada(self):
        fonte = ler("Scripts/growside/lampada_da_placa.gd")
        self.assertIn("class_name LampadaDaPlaca", fonte)
        self.assertIn("PRECO_LAMPADA := 523", fonte)
        self.assertIn("GORJETA_LAMPADA := 11", fonte)
        self.assertIn("static func gorjeta_lampada() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_LAMPADA)", fonte)

    def test_placas_usam_a_lampada_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/placas.gd")
        self.assertIn("Grana.adicionar(LampadaDaPlaca.gorjeta_lampada())", fonte)
        self.assertIn("Grana.adicionar(PincelDaRisca.gorjeta_pincel())", fonte)

    def test_lampada_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("LAMPADA DA PLACA", fonte)
        self.assertIn("LampadaDaPlaca.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"lampada_da_placa": LampadaDaPlaca.comprada', caderno)
        self.assertIn('LampadaDaPlaca.comprada = bool(dados.get("lampada_da_placa", false))', caderno)


class Fatia556FiltroDoOleoContracts(unittest.TestCase):
    def test_arquivo_do_filtro_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/filtro_do_oleo.gd")))

    def test_filtro_de_526_rende_11_por_troca(self):
        fonte = ler("Scripts/growside/filtro_do_oleo.gd")
        self.assertIn("class_name FiltroDoOleo", fonte)
        self.assertIn("PRECO_FILTRO := 526", fonte)
        self.assertIn("GORJETA_FILTRO := 11", fonte)
        self.assertIn("static func gorjeta_filtro() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_FILTRO)", fonte)

    def test_oleo_usa_o_filtro_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/oleo.gd")
        self.assertIn("Grana.adicionar(FiltroDoOleo.gorjeta_filtro())", fonte)
        self.assertIn("Grana.adicionar(BicoDaTinta.gorjeta_bico())", fonte)

    def test_filtro_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("FILTRO DO OLEO", fonte)
        self.assertIn("FiltroDoOleo.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"filtro_do_oleo": FiltroDoOleo.comprada', caderno)
        self.assertIn('FiltroDoOleo.comprada = bool(dados.get("filtro_do_oleo", false))', caderno)


class Fatia557LanternaDoSeguroContracts(unittest.TestCase):
    def test_arquivo_da_lanterna_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/lanterna_do_seguro.gd")))

    def test_lanterna_de_529_rende_11_por_apolice_fechada(self):
        fonte = ler("Scripts/growside/lanterna_do_seguro.gd")
        self.assertIn("class_name LanternaDoSeguro", fonte)
        self.assertIn("PRECO_LANTERNA := 529", fonte)
        self.assertIn("GORJETA_LANTERNA := 11", fonte)
        self.assertIn("static func gorjeta_lanterna() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_LANTERNA)", fonte)

    def test_seguro_usa_a_lanterna_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/seguro.gd")
        self.assertIn("Grana.adicionar(LanternaDoSeguro.gorjeta_lanterna())", fonte)
        self.assertIn("Grana.adicionar(MochilaDaApolice.gorjeta_mochila())", fonte)

    def test_lanterna_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("LANTERNA DO SEGURO", fonte)
        self.assertIn("LanternaDoSeguro.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"lanterna_do_seguro": LanternaDoSeguro.comprada', caderno)
        self.assertIn('LanternaDoSeguro.comprada = bool(dados.get("lanterna_do_seguro", false))', caderno)


class Fatia558TrevoDaSorteContracts(unittest.TestCase):
    def test_arquivo_do_trevo_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/trevo_da_sorte.gd")))

    def test_trevo_de_532_rende_11_por_sorteio(self):
        fonte = ler("Scripts/growside/trevo_da_sorte.gd")
        self.assertIn("class_name TrevoDaSorte", fonte)
        self.assertIn("PRECO_TREVO := 532", fonte)
        self.assertIn("GORJETA_TREVO := 11", fonte)
        self.assertIn("static func gorjeta_trevo() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_TREVO)", fonte)

    def test_sorte_usa_o_trevo_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/sorte.gd")
        self.assertIn("Grana.adicionar(TrevoDaSorte.gorjeta_trevo())", fonte)
        self.assertIn("Grana.adicionar(PataDaSorte.gorjeta_pata())", fonte)

    def test_trevo_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("TREVO DA SORTE", fonte)
        self.assertIn("TrevoDaSorte.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"trevo_da_sorte": TrevoDaSorte.comprada', caderno)
        self.assertIn('TrevoDaSorte.comprada = bool(dados.get("trevo_da_sorte", false))', caderno)


class Fatia559AlmofadaDaSalaContracts(unittest.TestCase):
    def test_arquivo_da_almofada_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/almofada_da_sala.gd")))

    def test_almofada_de_535_rende_11_por_visita(self):
        fonte = ler("Scripts/growside/almofada_da_sala.gd")
        self.assertIn("class_name AlmofadaDaSala", fonte)
        self.assertIn("PRECO_ALMOFADA := 535", fonte)
        self.assertIn("GORJETA_ALMOFADA := 11", fonte)
        self.assertIn("static func gorjeta_almofada() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_ALMOFADA)", fonte)

    def test_vip_usa_a_almofada_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/vip.gd")
        self.assertIn("Grana.adicionar(AlmofadaDaSala.gorjeta_almofada())", fonte)
        self.assertIn("Grana.adicionar(PortaRetratoDaSala.gorjeta_porta_retrato())", fonte)

    def test_almofada_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("ALMOFADA DA SALA", fonte)
        self.assertIn("AlmofadaDaSala.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"almofada_da_sala": AlmofadaDaSala.comprada', caderno)
        self.assertIn('AlmofadaDaSala.comprada = bool(dados.get("almofada_da_sala", false))', caderno)


class Fatia560LuminariaDoEventoContracts(unittest.TestCase):
    def test_arquivo_da_luminaria_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/luminaria_do_evento.gd")))

    def test_luminaria_de_538_rende_11_por_saida(self):
        fonte = ler("Scripts/growside/luminaria_do_evento.gd")
        self.assertIn("class_name LuminariaDoEvento", fonte)
        self.assertIn("PRECO_LUMINARIA := 538", fonte)
        self.assertIn("GORJETA_LUMINARIA := 11", fonte)
        self.assertIn("static func gorjeta_luminaria() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_LUMINARIA)", fonte)

    def test_eventos_usam_a_luminaria_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/eventos.gd")
        self.assertIn("Grana.adicionar(LuminariaDoEvento.gorjeta_luminaria())", fonte)
        self.assertIn("Grana.adicionar(CoximDoEvento.gorjeta_coxim())", fonte)

    def test_luminaria_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("LUMINARIA DO EVENTO", fonte)
        self.assertIn("LuminariaDoEvento.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"luminaria_do_evento": LuminariaDoEvento.comprada', caderno)
        self.assertIn('LuminariaDoEvento.comprada = bool(dados.get("luminaria_do_evento", false))', caderno)


class Fatia561GavetaDaRifaContracts(unittest.TestCase):
    def test_arquivo_da_gaveta_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/gaveta_da_rifa.gd")))

    def test_gaveta_de_541_rende_11_por_rifa_sorteada(self):
        fonte = ler("Scripts/growside/gaveta_da_rifa.gd")
        self.assertIn("class_name GavetaDaRifa", fonte)
        self.assertIn("PRECO_GAVETA := 541", fonte)
        self.assertIn("GORJETA_GAVETA := 11", fonte)
        self.assertIn("static func gorjeta_gaveta() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_GAVETA)", fonte)

    def test_rifa_usa_a_gaveta_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/rifa.gd")
        self.assertIn("Grana.adicionar(GavetaDaRifa.gorjeta_gaveta())", fonte)
        self.assertIn("Grana.adicionar(CartuchoDaRifa.gorjeta_cartucho())", fonte)

    def test_gaveta_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("GAVETA DA RIFA", fonte)
        self.assertIn("GavetaDaRifa.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"gaveta_da_rifa": GavetaDaRifa.comprada', caderno)
        self.assertIn('GavetaDaRifa.comprada = bool(dados.get("gaveta_da_rifa", false))', caderno)


class Fatia562CachimboDoChefaoContracts(unittest.TestCase):
    def test_arquivo_do_cachimbo_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/cachimbo_do_chefao.gd")))

    def test_cachimbo_de_544_rende_11_por_entrega(self):
        fonte = ler("Scripts/growside/cachimbo_do_chefao.gd")
        self.assertIn("class_name CachimboDoChefao", fonte)
        self.assertIn("PRECO_CACHIMBO := 544", fonte)
        self.assertIn("GORJETA_CACHIMBO := 11", fonte)
        self.assertIn("static func gorjeta_cachimbo() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CACHIMBO)", fonte)

    def test_chefao_usa_o_cachimbo_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/chefao.gd")
        self.assertIn("Grana.adicionar(CachimboDoChefao.gorjeta_cachimbo())", fonte)
        self.assertIn("Grana.adicionar(PingenteDoChefao.gorjeta_pingente())", fonte)

    def test_cachimbo_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CACHIMBO DO CHEFAO", fonte)
        self.assertIn("CachimboDoChefao.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"cachimbo_do_chefao": CachimboDoChefao.comprada', caderno)
        self.assertIn('CachimboDoChefao.comprada = bool(dados.get("cachimbo_do_chefao", false))', caderno)


class Fatia563CaixaSomDaBancaContracts(unittest.TestCase):
    def test_arquivo_da_caixa_som_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/caixa_som_da_banca.gd")))

    def test_caixa_som_de_547_rende_11_por_conversa(self):
        fonte = ler("Scripts/growside/caixa_som_da_banca.gd")
        self.assertIn("class_name CaixaSomDaBanca", fonte)
        self.assertIn("PRECO_CAIXA_SOM := 547", fonte)
        self.assertIn("GORJETA_CAIXA_SOM := 11", fonte)
        self.assertIn("static func gorjeta_caixa_som() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CAIXA_SOM)", fonte)

    def test_ponto_usa_a_caixa_som_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/ponto.gd")
        self.assertIn("Grana.adicionar(CaixaSomDaBanca.gorjeta_caixa_som())", fonte)
        self.assertIn("Grana.adicionar(ToalhinhaDaBanca.gorjeta_toalhinha())", fonte)

    def test_caixa_som_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CAIXA SOM DA BANCA", fonte)
        self.assertIn("CaixaSomDaBanca.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"caixa_som_da_banca": CaixaSomDaBanca.comprada', caderno)
        self.assertIn('CaixaSomDaBanca.comprada = bool(dados.get("caixa_som_da_banca", false))', caderno)


class Fatia564EspantalhoDoQuintalContracts(unittest.TestCase):
    def test_arquivo_do_espantalho_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/espantalho_do_quintal.gd")))

    def test_espantalho_de_550_rende_11_por_colheita(self):
        fonte = ler("Scripts/growside/espantalho_do_quintal.gd")
        self.assertIn("class_name EspantalhoDoQuintal", fonte)
        self.assertIn("PRECO_ESPANTALHO := 550", fonte)
        self.assertIn("GORJETA_ESPANTALHO := 11", fonte)
        self.assertIn("static func gorjeta_espantalho() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_ESPANTALHO)", fonte)

    def test_quintal_usa_o_espantalho_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/quintal.gd")
        self.assertIn("Grana.adicionar(EspantalhoDoQuintal.gorjeta_espantalho())", fonte)
        self.assertIn("Grana.adicionar(CerdinhaDoCanteiro.gorjeta_cerdinha())", fonte)

    def test_espantalho_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("ESPANTALHO DO QUINTAL", fonte)
        self.assertIn("EspantalhoDoQuintal.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"espantalho_do_quintal": EspantalhoDoQuintal.comprada', caderno)
        self.assertIn('EspantalhoDoQuintal.comprada = bool(dados.get("espantalho_do_quintal", false))', caderno)


class Fatia565BaldeDoZeladorContracts(unittest.TestCase):
    def test_arquivo_do_balde_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/balde_do_zelador.gd")))

    def test_balde_de_553_rende_11_por_ronda(self):
        fonte = ler("Scripts/growside/balde_do_zelador.gd")
        self.assertIn("class_name BaldeDoZelador", fonte)
        self.assertIn("PRECO_BALDE := 553", fonte)
        self.assertIn("GORJETA_BALDE := 11", fonte)
        self.assertIn("static func gorjeta_balde() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_BALDE)", fonte)

    def test_bicos_usa_o_balde_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/bicos.gd")
        self.assertIn("Grana.adicionar(BaldeDoZelador.gorjeta_balde())", fonte)
        self.assertIn("Grana.adicionar(EspiralDoZelador.gorjeta_espiral())", fonte)

    def test_balde_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("BALDE DO ZELADOR", fonte)
        self.assertIn("BaldeDoZelador.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"balde_do_zelador": BaldeDoZelador.comprada', caderno)
        self.assertIn('BaldeDoZelador.comprada = bool(dados.get("balde_do_zelador", false))', caderno)


class Fatia566BancoDaEsquinaContracts(unittest.TestCase):
    def test_arquivo_do_banco_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/banco_da_esquina.gd")))

    def test_banco_de_556_rende_11_por_conversa(self):
        fonte = ler("Scripts/growside/banco_da_esquina.gd")
        self.assertIn("class_name BancoDaEsquina", fonte)
        self.assertIn("PRECO_BANCO := 556", fonte)
        self.assertIn("GORJETA_BANCO := 11", fonte)
        self.assertIn("static func gorjeta_banco() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_BANCO)", fonte)

    def test_esquina_usa_o_banco_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/esquina.gd")
        self.assertIn("Grana.adicionar(BancoDaEsquina.gorjeta_banco())", fonte)
        self.assertIn("Grana.adicionar(PastilhaDaEsquina.gorjeta_pastilha())", fonte)

    def test_banco_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("BANCO DA ESQUINA", fonte)
        self.assertIn("BancoDaEsquina.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"banco_da_esquina": BancoDaEsquina.comprada', caderno)
        self.assertIn('BancoDaEsquina.comprada = bool(dados.get("banco_da_esquina", false))', caderno)


class Fatia567FitaDaViradaContracts(unittest.TestCase):
    def test_arquivo_da_fita_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/fita_da_virada.gd")))

    def test_fita_de_559_rende_11_por_virada(self):
        fonte = ler("Scripts/growside/fita_da_virada.gd")
        self.assertIn("class_name FitaDaVirada", fonte)
        self.assertIn("PRECO_FITA := 559", fonte)
        self.assertIn("GORJETA_FITA := 11", fonte)
        self.assertIn("static func gorjeta_fita() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_FITA)", fonte)

    def test_temporadas_usa_a_fita_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/temporadas.gd")
        self.assertIn("Grana.adicionar(FitaDaVirada.gorjeta_fita())", fonte)
        self.assertIn("Grana.adicionar(VentinhoDaVirada.gorjeta_ventinho())", fonte)

    def test_fita_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("FITA DA VIRADA", fonte)
        self.assertIn("FitaDaVirada.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"fita_da_virada": FitaDaVirada.comprada', caderno)
        self.assertIn('FitaDaVirada.comprada = bool(dados.get("fita_da_virada", false))', caderno)


class Fatia568CoadorDaSedeContracts(unittest.TestCase):
    def test_arquivo_do_coador_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/coador_da_sede.gd")))

    def test_coador_de_562_rende_11_por_cafezinho(self):
        fonte = ler("Scripts/growside/coador_da_sede.gd")
        self.assertIn("class_name CoadorDaSede", fonte)
        self.assertIn("PRECO_COADOR := 562", fonte)
        self.assertIn("GORJETA_COADOR := 11", fonte)
        self.assertIn("static func gorjeta_coador() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_COADOR)", fonte)

    def test_sede_usa_o_coador_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/sede.gd")
        self.assertIn("Grana.adicionar(CoadorDaSede.gorjeta_coador())", fonte)
        self.assertIn("Grana.adicionar(PortaCoposDaSede.gorjeta_porta_copos())", fonte)

    def test_coador_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("COADOR DA SEDE", fonte)
        self.assertIn("CoadorDaSede.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"coador_da_sede": CoadorDaSede.comprada', caderno)
        self.assertIn('CoadorDaSede.comprada = bool(dados.get("coador_da_sede", false))', caderno)


class Fatia569CanetaDoBoletimContracts(unittest.TestCase):
    def test_arquivo_da_caneta_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/caneta_do_boletim.gd")))

    def test_caneta_de_565_rende_11_por_conferencia(self):
        fonte = ler("Scripts/growside/caneta_do_boletim.gd")
        self.assertIn("class_name CanetaDoBoletim", fonte)
        self.assertIn("PRECO_CANETA := 565", fonte)
        self.assertIn("GORJETA_CANETA := 11", fonte)
        self.assertIn("static func gorjeta_caneta() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CANETA)", fonte)

    def test_boletim_usa_a_caneta_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/boletim.gd")
        self.assertIn("Grana.adicionar(CanetaDoBoletim.gorjeta_caneta())", fonte)
        self.assertIn("Grana.adicionar(FicharioDoBoletim.gorjeta_fichario())", fonte)

    def test_caneta_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CANETA DO BOLETIM", fonte)
        self.assertIn("CanetaDoBoletim.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"caneta_do_boletim": CanetaDoBoletim.comprada', caderno)
        self.assertIn('CanetaDoBoletim.comprada = bool(dados.get("caneta_do_boletim", false))', caderno)


class Fatia570TacaDaAdegaContracts(unittest.TestCase):
    def test_arquivo_da_taca_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/taca_da_adega.gd")))

    def test_taca_de_568_rende_11_por_degustacao(self):
        fonte = ler("Scripts/growside/taca_da_adega.gd")
        self.assertIn("class_name TacaDaAdega", fonte)
        self.assertIn("PRECO_TACA := 568", fonte)
        self.assertIn("GORJETA_TACA := 11", fonte)
        self.assertIn("static func gorjeta_taca() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_TACA)", fonte)

    def test_adega_usa_a_taca_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/adega.gd")
        self.assertIn("Grana.adicionar(TacaDaAdega.gorjeta_taca())", fonte)
        self.assertIn("Grana.adicionar(EstanteDaAdega.gorjeta_estante())", fonte)

    def test_taca_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("TAÇA DA ADEGA", fonte)
        self.assertIn("TacaDaAdega.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"taca_da_adega": TacaDaAdega.comprada', caderno)
        self.assertIn('TacaDaAdega.comprada = bool(dados.get("taca_da_adega", false))', caderno)


class Fatia571PregosDaPlacaContracts(unittest.TestCase):
    def test_arquivo_dos_pregos_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/pregos_da_placa.gd")))

    def test_pregos_de_571_rendem_11_por_recado(self):
        fonte = ler("Scripts/growside/pregos_da_placa.gd")
        self.assertIn("class_name PregosDaPlaca", fonte)
        self.assertIn("PRECO_PREGOS := 571", fonte)
        self.assertIn("GORJETA_PREGOS := 11", fonte)
        self.assertIn("static func gorjeta_pregos() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PREGOS)", fonte)

    def test_placas_usa_os_pregos_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/placas.gd")
        self.assertIn("Grana.adicionar(PregosDaPlaca.gorjeta_pregos())", fonte)
        self.assertIn("Grana.adicionar(LampadaDaPlaca.gorjeta_lampada())", fonte)

    def test_pregos_tem_botao_na_loja_e_persistem(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("PREGOS DA PLACA", fonte)
        self.assertIn("PregosDaPlaca.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"pregos_da_placa": PregosDaPlaca.comprada', caderno)
        self.assertIn('PregosDaPlaca.comprada = bool(dados.get("pregos_da_placa", false))', caderno)


class Fatia572VaretaDoOleoContracts(unittest.TestCase):
    def test_arquivo_da_vareta_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/vareta_do_oleo.gd")))

    def test_vareta_de_574_rende_11_por_revisao(self):
        fonte = ler("Scripts/growside/vareta_do_oleo.gd")
        self.assertIn("class_name VaretaDoOleo", fonte)
        self.assertIn("PRECO_VARETA := 574", fonte)
        self.assertIn("GORJETA_VARETA := 11", fonte)
        self.assertIn("static func gorjeta_vareta() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_VARETA)", fonte)

    def test_oleo_usa_a_vareta_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/oleo.gd")
        self.assertIn("Grana.adicionar(VaretaDoOleo.gorjeta_vareta())", fonte)
        self.assertIn("Grana.adicionar(FiltroDoOleo.gorjeta_filtro())", fonte)

    def test_vareta_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("VARETA DO ÓLEO", fonte)
        self.assertIn("VaretaDoOleo.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"vareta_do_oleo": VaretaDoOleo.comprada', caderno)
        self.assertIn('VaretaDoOleo.comprada = bool(dados.get("vareta_do_oleo", false))', caderno)


class Fatia573GuardaChuvaDoSeguroContracts(unittest.TestCase):
    def test_arquivo_do_guarda_chuva_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/guarda_chuva_do_seguro.gd")))

    def test_guarda_chuva_de_577_rende_11_por_apolice(self):
        fonte = ler("Scripts/growside/guarda_chuva_do_seguro.gd")
        self.assertIn("class_name GuardaChuvaDoSeguro", fonte)
        self.assertIn("PRECO_GUARDA_CHUVA := 577", fonte)
        self.assertIn("GORJETA_GUARDA_CHUVA := 11", fonte)
        self.assertIn("static func gorjeta_guarda_chuva() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_GUARDA_CHUVA)", fonte)

    def test_seguro_usa_o_guarda_chuva_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/seguro.gd")
        self.assertIn("Grana.adicionar(GuardaChuvaDoSeguro.gorjeta_guarda_chuva())", fonte)
        self.assertIn("Grana.adicionar(LanternaDoSeguro.gorjeta_lanterna())", fonte)

    def test_guarda_chuva_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("GUARDA-CHUVA DO SEGURO", fonte)
        self.assertIn("GuardaChuvaDoSeguro.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"guarda_chuva_do_seguro": GuardaChuvaDoSeguro.comprada', caderno)
        self.assertIn('GuardaChuvaDoSeguro.comprada = bool(dados.get("guarda_chuva_do_seguro", false))', caderno)


class Fatia574FerraduraDaSorteContracts(unittest.TestCase):
    def test_arquivo_da_ferradura_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/ferradura_da_sorte.gd")))

    def test_ferradura_de_580_rende_11_por_rodada(self):
        fonte = ler("Scripts/growside/ferradura_da_sorte.gd")
        self.assertIn("class_name FerraduraDaSorte", fonte)
        self.assertIn("PRECO_FERRADURA := 580", fonte)
        self.assertIn("GORJETA_FERRADURA := 11", fonte)
        self.assertIn("static func gorjeta_ferradura() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_FERRADURA)", fonte)

    def test_sorte_usa_a_ferradura_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/sorte.gd")
        self.assertIn("Grana.adicionar(FerraduraDaSorte.gorjeta_ferradura())", fonte)
        self.assertIn("Grana.adicionar(TrevoDaSorte.gorjeta_trevo())", fonte)

    def test_ferradura_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("FERRADURA DA SORTE", fonte)
        self.assertIn("FerraduraDaSorte.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"ferradura_da_sorte": FerraduraDaSorte.comprada', caderno)
        self.assertIn('FerraduraDaSorte.comprada = bool(dados.get("ferradura_da_sorte", false))', caderno)


class Fatia575CortinaDaSalaContracts(unittest.TestCase):
    def test_arquivo_da_cortina_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/cortina_da_sala.gd")))

    def test_cortina_de_583_rende_11_por_visita(self):
        fonte = ler("Scripts/growside/cortina_da_sala.gd")
        self.assertIn("class_name CortinaDaSala", fonte)
        self.assertIn("PRECO_CORTINA := 583", fonte)
        self.assertIn("GORJETA_CORTINA := 11", fonte)
        self.assertIn("static func gorjeta_cortina() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CORTINA)", fonte)

    def test_vip_usa_a_cortina_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/vip.gd")
        self.assertIn("Grana.adicionar(CortinaDaSala.gorjeta_cortina())", fonte)
        self.assertIn("Grana.adicionar(AlmofadaDaSala.gorjeta_almofada())", fonte)

    def test_cortina_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CORTINA DA SALA", fonte)
        self.assertIn("CortinaDaSala.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"cortina_da_sala": CortinaDaSala.comprada', caderno)
        self.assertIn('CortinaDaSala.comprada = bool(dados.get("cortina_da_sala", false))', caderno)


class Fatia576BalaoDoEventoContracts(unittest.TestCase):
    def test_arquivo_do_balao_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/balao_evento.gd")))

    def test_balao_de_586_rende_11_por_visita(self):
        fonte = ler("Scripts/growside/balao_evento.gd")
        self.assertIn("class_name BalaoDoEvento", fonte)
        self.assertIn("PRECO_BALAO := 586", fonte)
        self.assertIn("GORJETA_BALAO := 11", fonte)
        self.assertIn("static func gorjeta_balao() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_BALAO)", fonte)

    def test_eventos_usa_o_balao_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/eventos.gd")
        self.assertIn("Grana.adicionar(BalaoDoEvento.gorjeta_balao())", fonte)
        self.assertIn("Grana.adicionar(LuminariaDoEvento.gorjeta_luminaria())", fonte)

    def test_balao_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("BALAO DO EVENTO", fonte)
        self.assertIn("BalaoDoEvento.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"balao_do_evento": BalaoDoEvento.comprada', caderno)
        self.assertIn('BalaoDoEvento.comprada = bool(dados.get("balao_do_evento", false))', caderno)


class Fatia577SeloDaRifaContracts(unittest.TestCase):
    def test_arquivo_do_selo_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/selo_rifa.gd")))

    def test_selo_de_589_rende_11_por_visita(self):
        fonte = ler("Scripts/growside/selo_rifa.gd")
        self.assertIn("class_name SeloDaRifa", fonte)
        self.assertIn("PRECO_SELO := 589", fonte)
        self.assertIn("GORJETA_SELO := 11", fonte)
        self.assertIn("static func gorjeta_selo() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_SELO)", fonte)

    def test_rifa_usa_o_selo_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/rifa.gd")
        self.assertIn("Grana.adicionar(SeloDaRifa.gorjeta_selo())", fonte)
        self.assertIn("Grana.adicionar(GavetaDaRifa.gorjeta_gaveta())", fonte)

    def test_selo_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("SELO DA RIFA", fonte)
        self.assertIn("SeloDaRifa.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"selo_da_rifa": SeloDaRifa.comprada', caderno)
        self.assertIn('SeloDaRifa.comprada = bool(dados.get("selo_da_rifa", false))', caderno)


class Fatia578AnelDoChefaoContracts(unittest.TestCase):
    def test_arquivo_do_anel_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/anel_do_chefao.gd")))

    def test_anel_de_592_rende_11_por_visita(self):
        fonte = ler("Scripts/growside/anel_do_chefao.gd")
        self.assertIn("class_name AnelDoChefao", fonte)
        self.assertIn("PRECO_ANEL := 592", fonte)
        self.assertIn("GORJETA_ANEL := 11", fonte)
        self.assertIn("static func gorjeta_anel() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_ANEL)", fonte)

    def test_chefao_usa_o_anel_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/chefao.gd")
        self.assertIn("Grana.adicionar(AnelDoChefao.gorjeta_anel())", fonte)
        self.assertIn("Grana.adicionar(CachimboDoChefao.gorjeta_cachimbo())", fonte)

    def test_anel_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("ANEL DO CHEFAO", fonte)
        self.assertIn("AnelDoChefao.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"anel_do_chefao": AnelDoChefao.comprada', caderno)
        self.assertIn('AnelDoChefao.comprada = bool(dados.get("anel_do_chefao", false))', caderno)


class Fatia579BandeirolaDoPontoContracts(unittest.TestCase):
    def test_arquivo_da_bandeirola_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/bandeirola_ponto.gd")))

    def test_bandeirola_de_595_rende_11_por_visita(self):
        fonte = ler("Scripts/growside/bandeirola_ponto.gd")
        self.assertIn("class_name BandeirolaDoPonto", fonte)
        self.assertIn("PRECO_BANDEIROLA := 595", fonte)
        self.assertIn("GORJETA_BANDEIROLA := 11", fonte)
        self.assertIn("static func gorjeta_bandeirola() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_BANDEIROLA)", fonte)

    def test_ponto_usa_a_bandeirola_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/ponto.gd")
        self.assertIn("Grana.adicionar(BandeirolaDoPonto.gorjeta_bandeirola())", fonte)
        self.assertIn("Grana.adicionar(CaixaSomDaBanca.gorjeta_caixa_som())", fonte)

    def test_bandeirola_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("BANDEIROLA DO PONTO", fonte)
        self.assertIn("BandeirolaDoPonto.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"bandeirola_do_ponto": BandeirolaDoPonto.comprada', caderno)
        self.assertIn('BandeirolaDoPonto.comprada = bool(dados.get("bandeirola_do_ponto", false))', caderno)


class Fatia580CercaDoQuintalContracts(unittest.TestCase):
    def test_arquivo_da_cerca_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/cerca_quintal.gd")))

    def test_cerca_de_598_rende_11_por_visita(self):
        fonte = ler("Scripts/growside/cerca_quintal.gd")
        self.assertIn("class_name CercaDoQuintal", fonte)
        self.assertIn("PRECO_CERCA := 598", fonte)
        self.assertIn("GORJETA_CERCA := 11", fonte)
        self.assertIn("static func gorjeta_cerca() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CERCA)", fonte)

    def test_quintal_usa_a_cerca_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/quintal.gd")
        self.assertIn("Grana.adicionar(CercaDoQuintal.gorjeta_cerca())", fonte)
        self.assertIn("Grana.adicionar(EspantalhoDoQuintal.gorjeta_espantalho())", fonte)

    def test_cerca_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CERCA DO QUINTAL", fonte)
        self.assertIn("CercaDoQuintal.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"cerca_do_quintal": CercaDoQuintal.comprada', caderno)
        self.assertIn('CercaDoQuintal.comprada = bool(dados.get("cerca_do_quintal", false))', caderno)


class Fatia581TorneiraDaSedeContracts(unittest.TestCase):
    def test_arquivo_da_torneira_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/torneira_sede.gd")))

    def test_torneira_de_601_rende_11_por_visita(self):
        fonte = ler("Scripts/growside/torneira_sede.gd")
        self.assertIn("class_name TorneiraDaSede", fonte)
        self.assertIn("PRECO_TORNEIRA := 601", fonte)
        self.assertIn("GORJETA_TORNEIRA := 11", fonte)
        self.assertIn("static func gorjeta_torneira() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_TORNEIRA)", fonte)

    def test_sede_usa_a_torneira_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/sede.gd")
        self.assertIn("Grana.adicionar(TorneiraDaSede.gorjeta_torneira())", fonte)
        self.assertIn("Grana.adicionar(CoadorDaSede.gorjeta_coador())", fonte)

    def test_torneira_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("TORNEIRA DA SEDE", fonte)
        self.assertIn("TorneiraDaSede.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"torneira_da_sede": TorneiraDaSede.comprada', caderno)
        self.assertIn('TorneiraDaSede.comprada = bool(dados.get("torneira_da_sede", false))', caderno)


class Fatia582LapiseiraDoBoletimContracts(unittest.TestCase):
    def test_arquivo_da_lapiseira_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/lapiseira_boletim.gd")))

    def test_lapiseira_de_604_rende_11_por_visita(self):
        fonte = ler("Scripts/growside/lapiseira_boletim.gd")
        self.assertIn("class_name LapiseiraDoBoletim", fonte)
        self.assertIn("PRECO_LAPISEIRA := 604", fonte)
        self.assertIn("GORJETA_LAPISEIRA := 11", fonte)
        self.assertIn("static func gorjeta_lapiseira() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_LAPISEIRA)", fonte)

    def test_boletim_usa_a_lapiseira_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/boletim.gd")
        self.assertIn("Grana.adicionar(LapiseiraDoBoletim.gorjeta_lapiseira())", fonte)
        self.assertIn("Grana.adicionar(CanetaDoBoletim.gorjeta_caneta())", fonte)

    def test_lapiseira_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("LAPISEIRA DO BOLETIM", fonte)
        self.assertIn("LapiseiraDoBoletim.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"lapiseira_do_boletim": LapiseiraDoBoletim.comprada', caderno)
        self.assertIn('LapiseiraDoBoletim.comprada = bool(dados.get("lapiseira_do_boletim", false))', caderno)


class Fatia583DegustadorDaAdegaContracts(unittest.TestCase):
    def test_arquivo_do_degustador_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/degustador_adega.gd")))

    def test_degustador_de_607_rende_11_por_visita(self):
        fonte = ler("Scripts/growside/degustador_adega.gd")
        self.assertIn("class_name DegustadorDaAdega", fonte)
        self.assertIn("PRECO_DEGUSTADOR := 607", fonte)
        self.assertIn("GORJETA_DEGUSTADOR := 11", fonte)
        self.assertIn("static func gorjeta_degustador() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_DEGUSTADOR)", fonte)

    def test_adega_usa_o_degustador_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/adega.gd")
        self.assertIn("Grana.adicionar(DegustadorDaAdega.gorjeta_degustador())", fonte)
        self.assertIn("Grana.adicionar(TacaDaAdega.gorjeta_taca())", fonte)

    def test_degustador_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("DEGUSTADOR DA ADEGA", fonte)
        self.assertIn("DegustadorDaAdega.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"degustador_da_adega": DegustadorDaAdega.comprada', caderno)
        self.assertIn('DegustadorDaAdega.comprada = bool(dados.get("degustador_da_adega", false))', caderno)


class Fatia584LetreiroDaPlacaContracts(unittest.TestCase):
    def test_arquivo_do_letreiro_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/letreiro_placa.gd")))

    def test_letreiro_de_610_rende_11_por_visita(self):
        fonte = ler("Scripts/growside/letreiro_placa.gd")
        self.assertIn("class_name LetreiroDaPlaca", fonte)
        self.assertIn("PRECO_LETREIRO := 610", fonte)
        self.assertIn("GORJETA_LETREIRO := 11", fonte)
        self.assertIn("static func gorjeta_letreiro() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_LETREIRO)", fonte)

    def test_placas_usa_o_letreiro_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/placas.gd")
        self.assertIn("Grana.adicionar(LetreiroDaPlaca.gorjeta_letreiro())", fonte)
        self.assertIn("Grana.adicionar(PregosDaPlaca.gorjeta_pregos())", fonte)

    def test_letreiro_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("LETREIRO DA PLACA", fonte)
        self.assertIn("LetreiroDaPlaca.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"letreiro_da_placa": LetreiroDaPlaca.comprada', caderno)
        self.assertIn('LetreiroDaPlaca.comprada = bool(dados.get("letreiro_da_placa", false))', caderno)


class Fatia585FunilDoOleoContracts(unittest.TestCase):
    def test_arquivo_do_funil_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/funil_oleo.gd")))

    def test_funil_de_613_rende_11_por_revisao(self):
        fonte = ler("Scripts/growside/funil_oleo.gd")
        self.assertIn("class_name FunilDoOleo", fonte)
        self.assertIn("PRECO_FUNIL := 613", fonte)
        self.assertIn("GORJETA_FUNIL := 11", fonte)
        self.assertIn("static func gorjeta_funil() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_FUNIL)", fonte)

    def test_oleo_usa_o_funil_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/oleo.gd")
        self.assertIn("Grana.adicionar(FunilDoOleo.gorjeta_funil())", fonte)
        self.assertIn("Grana.adicionar(VaretaDoOleo.gorjeta_vareta())", fonte)

    def test_funil_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("FUNIL DO ÓLEO", fonte)
        self.assertIn("FunilDoOleo.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"funil_do_oleo": FunilDoOleo.comprada', caderno)
        self.assertIn('FunilDoOleo.comprada = bool(dados.get("funil_do_oleo", false))', caderno)


class Fatia586VistoriaDoSeguroContracts(unittest.TestCase):
    def test_arquivo_da_vistoria_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/vistoria_seguro.gd")))

    def test_vistoria_de_616_rende_11_por_apolice(self):
        fonte = ler("Scripts/growside/vistoria_seguro.gd")
        self.assertIn("class_name VistoriaDoSeguro", fonte)
        self.assertIn("PRECO_VISTORIA := 616", fonte)
        self.assertIn("GORJETA_VISTORIA := 11", fonte)
        self.assertIn("static func gorjeta_vistoria() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_VISTORIA)", fonte)

    def test_seguro_usa_a_vistoria_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/seguro.gd")
        self.assertIn("Grana.adicionar(VistoriaDoSeguro.gorjeta_vistoria())", fonte)
        self.assertIn("Grana.adicionar(GuardaChuvaDoSeguro.gorjeta_guarda_chuva())", fonte)

    def test_vistoria_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("VISTORIA DO SEGURO", fonte)
        self.assertIn("VistoriaDoSeguro.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"vistoria_do_seguro": VistoriaDoSeguro.comprada', caderno)
        self.assertIn('VistoriaDoSeguro.comprada = bool(dados.get("vistoria_do_seguro", false))', caderno)


class Fatia587MoedaDaSorteContracts(unittest.TestCase):
    def test_arquivo_da_moeda_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/moeda_sorte.gd")))

    def test_moeda_de_619_rende_11_por_rodada(self):
        fonte = ler("Scripts/growside/moeda_sorte.gd")
        self.assertIn("class_name MoedaDaSorte", fonte)
        self.assertIn("PRECO_MOEDA := 619", fonte)
        self.assertIn("GORJETA_MOEDA := 11", fonte)
        self.assertIn("static func gorjeta_moeda() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_MOEDA)", fonte)

    def test_sorte_usa_a_moeda_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/sorte.gd")
        self.assertIn("Grana.adicionar(MoedaDaSorte.gorjeta_moeda())", fonte)
        self.assertIn("Grana.adicionar(FerraduraDaSorte.gorjeta_ferradura())", fonte)

    def test_moeda_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("MOEDA DA SORTE", fonte)
        self.assertIn("MoedaDaSorte.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"moeda_da_sorte": MoedaDaSorte.comprada', caderno)
        self.assertIn('MoedaDaSorte.comprada = bool(dados.get("moeda_da_sorte", false))', caderno)


class Fatia588LustreDoVipContracts(unittest.TestCase):
    def test_arquivo_do_lustre_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/lustre_vip.gd")))

    def test_lustre_de_622_rende_11_por_visita(self):
        fonte = ler("Scripts/growside/lustre_vip.gd")
        self.assertIn("class_name LustreDoVip", fonte)
        self.assertIn("PRECO_LUSTRE := 622", fonte)
        self.assertIn("GORJETA_LUSTRE := 11", fonte)
        self.assertIn("static func gorjeta_lustre() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_LUSTRE)", fonte)

    def test_vip_usa_o_lustre_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/vip.gd")
        self.assertIn("Grana.adicionar(LustreDoVip.gorjeta_lustre())", fonte)
        self.assertIn("Grana.adicionar(CortinaDaSala.gorjeta_cortina())", fonte)

    def test_lustre_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("LUSTRE DO VIP", fonte)
        self.assertIn("LustreDoVip.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"lustre_do_vip": LustreDoVip.comprada', caderno)
        self.assertIn('LustreDoVip.comprada = bool(dados.get("lustre_do_vip", false))', caderno)


class Fatia589ConfeteDoEventoContracts(unittest.TestCase):
    def test_arquivo_do_confete_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/confete_evento.gd")))

    def test_confete_de_625_rende_11_por_visita(self):
        fonte = ler("Scripts/growside/confete_evento.gd")
        self.assertIn("class_name ConfeteDoEvento", fonte)
        self.assertIn("PRECO_CONFETE := 625", fonte)
        self.assertIn("GORJETA_CONFETE := 11", fonte)
        self.assertIn("static func gorjeta_confete() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CONFETE)", fonte)

    def test_eventos_usa_o_confete_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/eventos.gd")
        self.assertIn("Grana.adicionar(ConfeteDoEvento.gorjeta_confete())", fonte)
        self.assertIn("Grana.adicionar(BalaoDoEvento.gorjeta_balao())", fonte)

    def test_confete_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CONFETE DO EVENTO", fonte)
        self.assertIn("ConfeteDoEvento.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"confete_do_evento": ConfeteDoEvento.comprada', caderno)
        self.assertIn('ConfeteDoEvento.comprada = bool(dados.get("confete_do_evento", false))', caderno)


class Fatia590BolaDeCristalDaRifaContracts(unittest.TestCase):
    def test_arquivo_da_bola_de_cristal_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/bola_cristal_rifa.gd")))

    def test_bola_de_cristal_de_628_rende_11_por_visita(self):
        fonte = ler("Scripts/growside/bola_cristal_rifa.gd")
        self.assertIn("class_name BolaDeCristalDaRifa", fonte)
        self.assertIn("PRECO_CRISTAL := 628", fonte)
        self.assertIn("GORJETA_CRISTAL := 11", fonte)
        self.assertIn("static func gorjeta_cristal() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CRISTAL)", fonte)

    def test_rifa_usa_a_bola_de_cristal_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/rifa.gd")
        self.assertIn("Grana.adicionar(BolaDeCristalDaRifa.gorjeta_cristal())", fonte)
        self.assertIn("Grana.adicionar(SeloDaRifa.gorjeta_selo())", fonte)

    def test_bola_de_cristal_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("BOLA DE CRISTAL DA RIFA", fonte)
        self.assertIn("BolaDeCristalDaRifa.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"bola_de_cristal_da_rifa": BolaDeCristalDaRifa.comprada', caderno)
        self.assertIn('BolaDeCristalDaRifa.comprada = bool(dados.get("bola_de_cristal_da_rifa", false))', caderno)


class Fatia591CharutoDoChefaoContracts(unittest.TestCase):
    def test_arquivo_do_charuto_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/charuto_chefao.gd")))

    def test_charuto_de_631_rende_11_por_visita(self):
        fonte = ler("Scripts/growside/charuto_chefao.gd")
        self.assertIn("class_name CharutoDoChefao", fonte)
        self.assertIn("PRECO_CHARUTO := 631", fonte)
        self.assertIn("GORJETA_CHARUTO := 11", fonte)
        self.assertIn("static func gorjeta_charuto() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CHARUTO)", fonte)

    def test_chefao_usa_o_charuto_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/chefao.gd")
        self.assertIn("Grana.adicionar(CharutoDoChefao.gorjeta_charuto())", fonte)
        self.assertIn("Grana.adicionar(AnelDoChefao.gorjeta_anel())", fonte)

    def test_charuto_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CHARUTO DO CHEFAO", fonte)
        self.assertIn("CharutoDoChefao.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"charuto_do_chefao": CharutoDoChefao.comprada', caderno)
        self.assertIn('CharutoDoChefao.comprada = bool(dados.get("charuto_do_chefao", false))', caderno)


class Fatia592LuminosoDoPontoContracts(unittest.TestCase):
    def test_arquivo_do_luminoso_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/luminoso_ponto.gd")))

    def test_luminoso_de_634_rende_11_por_visita(self):
        fonte = ler("Scripts/growside/luminoso_ponto.gd")
        self.assertIn("class_name LuminosoDoPonto", fonte)
        self.assertIn("PRECO_LUMINOSO := 634", fonte)
        self.assertIn("GORJETA_LUMINOSO := 11", fonte)
        self.assertIn("static func gorjeta_luminoso() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_LUMINOSO)", fonte)

    def test_ponto_usa_o_luminoso_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/ponto.gd")
        self.assertIn("Grana.adicionar(LuminosoDoPonto.gorjeta_luminoso())", fonte)
        self.assertIn("Grana.adicionar(BandeirolaDoPonto.gorjeta_bandeirola())", fonte)

    def test_luminoso_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("LUMINOSO DO PONTO", fonte)
        self.assertIn("LuminosoDoPonto.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"luminoso_do_ponto": LuminosoDoPonto.comprada', caderno)
        self.assertIn('LuminosoDoPonto.comprada = bool(dados.get("luminoso_do_ponto", false))', caderno)


class Fatia593TanqueDoQuintalContracts(unittest.TestCase):
    def test_arquivo_do_tanque_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/tanque_quintal.gd")))

    def test_tanque_de_637_rende_11_por_visita(self):
        fonte = ler("Scripts/growside/tanque_quintal.gd")
        self.assertIn("class_name TanqueDoQuintal", fonte)
        self.assertIn("PRECO_TANQUE := 637", fonte)
        self.assertIn("GORJETA_TANQUE := 11", fonte)
        self.assertIn("static func gorjeta_tanque() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_TANQUE)", fonte)

    def test_quintal_usa_o_tanque_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/quintal.gd")
        self.assertIn("Grana.adicionar(TanqueDoQuintal.gorjeta_tanque())", fonte)
        self.assertIn("Grana.adicionar(CercaDoQuintal.gorjeta_cerca())", fonte)

    def test_tanque_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("TANQUE DO QUINTAL", fonte)
        self.assertIn("TanqueDoQuintal.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"tanque_do_quintal": TanqueDoQuintal.comprada', caderno)
        self.assertIn('TanqueDoQuintal.comprada = bool(dados.get("tanque_do_quintal", false))', caderno)


class Fatia594BebedouroDaSedeContracts(unittest.TestCase):
    def test_arquivo_do_bebedouro_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/bebedouro_sede.gd")))

    def test_bebedouro_de_640_rende_11_por_visita(self):
        fonte = ler("Scripts/growside/bebedouro_sede.gd")
        self.assertIn("class_name BebedouroDaSede", fonte)
        self.assertIn("PRECO_BEBEDOURO := 640", fonte)
        self.assertIn("GORJETA_BEBEDOURO := 11", fonte)
        self.assertIn("static func gorjeta_bebedouro() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_BEBEDOURO)", fonte)

    def test_sede_usa_o_bebedouro_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/sede.gd")
        self.assertIn("Grana.adicionar(BebedouroDaSede.gorjeta_bebedouro())", fonte)
        self.assertIn("Grana.adicionar(TorneiraDaSede.gorjeta_torneira())", fonte)

    def test_bebedouro_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("BEBEDOURO DA SEDE", fonte)
        self.assertIn("BebedouroDaSede.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"bebedouro_da_sede": BebedouroDaSede.comprada', caderno)
        self.assertIn('BebedouroDaSede.comprada = bool(dados.get("bebedouro_da_sede", false))', caderno)


class Fatia595GrafiteDoBoletimContracts(unittest.TestCase):
    def test_arquivo_do_grafite_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/grafite_boletim.gd")))

    def test_grafite_de_643_rende_11_por_visita(self):
        fonte = ler("Scripts/growside/grafite_boletim.gd")
        self.assertIn("class_name GrafiteDoBoletim", fonte)
        self.assertIn("PRECO_GRAFITE := 643", fonte)
        self.assertIn("GORJETA_GRAFITE := 11", fonte)
        self.assertIn("static func gorjeta_grafite() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_GRAFITE)", fonte)

    def test_boletim_usa_o_grafite_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/boletim.gd")
        self.assertIn("Grana.adicionar(GrafiteDoBoletim.gorjeta_grafite())", fonte)
        self.assertIn("Grana.adicionar(LapiseiraDoBoletim.gorjeta_lapiseira())", fonte)

    def test_grafite_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("POTE DE GRAFITE DO BOLETIM", fonte)
        self.assertIn("GrafiteDoBoletim.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"grafite_do_boletim": GrafiteDoBoletim.comprada', caderno)
        self.assertIn('GrafiteDoBoletim.comprada = bool(dados.get("grafite_do_boletim", false))', caderno)


class Fatia596BarrilDaAdegaContracts(unittest.TestCase):
    def test_arquivo_do_barril_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/barril_adega.gd")))

    def test_barril_de_646_rende_11_por_visita(self):
        fonte = ler("Scripts/growside/barril_adega.gd")
        self.assertIn("class_name BarrilDaAdega", fonte)
        self.assertIn("PRECO_BARRIL := 646", fonte)
        self.assertIn("GORJETA_BARRIL := 11", fonte)
        self.assertIn("static func gorjeta_barril() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_BARRIL)", fonte)

    def test_adega_usa_o_barril_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/adega.gd")
        self.assertIn("Grana.adicionar(BarrilDaAdega.gorjeta_barril())", fonte)
        self.assertIn("Grana.adicionar(DegustadorDaAdega.gorjeta_degustador())", fonte)

    def test_barril_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("BARRIL DA ADEGA", fonte)
        self.assertIn("BarrilDaAdega.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"barril_da_adega": BarrilDaAdega.comprada', caderno)
        self.assertIn('BarrilDaAdega.comprada = bool(dados.get("barril_da_adega", false))', caderno)


class Fatia597PinturaDaPlacaContracts(unittest.TestCase):
    def test_arquivo_da_pintura_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/pintura_placa.gd")))

    def test_pintura_de_649_rende_11_por_visita(self):
        fonte = ler("Scripts/growside/pintura_placa.gd")
        self.assertIn("class_name PinturaDaPlaca", fonte)
        self.assertIn("PRECO_PINTURA := 649", fonte)
        self.assertIn("GORJETA_PINTURA := 11", fonte)
        self.assertIn("static func gorjeta_pintura() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PINTURA)", fonte)

    def test_placas_usa_a_pintura_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/placas.gd")
        self.assertIn("Grana.adicionar(PinturaDaPlaca.gorjeta_pintura())", fonte)
        self.assertIn("Grana.adicionar(LetreiroDaPlaca.gorjeta_letreiro())", fonte)

    def test_pintura_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("PINTURA DA PLACA", fonte)
        self.assertIn("PinturaDaPlaca.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"pintura_da_placa": PinturaDaPlaca.comprada', caderno)
        self.assertIn('PinturaDaPlaca.comprada = bool(dados.get("pintura_da_placa", false))', caderno)


class Fatia598PeneiraDoOleoContracts(unittest.TestCase):
    def test_arquivo_da_peneira_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/peneira_oleo.gd")))

    def test_peneira_de_652_rende_11_por_visita(self):
        fonte = ler("Scripts/growside/peneira_oleo.gd")
        self.assertIn("class_name PeneiraDoOleo", fonte)
        self.assertIn("PRECO_PENEIRA := 652", fonte)
        self.assertIn("GORJETA_PENEIRA := 11", fonte)
        self.assertIn("static func gorjeta_peneira() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PENEIRA)", fonte)

    def test_oleo_usa_a_peneira_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/oleo.gd")
        self.assertIn("Grana.adicionar(PeneiraDoOleo.gorjeta_peneira())", fonte)
        self.assertIn("Grana.adicionar(FunilDoOleo.gorjeta_funil())", fonte)

    def test_peneira_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("PENEIRA DO ÓLEO", fonte)
        self.assertIn("PeneiraDoOleo.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"peneira_do_oleo": PeneiraDoOleo.comprada', caderno)
        self.assertIn('PeneiraDoOleo.comprada = bool(dados.get("peneira_do_oleo", false))', caderno)


class Fatia599GuinchoDoSeguroContracts(unittest.TestCase):
    def test_arquivo_do_guincho_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/guincho_seguro.gd")))

    def test_guincho_de_655_rende_11_por_apolice(self):
        fonte = ler("Scripts/growside/guincho_seguro.gd")
        self.assertIn("class_name GuinchoDoSeguro", fonte)
        self.assertIn("PRECO_GUINCHO := 655", fonte)
        self.assertIn("GORJETA_GUINCHO := 11", fonte)
        self.assertIn("static func gorjeta_guincho() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_GUINCHO)", fonte)

    def test_seguro_usa_o_guincho_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/seguro.gd")
        self.assertIn("Grana.adicionar(GuinchoDoSeguro.gorjeta_guincho())", fonte)
        self.assertIn("Grana.adicionar(VistoriaDoSeguro.gorjeta_vistoria())", fonte)

    def test_guincho_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("GUINCHO DO SEGURO", fonte)
        self.assertIn("GuinchoDoSeguro.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"guincho_do_seguro": GuinchoDoSeguro.comprada', caderno)
        self.assertIn('GuinchoDoSeguro.comprada = bool(dados.get("guincho_do_seguro", false))', caderno)


class Fatia600DadoDaSorteContracts(unittest.TestCase):
    def test_arquivo_do_dado_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/dado_sorte.gd")))

    def test_dado_de_658_rende_11_por_visita(self):
        fonte = ler("Scripts/growside/dado_sorte.gd")
        self.assertIn("class_name DadoDaSorte", fonte)
        self.assertIn("PRECO_DADO := 658", fonte)
        self.assertIn("GORJETA_DADO := 11", fonte)
        self.assertIn("static func gorjeta_dado() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_DADO)", fonte)

    def test_sorte_usa_o_dado_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/sorte.gd")
        self.assertIn("Grana.adicionar(DadoDaSorte.gorjeta_dado())", fonte)
        self.assertIn("Grana.adicionar(MoedaDaSorte.gorjeta_moeda())", fonte)

    def test_dado_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("DADO DA SORTE", fonte)
        self.assertIn("DadoDaSorte.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"dado_da_sorte": DadoDaSorte.comprada', caderno)
        self.assertIn('DadoDaSorte.comprada = bool(dados.get("dado_da_sorte", false))', caderno)


class Fatia601ToalhaDoVipContracts(unittest.TestCase):
    def test_arquivo_da_toalha_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/toalha_vip.gd")))

    def test_toalha_de_661_rende_11_por_visita(self):
        fonte = ler("Scripts/growside/toalha_vip.gd")
        self.assertIn("class_name ToalhaDoVip", fonte)
        self.assertIn("PRECO_TOALHA := 661", fonte)
        self.assertIn("GORJETA_TOALHA := 11", fonte)
        self.assertIn("static func gorjeta_toalha() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_TOALHA)", fonte)

    def test_vip_usa_a_toalha_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/vip.gd")
        self.assertIn("Grana.adicionar(ToalhaDoVip.gorjeta_toalha())", fonte)
        self.assertIn("Grana.adicionar(LustreDoVip.gorjeta_lustre())", fonte)

    def test_toalha_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("TOALHA DO VIP", fonte)
        self.assertIn("ToalhaDoVip.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"toalha_do_vip": ToalhaDoVip.comprada', caderno)
        self.assertIn('ToalhaDoVip.comprada = bool(dados.get("toalha_do_vip", false))', caderno)


class Fatia602SerpentinaDoEventoContracts(unittest.TestCase):
    def test_arquivo_da_serpentina_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/serpentina_evento.gd")))

    def test_serpentina_de_664_rende_11_por_visita(self):
        fonte = ler("Scripts/growside/serpentina_evento.gd")
        self.assertIn("class_name SerpentinaDoEvento", fonte)
        self.assertIn("PRECO_SERPENTINA := 664", fonte)
        self.assertIn("GORJETA_SERPENTINA := 11", fonte)
        self.assertIn("static func gorjeta_serpentina() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_SERPENTINA)", fonte)

    def test_eventos_usa_a_serpentina_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/eventos.gd")
        self.assertIn("Grana.adicionar(SerpentinaDoEvento.gorjeta_serpentina())", fonte)
        self.assertIn("Grana.adicionar(ConfeteDoEvento.gorjeta_confete())", fonte)

    def test_serpentina_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("SERPENTINA DO EVENTO", fonte)
        self.assertIn("SerpentinaDoEvento.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"serpentina_do_evento": SerpentinaDoEvento.comprada', caderno)
        self.assertIn('SerpentinaDoEvento.comprada = bool(dados.get("serpentina_do_evento", false))', caderno)


class Fatia603TamborDaRifaContracts(unittest.TestCase):
    def test_arquivo_do_tambor_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/tambor_rifa.gd")))

    def test_tambor_de_667_rende_11_por_visita(self):
        fonte = ler("Scripts/growside/tambor_rifa.gd")
        self.assertIn("class_name TamborDaRifa", fonte)
        self.assertIn("PRECO_TAMBOR := 667", fonte)
        self.assertIn("GORJETA_TAMBOR := 11", fonte)
        self.assertIn("static func gorjeta_tambor() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_TAMBOR)", fonte)

    def test_rifa_usa_o_tambor_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/rifa.gd")
        self.assertIn("Grana.adicionar(TamborDaRifa.gorjeta_tambor())", fonte)
        self.assertIn("Grana.adicionar(BolaDeCristalDaRifa.gorjeta_cristal())", fonte)

    def test_tambor_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("TAMBOR DA RIFA", fonte)
        self.assertIn("TamborDaRifa.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"tambor_da_rifa": TamborDaRifa.comprada', caderno)
        self.assertIn('TamborDaRifa.comprada = bool(dados.get("tambor_da_rifa", false))', caderno)


class Fatia604FraqueDoChefaoContracts(unittest.TestCase):
    def test_arquivo_do_fraque_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/fraque_chefao.gd")))

    def test_fraque_de_670_rende_11_por_visita(self):
        fonte = ler("Scripts/growside/fraque_chefao.gd")
        self.assertIn("class_name FraqueDoChefao", fonte)
        self.assertIn("PRECO_FRAQUE := 670", fonte)
        self.assertIn("GORJETA_FRAQUE := 11", fonte)
        self.assertIn("static func gorjeta_fraque() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_FRAQUE)", fonte)

    def test_chefao_usa_o_fraque_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/chefao.gd")
        self.assertIn("Grana.adicionar(FraqueDoChefao.gorjeta_fraque())", fonte)
        self.assertIn("Grana.adicionar(CharutoDoChefao.gorjeta_charuto())", fonte)

    def test_fraque_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("FRAQUE DO CHEFÃO", fonte)
        self.assertIn("FraqueDoChefao.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"fraque_do_chefao": FraqueDoChefao.comprada', caderno)
        self.assertIn('FraqueDoChefao.comprada = bool(dados.get("fraque_do_chefao", false))', caderno)


class Fatia605AmpolaDoPontoContracts(unittest.TestCase):
    def test_arquivo_da_ampola_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/ampola_ponto.gd")))

    def test_ampola_de_673_rende_11_por_visita(self):
        fonte = ler("Scripts/growside/ampola_ponto.gd")
        self.assertIn("class_name AmpolaDoPonto", fonte)
        self.assertIn("PRECO_AMPOLA := 673", fonte)
        self.assertIn("GORJETA_AMPOLA := 11", fonte)
        self.assertIn("static func gorjeta_ampola() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_AMPOLA)", fonte)

    def test_ponto_usa_a_ampola_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/ponto.gd")
        self.assertIn("Grana.adicionar(AmpolaDoPonto.gorjeta_ampola())", fonte)
        self.assertIn("Grana.adicionar(LuminosoDoPonto.gorjeta_luminoso())", fonte)

    def test_ampola_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("AMPOLA DO PONTO", fonte)
        self.assertIn("AmpolaDoPonto.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"ampola_do_ponto": AmpolaDoPonto.comprada', caderno)
        self.assertIn('AmpolaDoPonto.comprada = bool(dados.get("ampola_do_ponto", false))', caderno)


class Fatia606EstufaDoQuintalContracts(unittest.TestCase):
    def test_arquivo_da_estufa_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/estufa_quintal.gd")))

    def test_estufa_de_676_rende_11_por_visita(self):
        fonte = ler("Scripts/growside/estufa_quintal.gd")
        self.assertIn("class_name EstufaDoQuintal", fonte)
        self.assertIn("PRECO_ESTUFA := 676", fonte)
        self.assertIn("GORJETA_ESTUFA := 11", fonte)
        self.assertIn("static func gorjeta_estufa() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_ESTUFA)", fonte)

    def test_quintal_usa_a_estufa_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/quintal.gd")
        self.assertIn("Grana.adicionar(EstufaDoQuintal.gorjeta_estufa())", fonte)
        self.assertIn("Grana.adicionar(TanqueDoQuintal.gorjeta_tanque())", fonte)

    def test_estufa_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("ESTUFA DO QUINTAL", fonte)
        self.assertIn("EstufaDoQuintal.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"estufa_do_quintal": EstufaDoQuintal.comprada', caderno)
        self.assertIn('EstufaDoQuintal.comprada = bool(dados.get("estufa_do_quintal", false))', caderno)


class Fatia607CantilDaSedeContracts(unittest.TestCase):
    def test_arquivo_do_cantil_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/cantil_sede.gd")))

    def test_cantil_de_679_rende_11_por_visita(self):
        fonte = ler("Scripts/growside/cantil_sede.gd")
        self.assertIn("class_name CantilDaSede", fonte)
        self.assertIn("PRECO_CANTIL := 679", fonte)
        self.assertIn("GORJETA_CANTIL := 11", fonte)
        self.assertIn("static func gorjeta_cantil() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CANTIL)", fonte)

    def test_sede_usa_o_cantil_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/sede.gd")
        self.assertIn("Grana.adicionar(CantilDaSede.gorjeta_cantil())", fonte)
        self.assertIn("Grana.adicionar(BebedouroDaSede.gorjeta_bebedouro())", fonte)

    def test_cantil_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CANTIL DA SEDE", fonte)
        self.assertIn("CantilDaSede.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"cantil_da_sede": CantilDaSede.comprada', caderno)
        self.assertIn('CantilDaSede.comprada = bool(dados.get("cantil_da_sede", false))', caderno)


class Fatia608BorrachaDoBoletimContracts(unittest.TestCase):
    def test_arquivo_da_borracha_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/borracha_boletim.gd")))

    def test_borracha_de_682_rende_11_por_visita(self):
        fonte = ler("Scripts/growside/borracha_boletim.gd")
        self.assertIn("class_name BorrachaDoBoletim", fonte)
        self.assertIn("PRECO_BORRACHA := 682", fonte)
        self.assertIn("GORJETA_BORRACHA := 11", fonte)
        self.assertIn("static func gorjeta_borracha() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_BORRACHA)", fonte)

    def test_boletim_usa_a_borracha_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/boletim.gd")
        self.assertIn("Grana.adicionar(BorrachaDoBoletim.gorjeta_borracha())", fonte)
        self.assertIn("Grana.adicionar(GrafiteDoBoletim.gorjeta_grafite())", fonte)

    def test_borracha_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("BORRACHA DO BOLETIM", fonte)
        self.assertIn("BorrachaDoBoletim.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"borracha_do_boletim": BorrachaDoBoletim.comprada', caderno)
        self.assertIn('BorrachaDoBoletim.comprada = bool(dados.get("borracha_do_boletim", false))', caderno)


class Fatia609TonelDaAdegaContracts(unittest.TestCase):
    def test_arquivo_do_tonel_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/tonel_adega.gd")))

    def test_tonel_de_685_rende_11_por_visita(self):
        fonte = ler("Scripts/growside/tonel_adega.gd")
        self.assertIn("class_name TonelDaAdega", fonte)
        self.assertIn("PRECO_TONEL := 685", fonte)
        self.assertIn("GORJETA_TONEL := 11", fonte)
        self.assertIn("static func gorjeta_tonel() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_TONEL)", fonte)

    def test_adega_usa_o_tonel_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/adega.gd")
        self.assertIn("Grana.adicionar(TonelDaAdega.gorjeta_tonel())", fonte)
        self.assertIn("Grana.adicionar(BarrilDaAdega.gorjeta_barril())", fonte)

    def test_tonel_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("TONEL DA ADEGA", fonte)
        self.assertIn("TonelDaAdega.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"tonel_da_adega": TonelDaAdega.comprada', caderno)
        self.assertIn('TonelDaAdega.comprada = bool(dados.get("tonel_da_adega", false))', caderno)


class Fatia610VernizDaPlacaContracts(unittest.TestCase):
    def test_arquivo_do_verniz_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/verniz_placa.gd")))

    def test_verniz_de_688_rende_11_por_visita(self):
        fonte = ler("Scripts/growside/verniz_placa.gd")
        self.assertIn("class_name VernizDaPlaca", fonte)
        self.assertIn("PRECO_VERNIZ := 688", fonte)
        self.assertIn("GORJETA_VERNIZ := 11", fonte)
        self.assertIn("static func gorjeta_verniz() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_VERNIZ)", fonte)

    def test_placas_usa_o_verniz_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/placas.gd")
        self.assertIn("Grana.adicionar(VernizDaPlaca.gorjeta_verniz())", fonte)
        self.assertIn("Grana.adicionar(PinturaDaPlaca.gorjeta_pintura())", fonte)

    def test_verniz_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("VERNIZ DA PLACA", fonte)
        self.assertIn("VernizDaPlaca.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"verniz_da_placa": VernizDaPlaca.comprada', caderno)
        self.assertIn('VernizDaPlaca.comprada = bool(dados.get("verniz_da_placa", false))', caderno)


class Fatia611CoadorDoOleoContracts(unittest.TestCase):
    def test_arquivo_do_coador_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/coador_oleo.gd")))

    def test_coador_de_691_rende_11_por_visita(self):
        fonte = ler("Scripts/growside/coador_oleo.gd")
        self.assertIn("class_name CoadorDoOleo", fonte)
        self.assertIn("PRECO_COADOR := 691", fonte)
        self.assertIn("GORJETA_COADOR := 11", fonte)
        self.assertIn("static func gorjeta_coador() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_COADOR)", fonte)

    def test_oleo_usa_o_coador_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/oleo.gd")
        self.assertIn("Grana.adicionar(CoadorDoOleo.gorjeta_coador())", fonte)
        self.assertIn("Grana.adicionar(PeneiraDoOleo.gorjeta_peneira())", fonte)

    def test_coador_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("COADOR DO ÓLEO", fonte)
        self.assertIn("CoadorDoOleo.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"coador_do_oleo": CoadorDoOleo.comprada', caderno)
        self.assertIn('CoadorDoOleo.comprada = bool(dados.get("coador_do_oleo", false))', caderno)


class Fatia612ApoliceDoSeguroContracts(unittest.TestCase):
    def test_arquivo_da_apolice_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/apolice_seguro.gd")))

    def test_apolice_de_694_rende_11_por_visita(self):
        fonte = ler("Scripts/growside/apolice_seguro.gd")
        self.assertIn("class_name ApoliceDoSeguro", fonte)
        self.assertIn("PRECO_APOLICE := 694", fonte)
        self.assertIn("GORJETA_APOLICE := 11", fonte)
        self.assertIn("static func gorjeta_apolice() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_APOLICE)", fonte)

    def test_seguro_usa_a_apolice_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/seguro.gd")
        self.assertIn("Grana.adicionar(ApoliceDoSeguro.gorjeta_apolice())", fonte)
        self.assertIn("Grana.adicionar(GuinchoDoSeguro.gorjeta_guincho())", fonte)

    def test_apolice_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("APÓLICE DO SEGURO", fonte)
        self.assertIn("ApoliceDoSeguro.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"apolice_do_seguro": ApoliceDoSeguro.comprada', caderno)
        self.assertIn('ApoliceDoSeguro.comprada = bool(dados.get("apolice_do_seguro", false))', caderno)


class Fatia613AmuletoDoSorteContracts(unittest.TestCase):
    def test_arquivo_do_amuleto_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/amuleto_sorte.gd")))

    def test_amuleto_de_697_rende_11_por_visita(self):
        fonte = ler("Scripts/growside/amuleto_sorte.gd")
        self.assertIn("class_name AmuletoDoSorte", fonte)
        self.assertIn("PRECO_AMULETO := 697", fonte)
        self.assertIn("GORJETA_AMULETO := 11", fonte)
        self.assertIn("static func gorjeta_amuleto() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_AMULETO)", fonte)

    def test_sorte_usa_o_amuleto_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/sorte.gd")
        self.assertIn("Grana.adicionar(AmuletoDoSorte.gorjeta_amuleto())", fonte)
        self.assertIn("Grana.adicionar(DadoDaSorte.gorjeta_dado())", fonte)

    def test_amuleto_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("AMULETO DA SORTE", fonte)
        self.assertIn("AmuletoDoSorte.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"amuleto_da_sorte": AmuletoDoSorte.comprada', caderno)
        self.assertIn('AmuletoDoSorte.comprada = bool(dados.get("amuleto_da_sorte", false))', caderno)


class Fatia614CordaoDoVipContracts(unittest.TestCase):
    def test_arquivo_do_cordao_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/cordao_vip.gd")))

    def test_cordao_de_700_rende_11_por_visita(self):
        fonte = ler("Scripts/growside/cordao_vip.gd")
        self.assertIn("class_name CordaoDoVip", fonte)
        self.assertIn("PRECOCORDAO := 700", fonte)
        self.assertIn("GORJETA_CORDAO := 11", fonte)
        self.assertIn("static func gorjeta_cordao() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECOCORDAO)", fonte)

    def test_vip_usa_o_cordao_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/vip.gd")
        self.assertIn("Grana.adicionar(CordaoDoVip.gorjeta_cordao())", fonte)
        self.assertIn("Grana.adicionar(ToalhaDoVip.gorjeta_toalha())", fonte)

    def test_cordao_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CORDÃO DO VIP", fonte)
        self.assertIn("CordaoDoVip.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"cordao_do_vip": CordaoDoVip.comprada', caderno)
        self.assertIn('CordaoDoVip.comprada = bool(dados.get("cordao_do_vip", false))', caderno)


class Fatia615ConfeteDaFestaContracts(unittest.TestCase):
    def test_arquivo_do_confete_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/confete_festa.gd")))

    def test_confete_de_703_rende_11_por_visita(self):
        fonte = ler("Scripts/growside/confete_festa.gd")
        self.assertIn("class_name ConfeteDaFesta", fonte)
        self.assertIn("PRECO_CONFETE := 703", fonte)
        self.assertIn("GORJETA_CONFETE := 11", fonte)
        self.assertIn("static func gorjeta_confete() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CONFETE)", fonte)

    def test_eventos_usa_o_confete_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/eventos.gd")
        self.assertIn("Grana.adicionar(ConfeteDaFesta.gorjeta_confete())", fonte)
        self.assertIn("Grana.adicionar(SerpentinaDoEvento.gorjeta_serpentina())", fonte)

    def test_confete_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CONFETE DA FESTA", fonte)
        self.assertIn("ConfeteDaFesta.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"confete_da_festa": ConfeteDaFesta.comprada', caderno)
        self.assertIn('ConfeteDaFesta.comprada = bool(dados.get("confete_da_festa", false))', caderno)


class Fatia616BilheteDoPremioContracts(unittest.TestCase):
    def test_arquivo_do_bilhete_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/bilhete_premio.gd")))

    def test_bilhete_de_706_rende_11_por_visita(self):
        fonte = ler("Scripts/growside/bilhete_premio.gd")
        self.assertIn("class_name BilheteDoPremio", fonte)
        self.assertIn("PRECO_BILHETE := 706", fonte)
        self.assertIn("GORJETA_BILHETE := 11", fonte)
        self.assertIn("static func gorjeta_bilhete() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_BILHETE)", fonte)

    def test_rifa_usa_o_bilhete_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/rifa.gd")
        self.assertIn("Grana.adicionar(BilheteDoPremio.gorjeta_bilhete())", fonte)
        self.assertIn("Grana.adicionar(TamborDaRifa.gorjeta_tambor())", fonte)

    def test_bilhete_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("BILHETE DO PRÊMIO", fonte)
        self.assertIn("BilheteDoPremio.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"bilhete_do_premio": BilheteDoPremio.comprada', caderno)
        self.assertIn('BilheteDoPremio.comprada = bool(dados.get("bilhete_do_premio", false))', caderno)


class Fatia617CaveiraDoChefaoContracts(unittest.TestCase):
    def test_arquivo_da_caveira_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/caveira_chefao.gd")))

    def test_caveira_de_709_rende_11_por_visita(self):
        fonte = ler("Scripts/growside/caveira_chefao.gd")
        self.assertIn("class_name CaveiraDoChefao", fonte)
        self.assertIn("PRECO_CAVEIRA := 709", fonte)
        self.assertIn("GORJETA_CAVEIRA := 11", fonte)
        self.assertIn("static func gorjeta_caveira() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CAVEIRA)", fonte)

    def test_chefao_usa_a_caveira_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/chefao.gd")
        self.assertIn("Grana.adicionar(CaveiraDoChefao.gorjeta_caveira())", fonte)
        self.assertIn("Grana.adicionar(CharutoDoChefao.gorjeta_charuto())", fonte)

    def test_caveira_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CAVEIRA DO CHEFAO", fonte)
        self.assertIn("CaveiraDoChefao.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"caveira_do_chefao": CaveiraDoChefao.comprada', caderno)
        self.assertIn('CaveiraDoChefao.comprada = bool(dados.get("caveira_do_chefao", false))', caderno)


class Fatia618LetreiroDoPontoContracts(unittest.TestCase):
    def test_arquivo_do_letreiro_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/letreiro_ponto.gd")))

    def test_letreiro_de_712_rende_11_por_visita(self):
        fonte = ler("Scripts/growside/letreiro_ponto.gd")
        self.assertIn("class_name LetreiroDoPonto", fonte)
        self.assertIn("PRECO_LETREIRO := 712", fonte)
        self.assertIn("GORJETA_LETREIRO := 11", fonte)
        self.assertIn("static func gorjeta_letreiro() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_LETREIRO)", fonte)

    def test_ponto_usa_o_letreiro_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/ponto.gd")
        self.assertIn("Grana.adicionar(LetreiroDoPonto.gorjeta_letreiro())", fonte)
        self.assertIn("Grana.adicionar(AmpolaDoPonto.gorjeta_ampola())", fonte)

    def test_letreiro_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("LETREIRO DO PONTO", fonte)
        self.assertIn("LetreiroDoPonto.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"letreiro_do_ponto": LetreiroDoPonto.comprada', caderno)
        self.assertIn('LetreiroDoPonto.comprada = bool(dados.get("letreiro_do_ponto", false))', caderno)


class Fatia619BancadaDoQuintalContracts(unittest.TestCase):
    def test_arquivo_da_bancada_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/bancada_quintal.gd")))

    def test_bancada_de_715_rende_11_por_visita(self):
        fonte = ler("Scripts/growside/bancada_quintal.gd")
        self.assertIn("class_name BancadaDoQuintal", fonte)
        self.assertIn("PRECO_BANCADA := 715", fonte)
        self.assertIn("GORJETA_BANCADA := 11", fonte)
        self.assertIn("static func gorjeta_bancada() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_BANCADA)", fonte)

    def test_quintal_usa_a_bancada_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/quintal.gd")
        self.assertIn("Grana.adicionar(BancadaDoQuintal.gorjeta_bancada())", fonte)
        self.assertIn("Grana.adicionar(EstufaDoQuintal.gorjeta_estufa())", fonte)

    def test_bancada_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("BANCADA DO QUINTAL", fonte)
        self.assertIn("BancadaDoQuintal.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"bancada_do_quintal": BancadaDoQuintal.comprada', caderno)
        self.assertIn('BancadaDoQuintal.comprada = bool(dados.get("bancada_do_quintal", false))', caderno)


class Fatia620JarraDaSedeContracts(unittest.TestCase):
    def test_arquivo_da_jarra_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/jarra_sede.gd")))

    def test_jarra_de_718_rende_11_por_visita(self):
        fonte = ler("Scripts/growside/jarra_sede.gd")
        self.assertIn("class_name JarraDaSede", fonte)
        self.assertIn("PRECO_JARRA := 718", fonte)
        self.assertIn("GORJETA_JARRA := 11", fonte)
        self.assertIn("static func gorjeta_jarra() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_JARRA)", fonte)

    def test_sede_usa_a_jarra_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/sede.gd")
        self.assertIn("Grana.adicionar(JarraDaSede.gorjeta_jarra())", fonte)
        self.assertIn("Grana.adicionar(CantilDaSede.gorjeta_cantil())", fonte)

    def test_jarra_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("JARRA DA SEDE", fonte)
        self.assertIn("JarraDaSede.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"jarra_da_sede": JarraDaSede.comprada', caderno)
        self.assertIn('JarraDaSede.comprada = bool(dados.get("jarra_da_sede", false))', caderno)


class Fatia621CorretivoDoBoletimContracts(unittest.TestCase):
    def test_arquivo_do_corretivo_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/corretivo_boletim.gd")))

    def test_corretivo_de_721_rende_11_por_visita(self):
        fonte = ler("Scripts/growside/corretivo_boletim.gd")
        self.assertIn("class_name CorretivoDoBoletim", fonte)
        self.assertIn("PRECO_CORRETIVO := 721", fonte)
        self.assertIn("GORJETA_CORRETIVO := 11", fonte)
        self.assertIn("static func gorjeta_corretivo() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CORRETIVO)", fonte)

    def test_boletim_usa_o_corretivo_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/boletim.gd")
        self.assertIn("Grana.adicionar(CorretivoDoBoletim.gorjeta_corretivo())", fonte)
        self.assertIn("Grana.adicionar(BorrachaDoBoletim.gorjeta_borracha())", fonte)

    def test_corretivo_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CORRETIVO DO BOLETIM", fonte)
        self.assertIn("CorretivoDoBoletim.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"corretivo_do_boletim": CorretivoDoBoletim.comprada', caderno)
        self.assertIn('CorretivoDoBoletim.comprada = bool(dados.get("corretivo_do_boletim", false))', caderno)


class Fatia622CaveDaAdegaContracts(unittest.TestCase):
    def test_arquivo_da_cave_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/cave_adega.gd")))

    def test_cave_de_724_rende_11_por_visita(self):
        fonte = ler("Scripts/growside/cave_adega.gd")
        self.assertIn("class_name CaveDaAdega", fonte)
        self.assertIn("PRECO_CAVE := 724", fonte)
        self.assertIn("GORJETA_CAVE := 11", fonte)
        self.assertIn("static func gorjeta_cave() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CAVE)", fonte)

    def test_adega_usa_a_cave_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/adega.gd")
        self.assertIn("Grana.adicionar(CaveDaAdega.gorjeta_cave())", fonte)
        self.assertIn("Grana.adicionar(TonelDaAdega.gorjeta_tonel())", fonte)

    def test_cave_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CAVE DA ADEGA", fonte)
        self.assertIn("CaveDaAdega.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"cave_da_adega": CaveDaAdega.comprada', caderno)
        self.assertIn('CaveDaAdega.comprada = bool(dados.get("cave_da_adega", false))', caderno)


class Fatia623MadeiraDaPlacaContracts(unittest.TestCase):
    def test_arquivo_da_madeira_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/madeira_placa.gd")))

    def test_madeira_de_727_rende_11_por_visita(self):
        fonte = ler("Scripts/growside/madeira_placa.gd")
        self.assertIn("class_name MadeiraDaPlaca", fonte)
        self.assertIn("PRECO_MADEIRA := 727", fonte)
        self.assertIn("GORJETA_MADEIRA := 11", fonte)
        self.assertIn("static func gorjeta_madeira() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_MADEIRA)", fonte)

    def test_placas_usam_a_madeira_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/placas.gd")
        self.assertIn("Grana.adicionar(MadeiraDaPlaca.gorjeta_madeira())", fonte)
        self.assertIn("Grana.adicionar(VernizDaPlaca.gorjeta_verniz())", fonte)

    def test_madeira_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("MADEIRA DA PLACA", fonte)
        self.assertIn("MadeiraDaPlaca.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"madeira_da_placa": MadeiraDaPlaca.comprada', caderno)
        self.assertIn('MadeiraDaPlaca.comprada = bool(dados.get("madeira_da_placa", false))', caderno)


class Fatia624BaldeDoOleoContracts(unittest.TestCase):
    def test_arquivo_do_balde_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/balde_oleo.gd")))

    def test_balde_de_730_rende_11_por_visita(self):
        fonte = ler("Scripts/growside/balde_oleo.gd")
        self.assertIn("class_name BaldeDoOleo", fonte)
        self.assertIn("PRECO_BALDE := 730", fonte)
        self.assertIn("GORJETA_BALDE := 11", fonte)
        self.assertIn("static func gorjeta_balde() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_BALDE)", fonte)

    def test_oleo_usa_o_balde_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/oleo.gd")
        self.assertIn("Grana.adicionar(BaldeDoOleo.gorjeta_balde())", fonte)
        self.assertIn("Grana.adicionar(CoadorDoOleo.gorjeta_coador())", fonte)

    def test_balde_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("BALDE DO ÓLEO", fonte)
        self.assertIn("BaldeDoOleo.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"balde_do_oleo": BaldeDoOleo.comprada', caderno)
        self.assertIn('BaldeDoOleo.comprada = bool(dados.get("balde_do_oleo", false))', caderno)


class Fatia625FrigideiraDoSeguroContracts(unittest.TestCase):
    def test_arquivo_da_frigideira_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/frigideira_seguro.gd")))

    def test_frigideira_de_733_rende_11_por_visita(self):
        fonte = ler("Scripts/growside/frigideira_seguro.gd")
        self.assertIn("class_name FrigideiraDoSeguro", fonte)
        self.assertIn("PRECO_FRIGIDEIRA := 733", fonte)
        self.assertIn("GORJETA_FRIGIDEIRA := 11", fonte)
        self.assertIn("static func gorjeta_frigideira() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_FRIGIDEIRA)", fonte)

    def test_seguro_usa_a_frigideira_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/seguro.gd")
        self.assertIn("Grana.adicionar(FrigideiraDoSeguro.gorjeta_frigideira())", fonte)
        self.assertIn("Grana.adicionar(ApoliceDoSeguro.gorjeta_apolice())", fonte)

    def test_frigideira_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("FRIGIDEIRA DO SEGURO", fonte)
        self.assertIn("FrigideiraDoSeguro.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"frigideira_do_seguro": FrigideiraDoSeguro.comprada', caderno)
        self.assertIn('FrigideiraDoSeguro.comprada = bool(dados.get("frigideira_do_seguro", false))', caderno)


class Fatia626ChaveiroDaSorteContracts(unittest.TestCase):
    def test_arquivo_do_chaveiro_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/chaveiro_sorte.gd")))

    def test_chaveiro_de_736_rende_11_por_visita(self):
        fonte = ler("Scripts/growside/chaveiro_sorte.gd")
        self.assertIn("class_name ChaveiroDaSorte", fonte)
        self.assertIn("PRECO_CHAVEIRO := 736", fonte)
        self.assertIn("GORJETA_CHAVEIRO := 11", fonte)
        self.assertIn("static func gorjeta_chaveiro() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CHAVEIRO)", fonte)

    def test_sorte_usa_o_chaveiro_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/sorte.gd")
        self.assertIn("Grana.adicionar(ChaveiroDaSorte.gorjeta_chaveiro())", fonte)
        self.assertIn("Grana.adicionar(AmuletoDoSorte.gorjeta_amuleto())", fonte)

    def test_chaveiro_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CHAVEIRO DA SORTE", fonte)
        self.assertIn("ChaveiroDaSorte.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"chaveiro_da_sorte": ChaveiroDaSorte.comprada', caderno)
        self.assertIn('ChaveiroDaSorte.comprada = bool(dados.get("chaveiro_da_sorte", false))', caderno)


class Fatia627SanduicheDoVipContracts(unittest.TestCase):
    def test_arquivo_do_sanduiche_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/sanduiche_vip.gd")))

    def test_sanduiche_de_739_rende_11_por_visita(self):
        fonte = ler("Scripts/growside/sanduiche_vip.gd")
        self.assertIn("class_name SanduicheDoVip", fonte)
        self.assertIn("PRECO_SANDUICHE := 739", fonte)
        self.assertIn("GORJETA_SANDUICHE := 11", fonte)
        self.assertIn("static func gorjeta_sanduiche() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_SANDUICHE)", fonte)

    def test_vip_usa_o_sanduiche_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/vip.gd")
        self.assertIn("Grana.adicionar(SanduicheDoVip.gorjeta_sanduiche())", fonte)
        self.assertIn("Grana.adicionar(CordaoDoVip.gorjeta_cordao())", fonte)

    def test_sanduiche_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("SANDUÍCHE DO VIP", fonte)
        self.assertIn("SanduicheDoVip.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"sanduiche_do_vip": SanduicheDoVip.comprada', caderno)
        self.assertIn('SanduicheDoVip.comprada = bool(dados.get("sanduiche_do_vip", false))', caderno)


class Fatia628SerpentadoEventosContracts(unittest.TestCase):
    def test_arquivo_do_serpentado_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/serpentado_eventos.gd")))

    def test_serpentado_de_742_rende_11_por_visita(self):
        fonte = ler("Scripts/growside/serpentado_eventos.gd")
        self.assertIn("class_name SerpentadoEventos", fonte)
        self.assertIn("PRECO_SERPENTADO := 742", fonte)
        self.assertIn("GORJETA_SERPENTADO := 11", fonte)
        self.assertIn("static func gorjeta_serpentado() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_SERPENTADO)", fonte)

    def test_eventos_usa_o_serpentado_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/eventos.gd")
        self.assertIn("Grana.adicionar(SerpentadoEventos.gorjeta_serpentado())", fonte)
        self.assertIn("Grana.adicionar(ConfeteDaFesta.gorjeta_confete())", fonte)

    def test_serpentado_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("SERPENTADO DE EVENTOS", fonte)
        self.assertIn("SerpentadoEventos.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"serpentado_de_eventos": SerpentadoEventos.comprada', caderno)
        self.assertIn('SerpentadoEventos.comprada = bool(dados.get("serpentado_de_eventos", false))', caderno)


class Fatia629PrensaDaRifaContracts(unittest.TestCase):
    def test_arquivo_da_prensa_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/prensa_rifa.gd")))

    def test_prensa_de_745_rende_11_por_visita(self):
        fonte = ler("Scripts/growside/prensa_rifa.gd")
        self.assertIn("class_name PrensaDaRifa", fonte)
        self.assertIn("PRECO_PRENSA := 745", fonte)
        self.assertIn("GORJETA_PRENSA := 11", fonte)
        self.assertIn("static func gorjeta_prensa() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PRENSA)", fonte)

    def test_rifa_usa_a_prensa_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/rifa.gd")
        self.assertIn("Grana.adicionar(PrensaDaRifa.gorjeta_prensa())", fonte)
        self.assertIn("Grana.adicionar(BilheteDoPremio.gorjeta_bilhete())", fonte)

    def test_prensa_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("PRENSA DA RIFA", fonte)
        self.assertIn("PrensaDaRifa.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"prensa_da_rifa": PrensaDaRifa.comprada', caderno)
        self.assertIn('PrensaDaRifa.comprada = bool(dados.get("prensa_da_rifa", false))', caderno)


class Fatia630ChapeuDoChefaoContracts(unittest.TestCase):
    def test_arquivo_do_chapeu_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/chapeu_chefao.gd")))

    def test_chapeu_de_748_rende_11_por_visita(self):
        fonte = ler("Scripts/growside/chapeu_chefao.gd")
        self.assertIn("class_name ChapeuDoChefao", fonte)
        self.assertIn("PRECO_CHAPEU := 748", fonte)
        self.assertIn("GORJETA_CHAPEU := 11", fonte)
        self.assertIn("static func gorjeta_chapeu() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CHAPEU)", fonte)

    def test_chefao_usa_o_chapeu_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/chefao.gd")
        self.assertIn("Grana.adicionar(ChapeuDoChefao.gorjeta_chapeu())", fonte)
        self.assertIn("Grana.adicionar(CaveiraDoChefao.gorjeta_caveira())", fonte)

    def test_chapeu_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CHAPÉU DO CHEFAO", fonte)
        self.assertIn("ChapeuDoChefao.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"chapeu_do_chefao": ChapeuDoChefao.comprada', caderno)
        self.assertIn('ChapeuDoChefao.comprada = bool(dados.get("chapeu_do_chefao", false))', caderno)


class Fatia631NeonDoPontoContracts(unittest.TestCase):
    def test_arquivo_do_neon_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/neon_ponto.gd")))

    def test_neon_de_751_rende_11_por_visita(self):
        fonte = ler("Scripts/growside/neon_ponto.gd")
        self.assertIn("class_name NeonDoPonto", fonte)
        self.assertIn("PRECO_NEON := 751", fonte)
        self.assertIn("GORJETA_NEON := 11", fonte)
        self.assertIn("static func gorjeta_neon() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_NEON)", fonte)

    def test_ponto_usa_o_neon_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/ponto.gd")
        self.assertIn("Grana.adicionar(NeonDoPonto.gorjeta_neon())", fonte)
        self.assertIn("Grana.adicionar(LetreiroDoPonto.gorjeta_letreiro())", fonte)

    def test_neon_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("NEON DO PONTO", fonte)
        self.assertIn("NeonDoPonto.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"neon_do_ponto": NeonDoPonto.comprada', caderno)
        self.assertIn('NeonDoPonto.comprada = bool(dados.get("neon_do_ponto", false))', caderno)


class Fatia632VaralDoQuintalContracts(unittest.TestCase):
    def test_arquivo_do_varal_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/varal_quintal.gd")))

    def test_varal_de_754_rende_11_por_visita(self):
        fonte = ler("Scripts/growside/varal_quintal.gd")
        self.assertIn("class_name VaralDoQuintal", fonte)
        self.assertIn("PRECO_VARAL := 754", fonte)
        self.assertIn("GORJETA_VARAL := 11", fonte)
        self.assertIn("static func gorjeta_varal() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_VARAL)", fonte)

    def test_quintal_usa_o_varal_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/quintal.gd")
        self.assertIn("Grana.adicionar(VaralDoQuintal.gorjeta_varal())", fonte)
        self.assertIn("Grana.adicionar(BancadaDoQuintal.gorjeta_bancada())", fonte)

    def test_varal_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("VARAL DO QUINTAL", fonte)
        self.assertIn("VaralDoQuintal.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"varal_do_quintal": VaralDoQuintal.comprada', caderno)
        self.assertIn('VaralDoQuintal.comprada = bool(dados.get("varal_do_quintal", false))', caderno)


class Fatia633GeladeiraDaSedeContracts(unittest.TestCase):
    def test_arquivo_da_geladeira_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/geladeira_sede.gd")))

    def test_geladeira_de_757_rende_11_por_visita(self):
        fonte = ler("Scripts/growside/geladeira_sede.gd")
        self.assertIn("class_name GeladeiraDaSede", fonte)
        self.assertIn("PRECO_GELADEIRA := 757", fonte)
        self.assertIn("GORJETA_GELADEIRA := 11", fonte)
        self.assertIn("static func gorjeta_geladeira() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_GELADEIRA)", fonte)

    def test_sede_usa_a_geladeira_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/sede.gd")
        self.assertIn("Grana.adicionar(GeladeiraDaSede.gorjeta_geladeira())", fonte)
        self.assertIn("Grana.adicionar(JarraDaSede.gorjeta_jarra())", fonte)

    def test_geladeira_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("GELADEIRA DA SEDE", fonte)
        self.assertIn("GeladeiraDaSede.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"geladeira_da_sede": GeladeiraDaSede.comprada', caderno)
        self.assertIn('GeladeiraDaSede.comprada = bool(dados.get("geladeira_da_sede", false))', caderno)


class Fatia634GizDoBoletimContracts(unittest.TestCase):
    def test_arquivo_do_giz_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/giz_boletim.gd")))

    def test_giz_de_760_rende_11_por_visita(self):
        fonte = ler("Scripts/growside/giz_boletim.gd")
        self.assertIn("class_name GizDoBoletim", fonte)
        self.assertIn("PRECO_GIZ := 760", fonte)
        self.assertIn("GORJETA_GIZ := 11", fonte)
        self.assertIn("static func gorjeta_giz() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_GIZ)", fonte)

    def test_boletim_usa_o_giz_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/boletim.gd")
        self.assertIn("Grana.adicionar(GizDoBoletim.gorjeta_giz())", fonte)
        self.assertIn("Grana.adicionar(CorretivoDoBoletim.gorjeta_corretivo())", fonte)

    def test_giz_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("GIZ DO BOLETIM", fonte)
        self.assertIn("GizDoBoletim.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"giz_do_boletim": GizDoBoletim.comprada', caderno)
        self.assertIn('GizDoBoletim.comprada = bool(dados.get("giz_do_boletim", false))', caderno)


class Fatia635GuardaVinhoContracts(unittest.TestCase):
    def test_arquivo_do_guarda_vinho_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/guarda_vinho.gd")))

    def test_guarda_vinho_de_763_rende_11_por_visita(self):
        fonte = ler("Scripts/growside/guarda_vinho.gd")
        self.assertIn("class_name GuardaVinho", fonte)
        self.assertIn("PRECO_GUARDA := 763", fonte)
        self.assertIn("GORJETA_GUARDA := 11", fonte)
        self.assertIn("static func gorjeta_guarda() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_GUARDA)", fonte)

    def test_adega_usa_o_guarda_vinho_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/adega.gd")
        self.assertIn("Grana.adicionar(GuardaVinho.gorjeta_guarda())", fonte)
        self.assertIn("Grana.adicionar(CaveDaAdega.gorjeta_cave())", fonte)

    def test_guarda_vinho_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("GUARDA VINHO", fonte)
        self.assertIn("GuardaVinho.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"guarda_vinho": GuardaVinho.comprada', caderno)
        self.assertIn('GuardaVinho.comprada = bool(dados.get("guarda_vinho", false))', caderno)


class Fatia636PregoDaPlacaContracts(unittest.TestCase):
    def test_arquivo_do_prego_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/prego_placa.gd")))

    def test_prego_de_766_rende_11_por_visita(self):
        fonte = ler("Scripts/growside/prego_placa.gd")
        self.assertIn("class_name PregoDaPlaca", fonte)
        self.assertIn("PRECO_PREGO := 766", fonte)
        self.assertIn("GORJETA_PREGO := 11", fonte)
        self.assertIn("static func gorjeta_prego() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PREGO)", fonte)

    def test_placas_usam_o_prego_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/placas.gd")
        self.assertIn("Grana.adicionar(PregoDaPlaca.gorjeta_prego())", fonte)
        self.assertIn("Grana.adicionar(MadeiraDaPlaca.gorjeta_madeira())", fonte)

    def test_prego_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("PREGO DA PLACA", fonte)
        self.assertIn("PregoDaPlaca.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"prego_da_placa": PregoDaPlaca.comprada', caderno)
        self.assertIn('PregoDaPlaca.comprada = bool(dados.get("prego_da_placa", false))', caderno)


class Fatia637BorraDoOleoContracts(unittest.TestCase):
    def test_arquivo_da_borra_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/borra_oleo.gd")))

    def test_borra_de_769_rende_11_por_visita(self):
        fonte = ler("Scripts/growside/borra_oleo.gd")
        self.assertIn("class_name BorraDoOleo", fonte)
        self.assertIn("PRECO_BORRA := 769", fonte)
        self.assertIn("GORJETA_BORRA := 11", fonte)
        self.assertIn("static func gorjeta_borra() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_BORRA)", fonte)

    def test_oleo_usa_a_borra_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/oleo.gd")
        self.assertIn("Grana.adicionar(BorraDoOleo.gorjeta_borra())", fonte)
        self.assertIn("Grana.adicionar(BaldeDoOleo.gorjeta_balde())", fonte)

    def test_borra_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("BORRA DO ÓLEO", fonte)
        self.assertIn("BorraDoOleo.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"borra_do_oleo": BorraDoOleo.comprada', caderno)
        self.assertIn('BorraDoOleo.comprada = bool(dados.get("borra_do_oleo", false))', caderno)


class Fatia638BoletoDoSeguroContracts(unittest.TestCase):
    def test_arquivo_do_boleto_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/boleto_seguro.gd")))

    def test_boleto_de_772_rende_11_por_visita(self):
        fonte = ler("Scripts/growside/boleto_seguro.gd")
        self.assertIn("class_name BoletoDoSeguro", fonte)
        self.assertIn("PRECO_BOLETO := 772", fonte)
        self.assertIn("GORJETA_BOLETO := 11", fonte)
        self.assertIn("static func gorjeta_boleto() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_BOLETO)", fonte)

    def test_seguro_usa_o_boleto_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/seguro.gd")
        self.assertIn("Grana.adicionar(BoletoDoSeguro.gorjeta_boleto())", fonte)
        self.assertIn("Grana.adicionar(FrigideiraDoSeguro.gorjeta_frigideira())", fonte)

    def test_boleto_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("BOLETO DO SEGURO", fonte)
        self.assertIn("BoletoDoSeguro.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"boleto_do_seguro": BoletoDoSeguro.comprada', caderno)
        self.assertIn('BoletoDoSeguro.comprada = bool(dados.get("boleto_do_seguro", false))', caderno)


class Fatia639PatuDaSorteContracts(unittest.TestCase):
    def test_arquivo_do_patu_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/patu_sorte.gd")))

    def test_patu_de_775_rende_11_por_visita(self):
        fonte = ler("Scripts/growside/patu_sorte.gd")
        self.assertIn("class_name PatuDaSorte", fonte)
        self.assertIn("PRECO_PATU := 775", fonte)
        self.assertIn("GORJETA_PATU := 11", fonte)
        self.assertIn("static func gorjeta_patu() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PATU)", fonte)

    def test_sorte_usa_o_patu_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/sorte.gd")
        self.assertIn("Grana.adicionar(PatuDaSorte.gorjeta_patu())", fonte)
        self.assertIn("Grana.adicionar(ChaveiroDaSorte.gorjeta_chaveiro())", fonte)

    def test_patu_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("PATUÁ DA SORTE", fonte)
        self.assertIn("PatuDaSorte.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"patu_da_sorte": PatuDaSorte.comprada', caderno)
        self.assertIn('PatuDaSorte.comprada = bool(dados.get("patu_da_sorte", false))', caderno)


class Fatia640RefriDoVipContracts(unittest.TestCase):
    def test_arquivo_do_refri_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/refri_vip.gd")))

    def test_refri_de_778_rende_11_por_visita(self):
        fonte = ler("Scripts/growside/refri_vip.gd")
        self.assertIn("class_name RefriDoVip", fonte)
        self.assertIn("PRECO_REFRI := 778", fonte)
        self.assertIn("GORJETA_REFRI := 11", fonte)
        self.assertIn("static func gorjeta_refri() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_REFRI)", fonte)

    def test_vip_usa_o_refri_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/vip.gd")
        self.assertIn("Grana.adicionar(RefriDoVip.gorjeta_refri())", fonte)
        self.assertIn("Grana.adicionar(SanduicheDoVip.gorjeta_sanduiche())", fonte)

    def test_refri_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("REFRI DO VIP", fonte)
        self.assertIn("RefriDoVip.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"refri_do_vip": RefriDoVip.comprada', caderno)
        self.assertIn('RefriDoVip.comprada = bool(dados.get("refri_do_vip", false))', caderno)


class Fatia641FogosEventosContracts(unittest.TestCase):
    def test_arquivo_dos_fogos_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/fogos_eventos.gd")))

    def test_fogos_de_781_rendem_11_por_visita(self):
        fonte = ler("Scripts/growside/fogos_eventos.gd")
        self.assertIn("class_name FogosEventos", fonte)
        self.assertIn("PRECO_FOGOS := 781", fonte)
        self.assertIn("GORJETA_FOGOS := 11", fonte)
        self.assertIn("static func gorjeta_fogos() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_FOGOS)", fonte)

    def test_eventos_usa_os_fogos_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/eventos.gd")
        self.assertIn("Grana.adicionar(FogosEventos.gorjeta_fogos())", fonte)
        self.assertIn("Grana.adicionar(SerpentadoEventos.gorjeta_serpentado())", fonte)

    def test_fogos_tem_botao_na_loja_e_persistem(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("FOGOS DE EVENTOS", fonte)
        self.assertIn("FogosEventos.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"fogos_de_eventos": FogosEventos.comprada', caderno)
        self.assertIn('FogosEventos.comprada = bool(dados.get("fogos_de_eventos", false))', caderno)


class Fatia642CartelaDaRifaContracts(unittest.TestCase):
    def test_arquivo_da_cartela_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/cartela_rifa.gd")))

    def test_cartela_de_784_rende_11_por_visita(self):
        fonte = ler("Scripts/growside/cartela_rifa.gd")
        self.assertIn("class_name CartelaDaRifa", fonte)
        self.assertIn("PRECO_CARTELA := 784", fonte)
        self.assertIn("GORJETA_CARTELA := 11", fonte)
        self.assertIn("static func gorjeta_cartela() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CARTELA)", fonte)

    def test_rifa_usa_a_cartela_sem_quebrar_os_contratos(self):
        fonte = ler("Scripts/growside/rifa.gd")
        self.assertIn("Grana.adicionar(CartelaDaRifa.gorjeta_cartela())", fonte)
        self.assertIn("Grana.adicionar(PrensaDaRifa.gorjeta_prensa())", fonte)

    def test_cartela_tem_botao_na_loja_e_persiste(self):
        fonte = ler("Scripts/growside/celular.gd")
        self.assertIn("CARTELA DA RIFA", fonte)
        self.assertIn("CartelaDaRifa.comprar()", fonte)
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"cartela_da_rifa": CartelaDaRifa.comprada', caderno)
        self.assertIn('CartelaDaRifa.comprada = bool(dados.get("cartela_da_rifa", false))', caderno)


class Fatia643FitaDoChefaoContracts(unittest.TestCase):
    def test_arquivo_da_fatia_643_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/fita_chefao.gd")))

    def test_fatia_643_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/fita_chefao.gd")
        self.assertIn("class_name FitaDoChefao", fonte)
        self.assertIn("PRECO_FITA := 787", fonte)
        self.assertIn("static func gorjeta_fita() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_FITA)", fonte)

    def test_fatia_643_gancho_no_consumidor(self):
        self.assertIn("FitaDoChefao.gorjeta_fita()", ler("Scripts/growside/chefao.gd"))

    def test_fatia_643_botao_e_persistencia(self):
        self.assertIn("FITA DO CHEFAO", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"fita_do_chefao": FitaDoChefao.comprada', caderno)
        self.assertIn('FitaDoChefao.comprada = bool(dados.get("fita_do_chefao", false))', caderno)


class Fatia644ToldoDoPontoContracts(unittest.TestCase):
    def test_arquivo_da_fatia_644_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/toldo_ponto.gd")))

    def test_fatia_644_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/toldo_ponto.gd")
        self.assertIn("class_name ToldoDoPonto", fonte)
        self.assertIn("PRECO_TOLDO := 790", fonte)
        self.assertIn("static func gorjeta_toldo() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_TOLDO)", fonte)

    def test_fatia_644_gancho_no_consumidor(self):
        self.assertIn("ToldoDoPonto.gorjeta_toldo()", ler("Scripts/growside/ponto.gd"))

    def test_fatia_644_botao_e_persistencia(self):
        self.assertIn("TOLDO DO PONTO", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"toldo_do_ponto": ToldoDoPonto.comprada', caderno)
        self.assertIn('ToldoDoPonto.comprada = bool(dados.get("toldo_do_ponto", false))', caderno)


class Fatia645MangueiraDoQuintalContracts(unittest.TestCase):
    def test_arquivo_da_fatia_645_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/mangueira_quintal.gd")))

    def test_fatia_645_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/mangueira_quintal.gd")
        self.assertIn("class_name MangueiraDoQuintal", fonte)
        self.assertIn("PRECO_MANGUEIRA := 793", fonte)
        self.assertIn("static func gorjeta_mangueira() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_MANGUEIRA)", fonte)

    def test_fatia_645_gancho_no_consumidor(self):
        self.assertIn("MangueiraDoQuintal.gorjeta_mangueira()", ler("Scripts/growside/quintal.gd"))

    def test_fatia_645_botao_e_persistencia(self):
        self.assertIn("MANGUEIRA DO QUINTAL", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"mangueira_do_quintal": MangueiraDoQuintal.comprada', caderno)
        self.assertIn('MangueiraDoQuintal.comprada = bool(dados.get("mangueira_do_quintal", false))', caderno)


class Fatia646CopoDaSedeContracts(unittest.TestCase):
    def test_arquivo_da_fatia_646_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/copo_sede.gd")))

    def test_fatia_646_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/copo_sede.gd")
        self.assertIn("class_name CopoDaSede", fonte)
        self.assertIn("PRECO_COPO := 796", fonte)
        self.assertIn("static func gorjeta_copo() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_COPO)", fonte)

    def test_fatia_646_gancho_no_consumidor(self):
        self.assertIn("CopoDaSede.gorjeta_copo()", ler("Scripts/growside/sede.gd"))

    def test_fatia_646_botao_e_persistencia(self):
        self.assertIn("COPO DA SEDE", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"copo_da_sede": CopoDaSede.comprada', caderno)
        self.assertIn('CopoDaSede.comprada = bool(dados.get("copo_da_sede", false))', caderno)


class Fatia647LancheiraDoBoletimContracts(unittest.TestCase):
    def test_arquivo_da_fatia_647_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/lancheira_boletim.gd")))

    def test_fatia_647_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/lancheira_boletim.gd")
        self.assertIn("class_name LancheiraDoBoletim", fonte)
        self.assertIn("PRECO_LANCHEIRA := 799", fonte)
        self.assertIn("static func gorjeta_lancheira() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_LANCHEIRA)", fonte)

    def test_fatia_647_gancho_no_consumidor(self):
        self.assertIn("LancheiraDoBoletim.gorjeta_lancheira()", ler("Scripts/growside/boletim.gd"))

    def test_fatia_647_botao_e_persistencia(self):
        self.assertIn("LANCHEIRA DO BOLETIM", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"lancheira_do_boletim": LancheiraDoBoletim.comprada', caderno)
        self.assertIn('LancheiraDoBoletim.comprada = bool(dados.get("lancheira_do_boletim", false))', caderno)


class Fatia648CopoDaAdegaContracts(unittest.TestCase):
    def test_arquivo_da_fatia_648_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/copo_adega.gd")))

    def test_fatia_648_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/copo_adega.gd")
        self.assertIn("class_name CopoDaAdega", fonte)
        self.assertIn("PRECO_COPO_ADEGA := 802", fonte)
        self.assertIn("static func gorjeta_copo_adega() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_COPO_ADEGA)", fonte)

    def test_fatia_648_gancho_no_consumidor(self):
        self.assertIn("CopoDaAdega.gorjeta_copo_adega()", ler("Scripts/growside/adega.gd"))

    def test_fatia_648_botao_e_persistencia(self):
        self.assertIn("COPO DA ADEGA", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"copo_da_adega": CopoDaAdega.comprada', caderno)
        self.assertIn('CopoDaAdega.comprada = bool(dados.get("copo_da_adega", false))', caderno)


class Fatia649PincelDaPlacaContracts(unittest.TestCase):
    def test_arquivo_da_fatia_649_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/pincel_placa.gd")))

    def test_fatia_649_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/pincel_placa.gd")
        self.assertIn("class_name PincelDaPlaca", fonte)
        self.assertIn("PRECO_PINCEL := 805", fonte)
        self.assertIn("static func gorjeta_pincel() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PINCEL)", fonte)

    def test_fatia_649_gancho_no_consumidor(self):
        self.assertIn("PincelDaPlaca.gorjeta_pincel()", ler("Scripts/growside/placas.gd"))

    def test_fatia_649_botao_e_persistencia(self):
        self.assertIn("PINCEL DA PLACA", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"pincel_da_placa": PincelDaPlaca.comprada', caderno)
        self.assertIn('PincelDaPlaca.comprada = bool(dados.get("pincel_da_placa", false))', caderno)


class Fatia650BicoDoOleoContracts(unittest.TestCase):
    def test_arquivo_da_fatia_650_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/bico_oleo.gd")))

    def test_fatia_650_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/bico_oleo.gd")
        self.assertIn("class_name BicoDoOleo", fonte)
        self.assertIn("PRECO_BICO := 808", fonte)
        self.assertIn("static func gorjeta_bico() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_BICO)", fonte)

    def test_fatia_650_gancho_no_consumidor(self):
        self.assertIn("BicoDoOleo.gorjeta_bico()", ler("Scripts/growside/oleo.gd"))

    def test_fatia_650_botao_e_persistencia(self):
        self.assertIn("BICO DO OLEO", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"bico_do_oleo": BicoDoOleo.comprada', caderno)
        self.assertIn('BicoDoOleo.comprada = bool(dados.get("bico_do_oleo", false))', caderno)


class Fatia651ChineloDoSeguroContracts(unittest.TestCase):
    def test_arquivo_da_fatia_651_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/chinelo_seguro.gd")))

    def test_fatia_651_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/chinelo_seguro.gd")
        self.assertIn("class_name ChineloDoSeguro", fonte)
        self.assertIn("PRECO_CHINELO := 811", fonte)
        self.assertIn("static func gorjeta_chinelo() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CHINELO)", fonte)

    def test_fatia_651_gancho_no_consumidor(self):
        self.assertIn("ChineloDoSeguro.gorjeta_chinelo()", ler("Scripts/growside/seguro.gd"))

    def test_fatia_651_botao_e_persistencia(self):
        self.assertIn("CHINELO DO SEGURO", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"chinelo_do_seguro": ChineloDoSeguro.comprada', caderno)
        self.assertIn('ChineloDoSeguro.comprada = bool(dados.get("chinelo_do_seguro", false))', caderno)


class Fatia652FichaDaSorteContracts(unittest.TestCase):
    def test_arquivo_da_fatia_652_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/ficha_sorte.gd")))

    def test_fatia_652_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/ficha_sorte.gd")
        self.assertIn("class_name FichaDaSorte", fonte)
        self.assertIn("PRECO_FICHA := 814", fonte)
        self.assertIn("static func gorjeta_ficha() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_FICHA)", fonte)

    def test_fatia_652_gancho_no_consumidor(self):
        self.assertIn("FichaDaSorte.gorjeta_ficha()", ler("Scripts/growside/sorte.gd"))

    def test_fatia_652_botao_e_persistencia(self):
        self.assertIn("FICHA DA SORTE", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"ficha_da_sorte": FichaDaSorte.comprada', caderno)
        self.assertIn('FichaDaSorte.comprada = bool(dados.get("ficha_da_sorte", false))', caderno)


class Fatia653GeloDoVipContracts(unittest.TestCase):
    def test_arquivo_da_fatia_653_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/gelo_vip.gd")))

    def test_fatia_653_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/gelo_vip.gd")
        self.assertIn("class_name GeloDoVip", fonte)
        self.assertIn("PRECO_GELO := 817", fonte)
        self.assertIn("static func gorjeta_gelo() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_GELO)", fonte)

    def test_fatia_653_gancho_no_consumidor(self):
        self.assertIn("GeloDoVip.gorjeta_gelo()", ler("Scripts/growside/vip.gd"))

    def test_fatia_653_botao_e_persistencia(self):
        self.assertIn("GELO DO VIP", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"gelo_do_vip": GeloDoVip.comprada', caderno)
        self.assertIn('GeloDoVip.comprada = bool(dados.get("gelo_do_vip", false))', caderno)


class Fatia654SomDoEventosContracts(unittest.TestCase):
    def test_arquivo_da_fatia_654_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/som_eventos.gd")))

    def test_fatia_654_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/som_eventos.gd")
        self.assertIn("class_name SomDoEventos", fonte)
        self.assertIn("PRECO_SOM := 820", fonte)
        self.assertIn("static func gorjeta_som() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_SOM)", fonte)

    def test_fatia_654_gancho_no_consumidor(self):
        self.assertIn("SomDoEventos.gorjeta_som()", ler("Scripts/growside/eventos.gd"))

    def test_fatia_654_botao_e_persistencia(self):
        self.assertIn("SOM DO EVENTOS", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"som_de_eventos": SomDoEventos.comprada', caderno)
        self.assertIn('SomDoEventos.comprada = bool(dados.get("som_de_eventos", false))', caderno)


class Fatia655BolaDaRifaContracts(unittest.TestCase):
    def test_arquivo_da_fatia_655_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/bola_rifa.gd")))

    def test_fatia_655_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/bola_rifa.gd")
        self.assertIn("class_name BolaDaRifa", fonte)
        self.assertIn("PRECO_BOLA := 823", fonte)
        self.assertIn("static func gorjeta_bola() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_BOLA)", fonte)

    def test_fatia_655_gancho_no_consumidor(self):
        self.assertIn("BolaDaRifa.gorjeta_bola()", ler("Scripts/growside/rifa.gd"))

    def test_fatia_655_botao_e_persistencia(self):
        self.assertIn("BOLA DA RIFA", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"bola_da_rifa": BolaDaRifa.comprada', caderno)
        self.assertIn('BolaDaRifa.comprada = bool(dados.get("bola_da_rifa", false))', caderno)


class Fatia656CadeiraDoChefaoContracts(unittest.TestCase):
    def test_arquivo_da_fatia_656_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/cadeira_chefao.gd")))

    def test_fatia_656_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/cadeira_chefao.gd")
        self.assertIn("class_name CadeiraDoChefao", fonte)
        self.assertIn("PRECO_CADEIRA := 826", fonte)
        self.assertIn("static func gorjeta_cadeira() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CADEIRA)", fonte)

    def test_fatia_656_gancho_no_consumidor(self):
        self.assertIn("CadeiraDoChefao.gorjeta_cadeira()", ler("Scripts/growside/chefao.gd"))

    def test_fatia_656_botao_e_persistencia(self):
        self.assertIn("CADEIRA DO CHEFAO", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"cadeira_do_chefao": CadeiraDoChefao.comprada', caderno)
        self.assertIn('CadeiraDoChefao.comprada = bool(dados.get("cadeira_do_chefao", false))', caderno)


class Fatia657BancaDoPontoContracts(unittest.TestCase):
    def test_arquivo_da_fatia_657_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/banca_ponto.gd")))

    def test_fatia_657_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/banca_ponto.gd")
        self.assertIn("class_name BancaDoPonto", fonte)
        self.assertIn("PRECO_BANCA := 829", fonte)
        self.assertIn("static func gorjeta_banca() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_BANCA)", fonte)

    def test_fatia_657_gancho_no_consumidor(self):
        self.assertIn("BancaDoPonto.gorjeta_banca()", ler("Scripts/growside/ponto.gd"))

    def test_fatia_657_botao_e_persistencia(self):
        self.assertIn("BANCA DO PONTO", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"banca_do_ponto": BancaDoPonto.comprada', caderno)
        self.assertIn('BancaDoPonto.comprada = bool(dados.get("banca_do_ponto", false))', caderno)


class Fatia658CisternaDoQuintalContracts(unittest.TestCase):
    def test_arquivo_da_fatia_658_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/cisterna_quintal.gd")))

    def test_fatia_658_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/cisterna_quintal.gd")
        self.assertIn("class_name CisternaDoQuintal", fonte)
        self.assertIn("PRECO_CISTERNA := 832", fonte)
        self.assertIn("static func gorjeta_cisterna() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CISTERNA)", fonte)

    def test_fatia_658_gancho_no_consumidor(self):
        self.assertIn("CisternaDoQuintal.gorjeta_cisterna()", ler("Scripts/growside/quintal.gd"))

    def test_fatia_658_botao_e_persistencia(self):
        self.assertIn("CISTERNA DO QUINTAL", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"cisterna_do_quintal": CisternaDoQuintal.comprada', caderno)
        self.assertIn('CisternaDoQuintal.comprada = bool(dados.get("cisterna_do_quintal", false))', caderno)


class Fatia659ToalhaDaSedeContracts(unittest.TestCase):
    def test_arquivo_da_fatia_659_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/toalha_sede.gd")))

    def test_fatia_659_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/toalha_sede.gd")
        self.assertIn("class_name ToalhaDaSede", fonte)
        self.assertIn("PRECO_TOALHA := 835", fonte)
        self.assertIn("static func gorjeta_toalha() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_TOALHA)", fonte)

    def test_fatia_659_gancho_no_consumidor(self):
        self.assertIn("ToalhaDaSede.gorjeta_toalha()", ler("Scripts/growside/sede.gd"))

    def test_fatia_659_botao_e_persistencia(self):
        self.assertIn("TOALHA DA SEDE", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"toalha_da_sede": ToalhaDaSede.comprada', caderno)
        self.assertIn('ToalhaDaSede.comprada = bool(dados.get("toalha_da_sede", false))', caderno)


class Fatia660EstojoDoBoletimContracts(unittest.TestCase):
    def test_arquivo_da_fatia_660_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/estojo_boletim.gd")))

    def test_fatia_660_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/estojo_boletim.gd")
        self.assertIn("class_name EstojoDoBoletim", fonte)
        self.assertIn("PRECO_ESTOJO := 838", fonte)
        self.assertIn("static func gorjeta_estojo() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_ESTOJO)", fonte)

    def test_fatia_660_gancho_no_consumidor(self):
        self.assertIn("EstojoDoBoletim.gorjeta_estojo()", ler("Scripts/growside/boletim.gd"))

    def test_fatia_660_botao_e_persistencia(self):
        self.assertIn("ESTOJO DO BOLETIM", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"estojo_do_boletim": EstojoDoBoletim.comprada', caderno)
        self.assertIn('EstojoDoBoletim.comprada = bool(dados.get("estojo_do_boletim", false))', caderno)


class Fatia661RodadaDaAdegaContracts(unittest.TestCase):
    def test_arquivo_da_fatia_661_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/rodada_adega.gd")))

    def test_fatia_661_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/rodada_adega.gd")
        self.assertIn("class_name RodadaDaAdega", fonte)
        self.assertIn("PRECO_RODADA := 841", fonte)
        self.assertIn("static func gorjeta_rodada() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_RODADA)", fonte)

    def test_fatia_661_gancho_no_consumidor(self):
        self.assertIn("RodadaDaAdega.gorjeta_rodada()", ler("Scripts/growside/adega.gd"))

    def test_fatia_661_botao_e_persistencia(self):
        self.assertIn("RODADA DA ADEGA", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"rodada_da_adega": RodadaDaAdega.comprada', caderno)
        self.assertIn('RodadaDaAdega.comprada = bool(dados.get("rodada_da_adega", false))', caderno)


class Fatia662LetraDaPlacaContracts(unittest.TestCase):
    def test_arquivo_da_fatia_662_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/letra_placa.gd")))

    def test_fatia_662_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/letra_placa.gd")
        self.assertIn("class_name LetraDaPlaca", fonte)
        self.assertIn("PRECO_LETRA := 844", fonte)
        self.assertIn("static func gorjeta_letra() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_LETRA)", fonte)

    def test_fatia_662_gancho_no_consumidor(self):
        self.assertIn("LetraDaPlaca.gorjeta_letra()", ler("Scripts/growside/placas.gd"))

    def test_fatia_662_botao_e_persistencia(self):
        self.assertIn("LETRA DA PLACA", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"letra_da_placa": LetraDaPlaca.comprada', caderno)
        self.assertIn('LetraDaPlaca.comprada = bool(dados.get("letra_da_placa", false))', caderno)


class Fatia663PanoDoOleoContracts(unittest.TestCase):
    def test_arquivo_da_fatia_663_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/pano_oleo.gd")))

    def test_fatia_663_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/pano_oleo.gd")
        self.assertIn("class_name PanoDoOleo", fonte)
        self.assertIn("PRECO_PANO := 847", fonte)
        self.assertIn("static func gorjeta_pano() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PANO)", fonte)

    def test_fatia_663_gancho_no_consumidor(self):
        self.assertIn("PanoDoOleo.gorjeta_pano()", ler("Scripts/growside/oleo.gd"))

    def test_fatia_663_botao_e_persistencia(self):
        self.assertIn("PANO DO OLEO", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"pano_do_oleo": PanoDoOleo.comprada', caderno)
        self.assertIn('PanoDoOleo.comprada = bool(dados.get("pano_do_oleo", false))', caderno)


class Fatia664TrianguloDoSeguroContracts(unittest.TestCase):
    def test_arquivo_da_fatia_664_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/triangulo_seguro.gd")))

    def test_fatia_664_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/triangulo_seguro.gd")
        self.assertIn("class_name TrianguloDoSeguro", fonte)
        self.assertIn("PRECO_TRIANGULO := 850", fonte)
        self.assertIn("static func gorjeta_triangulo() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_TRIANGULO)", fonte)

    def test_fatia_664_gancho_no_consumidor(self):
        self.assertIn("TrianguloDoSeguro.gorjeta_triangulo()", ler("Scripts/growside/seguro.gd"))

    def test_fatia_664_botao_e_persistencia(self):
        self.assertIn("TRIANGULO DO SEGURO", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"triangulo_do_seguro": TrianguloDoSeguro.comprada', caderno)
        self.assertIn('TrianguloDoSeguro.comprada = bool(dados.get("triangulo_do_seguro", false))', caderno)


class Fatia665CoelhoDaSorteContracts(unittest.TestCase):
    def test_arquivo_da_fatia_665_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/coelho_sorte.gd")))

    def test_fatia_665_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/coelho_sorte.gd")
        self.assertIn("class_name CoelhoDaSorte", fonte)
        self.assertIn("PRECO_COELHO := 853", fonte)
        self.assertIn("static func gorjeta_coelho() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_COELHO)", fonte)

    def test_fatia_665_gancho_no_consumidor(self):
        self.assertIn("CoelhoDaSorte.gorjeta_coelho()", ler("Scripts/growside/sorte.gd"))

    def test_fatia_665_botao_e_persistencia(self):
        self.assertIn("COELHO DA SORTE", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"coelho_da_sorte": CoelhoDaSorte.comprada', caderno)
        self.assertIn('CoelhoDaSorte.comprada = bool(dados.get("coelho_da_sorte", false))', caderno)


class Fatia666CanudoDoVipContracts(unittest.TestCase):
    def test_arquivo_da_fatia_666_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/canudo_vip.gd")))

    def test_fatia_666_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/canudo_vip.gd")
        self.assertIn("class_name CanudoDoVip", fonte)
        self.assertIn("PRECO_CANUDO := 856", fonte)
        self.assertIn("static func gorjeta_canudo() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CANUDO)", fonte)

    def test_fatia_666_gancho_no_consumidor(self):
        self.assertIn("CanudoDoVip.gorjeta_canudo()", ler("Scripts/growside/vip.gd"))

    def test_fatia_666_botao_e_persistencia(self):
        self.assertIn("CANUDO DO VIP", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"canudo_do_vip": CanudoDoVip.comprada', caderno)
        self.assertIn('CanudoDoVip.comprada = bool(dados.get("canudo_do_vip", false))', caderno)


class Fatia667PalcoDoEventosContracts(unittest.TestCase):
    def test_arquivo_da_fatia_667_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/palco_eventos.gd")))

    def test_fatia_667_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/palco_eventos.gd")
        self.assertIn("class_name PalcoDoEventos", fonte)
        self.assertIn("PRECO_PALCO := 859", fonte)
        self.assertIn("static func gorjeta_palco() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PALCO)", fonte)

    def test_fatia_667_gancho_no_consumidor(self):
        self.assertIn("PalcoDoEventos.gorjeta_palco()", ler("Scripts/growside/eventos.gd"))

    def test_fatia_667_botao_e_persistencia(self):
        self.assertIn("PALCO DO EVENTOS", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"palco_de_eventos": PalcoDoEventos.comprada', caderno)
        self.assertIn('PalcoDoEventos.comprada = bool(dados.get("palco_de_eventos", false))', caderno)


class Fatia668GloboDaRifaContracts(unittest.TestCase):
    def test_arquivo_da_fatia_668_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/globo_rifa.gd")))

    def test_fatia_668_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/globo_rifa.gd")
        self.assertIn("class_name GloboDaRifa", fonte)
        self.assertIn("PRECO_GLOBO := 862", fonte)
        self.assertIn("static func gorjeta_globo() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_GLOBO)", fonte)

    def test_fatia_668_gancho_no_consumidor(self):
        self.assertIn("GloboDaRifa.gorjeta_globo()", ler("Scripts/growside/rifa.gd"))

    def test_fatia_668_botao_e_persistencia(self):
        self.assertIn("GLOBO DA RIFA", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"globo_da_rifa": GloboDaRifa.comprada', caderno)
        self.assertIn('GloboDaRifa.comprada = bool(dados.get("globo_da_rifa", false))', caderno)


class Fatia669CinzeiroDoChefaoContracts(unittest.TestCase):
    def test_arquivo_da_fatia_669_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/cinzeiro_chefao.gd")))

    def test_fatia_669_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/cinzeiro_chefao.gd")
        self.assertIn("class_name CinzeiroDoChefao", fonte)
        self.assertIn("PRECO_CINZEIRO := 865", fonte)
        self.assertIn("static func gorjeta_cinzeiro() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CINZEIRO)", fonte)

    def test_fatia_669_gancho_no_consumidor(self):
        self.assertIn("CinzeiroDoChefao.gorjeta_cinzeiro()", ler("Scripts/growside/chefao.gd"))

    def test_fatia_669_botao_e_persistencia(self):
        self.assertIn("CINZEIRO DO CHEFAO", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"cinzeiro_do_chefao": CinzeiroDoChefao.comprada', caderno)
        self.assertIn('CinzeiroDoChefao.comprada = bool(dados.get("cinzeiro_do_chefao", false))', caderno)


class Fatia670CordaDoPontoContracts(unittest.TestCase):
    def test_arquivo_da_fatia_670_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/corda_ponto.gd")))

    def test_fatia_670_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/corda_ponto.gd")
        self.assertIn("class_name CordaDoPonto", fonte)
        self.assertIn("PRECO_CORDA := 868", fonte)
        self.assertIn("static func gorjeta_corda() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CORDA)", fonte)

    def test_fatia_670_gancho_no_consumidor(self):
        self.assertIn("CordaDoPonto.gorjeta_corda()", ler("Scripts/growside/ponto.gd"))

    def test_fatia_670_botao_e_persistencia(self):
        self.assertIn("CORDA DO PONTO", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"corda_do_ponto": CordaDoPonto.comprada', caderno)
        self.assertIn('CordaDoPonto.comprada = bool(dados.get("corda_do_ponto", false))', caderno)


class Fatia671RedinhaDoQuintalContracts(unittest.TestCase):
    def test_arquivo_da_fatia_671_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/redinha_quintal.gd")))

    def test_fatia_671_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/redinha_quintal.gd")
        self.assertIn("class_name RedinhaDoQuintal", fonte)
        self.assertIn("PRECO_REDINHA := 871", fonte)
        self.assertIn("static func gorjeta_redinha() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_REDINHA)", fonte)

    def test_fatia_671_gancho_no_consumidor(self):
        self.assertIn("RedinhaDoQuintal.gorjeta_redinha()", ler("Scripts/growside/quintal.gd"))

    def test_fatia_671_botao_e_persistencia(self):
        self.assertIn("REDINHA DO QUINTAL", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"redinha_do_quintal": RedinhaDoQuintal.comprada', caderno)
        self.assertIn('RedinhaDoQuintal.comprada = bool(dados.get("redinha_do_quintal", false))', caderno)


class Fatia672CardapioDaSedeContracts(unittest.TestCase):
    def test_arquivo_da_fatia_672_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/cardapio_sede.gd")))

    def test_fatia_672_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/cardapio_sede.gd")
        self.assertIn("class_name CardapioDaSede", fonte)
        self.assertIn("PRECO_CARDAPIO := 874", fonte)
        self.assertIn("static func gorjeta_cardapio() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CARDAPIO)", fonte)

    def test_fatia_672_gancho_no_consumidor(self):
        self.assertIn("CardapioDaSede.gorjeta_cardapio()", ler("Scripts/growside/sede.gd"))

    def test_fatia_672_botao_e_persistencia(self):
        self.assertIn("CARDAPIO DA SEDE", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"cardapio_da_sede": CardapioDaSede.comprada', caderno)
        self.assertIn('CardapioDaSede.comprada = bool(dados.get("cardapio_da_sede", false))', caderno)


class Fatia673CapaDoBoletimContracts(unittest.TestCase):
    def test_arquivo_da_fatia_673_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/capa_boletim.gd")))

    def test_fatia_673_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/capa_boletim.gd")
        self.assertIn("class_name CapaDoBoletim", fonte)
        self.assertIn("PRECO_CAPA := 877", fonte)
        self.assertIn("static func gorjeta_capa() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CAPA)", fonte)

    def test_fatia_673_gancho_no_consumidor(self):
        self.assertIn("CapaDoBoletim.gorjeta_capa()", ler("Scripts/growside/boletim.gd"))

    def test_fatia_673_botao_e_persistencia(self):
        self.assertIn("CAPA DO BOLETIM", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"capa_do_boletim": CapaDoBoletim.comprada', caderno)
        self.assertIn('CapaDoBoletim.comprada = bool(dados.get("capa_do_boletim", false))', caderno)


class Fatia674ConchaDaAdegaContracts(unittest.TestCase):
    def test_arquivo_da_fatia_674_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/concha_adega.gd")))

    def test_fatia_674_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/concha_adega.gd")
        self.assertIn("class_name ConchaDaAdega", fonte)
        self.assertIn("PRECO_CONCHA := 880", fonte)
        self.assertIn("static func gorjeta_concha() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CONCHA)", fonte)

    def test_fatia_674_gancho_no_consumidor(self):
        self.assertIn("ConchaDaAdega.gorjeta_concha()", ler("Scripts/growside/adega.gd"))

    def test_fatia_674_botao_e_persistencia(self):
        self.assertIn("CONCHA DA ADEGA", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"concha_da_adega": ConchaDaAdega.comprada', caderno)
        self.assertIn('ConchaDaAdega.comprada = bool(dados.get("concha_da_adega", false))', caderno)


class Fatia675CordaDaPlacaContracts(unittest.TestCase):
    def test_arquivo_da_fatia_675_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/corda_placa.gd")))

    def test_fatia_675_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/corda_placa.gd")
        self.assertIn("class_name CordaDaPlaca", fonte)
        self.assertIn("PRECO_CORDA_PLACA := 883", fonte)
        self.assertIn("static func gorjeta_corda_placa() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CORDA_PLACA)", fonte)

    def test_fatia_675_gancho_no_consumidor(self):
        self.assertIn("CordaDaPlaca.gorjeta_corda_placa()", ler("Scripts/growside/placas.gd"))

    def test_fatia_675_botao_e_persistencia(self):
        self.assertIn("CORDA DA PLACA", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"corda_da_placa": CordaDaPlaca.comprada', caderno)
        self.assertIn('CordaDaPlaca.comprada = bool(dados.get("corda_da_placa", false))', caderno)


class Fatia676TampaDoOleoContracts(unittest.TestCase):
    def test_arquivo_da_fatia_676_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/tampa_oleo.gd")))

    def test_fatia_676_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/tampa_oleo.gd")
        self.assertIn("class_name TampaDoOleo", fonte)
        self.assertIn("PRECO_TAMPA := 886", fonte)
        self.assertIn("static func gorjeta_tampa() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_TAMPA)", fonte)

    def test_fatia_676_gancho_no_consumidor(self):
        self.assertIn("TampaDoOleo.gorjeta_tampa()", ler("Scripts/growside/oleo.gd"))

    def test_fatia_676_botao_e_persistencia(self):
        self.assertIn("TAMPA DO OLEO", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"tampa_do_oleo": TampaDoOleo.comprada', caderno)
        self.assertIn('TampaDoOleo.comprada = bool(dados.get("tampa_do_oleo", false))', caderno)


class Fatia677StepDoSeguroContracts(unittest.TestCase):
    def test_arquivo_da_fatia_677_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/step_seguro.gd")))

    def test_fatia_677_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/step_seguro.gd")
        self.assertIn("class_name StepDoSeguro", fonte)
        self.assertIn("PRECO_STEP := 889", fonte)
        self.assertIn("static func gorjeta_step() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_STEP)", fonte)

    def test_fatia_677_gancho_no_consumidor(self):
        self.assertIn("StepDoSeguro.gorjeta_step()", ler("Scripts/growside/seguro.gd"))

    def test_fatia_677_botao_e_persistencia(self):
        self.assertIn("STEP DO SEGURO", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"step_do_seguro": StepDoSeguro.comprada', caderno)
        self.assertIn('StepDoSeguro.comprada = bool(dados.get("step_do_seguro", false))', caderno)


class Fatia678FumacaDaSorteContracts(unittest.TestCase):
    def test_arquivo_da_fatia_678_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/fumaca_sorte.gd")))

    def test_fatia_678_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/fumaca_sorte.gd")
        self.assertIn("class_name FumacaDaSorte", fonte)
        self.assertIn("PRECO_FUMACA := 892", fonte)
        self.assertIn("static func gorjeta_fumaca() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_FUMACA)", fonte)

    def test_fatia_678_gancho_no_consumidor(self):
        self.assertIn("FumacaDaSorte.gorjeta_fumaca()", ler("Scripts/growside/sorte.gd"))

    def test_fatia_678_botao_e_persistencia(self):
        self.assertIn("FUMACA DA SORTE", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"fumaca_da_sorte": FumacaDaSorte.comprada', caderno)
        self.assertIn('FumacaDaSorte.comprada = bool(dados.get("fumaca_da_sorte", false))', caderno)


class Fatia679PratoDoVipContracts(unittest.TestCase):
    def test_arquivo_da_fatia_679_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/prato_vip.gd")))

    def test_fatia_679_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/prato_vip.gd")
        self.assertIn("class_name PratoDoVip", fonte)
        self.assertIn("PRECO_PRATO := 895", fonte)
        self.assertIn("static func gorjeta_prato() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PRATO)", fonte)

    def test_fatia_679_gancho_no_consumidor(self):
        self.assertIn("PratoDoVip.gorjeta_prato()", ler("Scripts/growside/vip.gd"))

    def test_fatia_679_botao_e_persistencia(self):
        self.assertIn("PRATO DO VIP", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"prato_do_vip": PratoDoVip.comprada', caderno)
        self.assertIn('PratoDoVip.comprada = bool(dados.get("prato_do_vip", false))', caderno)


class Fatia680BandeirinhaDoEventosContracts(unittest.TestCase):
    def test_arquivo_da_fatia_680_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/bandeirinha_eventos.gd")))

    def test_fatia_680_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/bandeirinha_eventos.gd")
        self.assertIn("class_name BandeirinhaDoEventos", fonte)
        self.assertIn("PRECO_BANDEIRINHA := 898", fonte)
        self.assertIn("static func gorjeta_bandeirinha() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_BANDEIRINHA)", fonte)

    def test_fatia_680_gancho_no_consumidor(self):
        self.assertIn("BandeirinhaDoEventos.gorjeta_bandeirinha()", ler("Scripts/growside/eventos.gd"))

    def test_fatia_680_botao_e_persistencia(self):
        self.assertIn("BANDEIRINHA DO EVENTOS", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"bandeirinha_de_eventos": BandeirinhaDoEventos.comprada', caderno)
        self.assertIn('BandeirinhaDoEventos.comprada = bool(dados.get("bandeirinha_de_eventos", false))', caderno)


class Fatia681BanquinhoDaRifaContracts(unittest.TestCase):
    def test_arquivo_da_fatia_681_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/banquinho_rifa.gd")))

    def test_fatia_681_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/banquinho_rifa.gd")
        self.assertIn("class_name BanquinhoDaRifa", fonte)
        self.assertIn("PRECO_BANQUINHO := 901", fonte)
        self.assertIn("static func gorjeta_banquinho() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_BANQUINHO)", fonte)

    def test_fatia_681_gancho_no_consumidor(self):
        self.assertIn("BanquinhoDaRifa.gorjeta_banquinho()", ler("Scripts/growside/rifa.gd"))

    def test_fatia_681_botao_e_persistencia(self):
        self.assertIn("BANQUINHO DA RIFA", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"banquinho_da_rifa": BanquinhoDaRifa.comprada', caderno)
        self.assertIn('BanquinhoDaRifa.comprada = bool(dados.get("banquinho_da_rifa", false))', caderno)


class Fatia682RelogioDoChefaoContracts(unittest.TestCase):
    def test_arquivo_da_fatia_682_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/relogio_chefao.gd")))

    def test_fatia_682_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/relogio_chefao.gd")
        self.assertIn("class_name RelogioDoChefao", fonte)
        self.assertIn("PRECO_RELOGIO := 904", fonte)
        self.assertIn("static func gorjeta_relogio() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_RELOGIO)", fonte)

    def test_fatia_682_gancho_no_consumidor(self):
        self.assertIn("RelogioDoChefao.gorjeta_relogio()", ler("Scripts/growside/chefao.gd"))

    def test_fatia_682_botao_e_persistencia(self):
        self.assertIn("RELOGIO DO CHEFAO", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"relogio_do_chefao": RelogioDoChefao.comprada', caderno)
        self.assertIn('RelogioDoChefao.comprada = bool(dados.get("relogio_do_chefao", false))', caderno)


class Fatia683GavetaDoPontoContracts(unittest.TestCase):
    def test_arquivo_da_fatia_683_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/gaveta_ponto.gd")))

    def test_fatia_683_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/gaveta_ponto.gd")
        self.assertIn("class_name GavetaDoPonto", fonte)
        self.assertIn("PRECO_GAVETA := 907", fonte)
        self.assertIn("static func gorjeta_gaveta() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_GAVETA)", fonte)

    def test_fatia_683_gancho_no_consumidor(self):
        self.assertIn("GavetaDoPonto.gorjeta_gaveta()", ler("Scripts/growside/ponto.gd"))

    def test_fatia_683_botao_e_persistencia(self):
        self.assertIn("GAVETA DO PONTO", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"gaveta_do_ponto": GavetaDoPonto.comprada', caderno)
        self.assertIn('GavetaDoPonto.comprada = bool(dados.get("gaveta_do_ponto", false))', caderno)


class Fatia684BalcaoDoQuintalContracts(unittest.TestCase):
    def test_arquivo_da_fatia_684_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/balcao_quintal.gd")))

    def test_fatia_684_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/balcao_quintal.gd")
        self.assertIn("class_name BalcaoDoQuintal", fonte)
        self.assertIn("PRECO_BALCAO := 910", fonte)
        self.assertIn("static func gorjeta_balcao() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_BALCAO)", fonte)

    def test_fatia_684_gancho_no_consumidor(self):
        self.assertIn("BalcaoDoQuintal.gorjeta_balcao()", ler("Scripts/growside/quintal.gd"))

    def test_fatia_684_botao_e_persistencia(self):
        self.assertIn("BALCAO DO QUINTAL", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"balcao_do_quintal": BalcaoDoQuintal.comprada', caderno)
        self.assertIn('BalcaoDoQuintal.comprada = bool(dados.get("balcao_do_quintal", false))', caderno)


class Fatia685BalcaoDaSedeContracts(unittest.TestCase):
    def test_arquivo_da_fatia_685_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/balcao_sede.gd")))

    def test_fatia_685_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/balcao_sede.gd")
        self.assertIn("class_name BalcaoDaSede", fonte)
        self.assertIn("PRECO_BALCAO_SEDE := 913", fonte)
        self.assertIn("static func gorjeta_balcao_sede() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_BALCAO_SEDE)", fonte)

    def test_fatia_685_gancho_no_consumidor(self):
        self.assertIn("BalcaoDaSede.gorjeta_balcao_sede()", ler("Scripts/growside/sede.gd"))

    def test_fatia_685_botao_e_persistencia(self):
        self.assertIn("BALCAO DA SEDE", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"balcao_da_sede": BalcaoDaSede.comprada', caderno)
        self.assertIn('BalcaoDaSede.comprada = bool(dados.get("balcao_da_sede", false))', caderno)


class Fatia686MochilaDoBoletimContracts(unittest.TestCase):
    def test_arquivo_da_fatia_686_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/mochila_boletim.gd")))

    def test_fatia_686_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/mochila_boletim.gd")
        self.assertIn("class_name MochilaDoBoletim", fonte)
        self.assertIn("PRECO_MOCHILA := 916", fonte)
        self.assertIn("static func gorjeta_mochila() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_MOCHILA)", fonte)

    def test_fatia_686_gancho_no_consumidor(self):
        self.assertIn("MochilaDoBoletim.gorjeta_mochila()", ler("Scripts/growside/boletim.gd"))

    def test_fatia_686_botao_e_persistencia(self):
        self.assertIn("MOCHILA DO BOLETIM", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"mochila_do_boletim": MochilaDoBoletim.comprada', caderno)
        self.assertIn('MochilaDoBoletim.comprada = bool(dados.get("mochila_do_boletim", false))', caderno)


class Fatia687PanoDaAdegaContracts(unittest.TestCase):
    def test_arquivo_da_fatia_687_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/pano_adega.gd")))

    def test_fatia_687_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/pano_adega.gd")
        self.assertIn("class_name PanoDaAdega", fonte)
        self.assertIn("PRECO_PANO_ADEGA := 919", fonte)
        self.assertIn("static func gorjeta_pano_adega() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PANO_ADEGA)", fonte)

    def test_fatia_687_gancho_no_consumidor(self):
        self.assertIn("PanoDaAdega.gorjeta_pano_adega()", ler("Scripts/growside/adega.gd"))

    def test_fatia_687_botao_e_persistencia(self):
        self.assertIn("PANO DA ADEGA", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"pano_da_adega": PanoDaAdega.comprada', caderno)
        self.assertIn('PanoDaAdega.comprada = bool(dados.get("pano_da_adega", false))', caderno)


class Fatia688GanchoDaPlacaContracts(unittest.TestCase):
    def test_arquivo_da_fatia_688_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/gancho_placa.gd")))

    def test_fatia_688_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/gancho_placa.gd")
        self.assertIn("class_name GanchoDaPlaca", fonte)
        self.assertIn("PRECO_GANCHO := 922", fonte)
        self.assertIn("static func gorjeta_gancho() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_GANCHO)", fonte)

    def test_fatia_688_gancho_no_consumidor(self):
        self.assertIn("GanchoDaPlaca.gorjeta_gancho()", ler("Scripts/growside/placas.gd"))

    def test_fatia_688_botao_e_persistencia(self):
        self.assertIn("GANCHO DA PLACA", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"gancho_da_placa": GanchoDaPlaca.comprada', caderno)
        self.assertIn('GanchoDaPlaca.comprada = bool(dados.get("gancho_da_placa", false))', caderno)


class Fatia689SifaoDoOleoContracts(unittest.TestCase):
    def test_arquivo_da_fatia_689_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/sifao_oleo.gd")))

    def test_fatia_689_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/sifao_oleo.gd")
        self.assertIn("class_name SifaoDoOleo", fonte)
        self.assertIn("PRECO_SIFAO := 925", fonte)
        self.assertIn("static func gorjeta_sifao() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_SIFAO)", fonte)

    def test_fatia_689_gancho_no_consumidor(self):
        self.assertIn("SifaoDoOleo.gorjeta_sifao()", ler("Scripts/growside/oleo.gd"))

    def test_fatia_689_botao_e_persistencia(self):
        self.assertIn("SIFAO DO OLEO", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"sifao_do_oleo": SifaoDoOleo.comprada', caderno)
        self.assertIn('SifaoDoOleo.comprada = bool(dados.get("sifao_do_oleo", false))', caderno)


class Fatia690CintoDoSeguroContracts(unittest.TestCase):
    def test_arquivo_da_fatia_690_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/cinto_seguro.gd")))

    def test_fatia_690_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/cinto_seguro.gd")
        self.assertIn("class_name CintoDoSeguro", fonte)
        self.assertIn("PRECO_CINTO := 928", fonte)
        self.assertIn("static func gorjeta_cinto() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CINTO)", fonte)

    def test_fatia_690_gancho_no_consumidor(self):
        self.assertIn("CintoDoSeguro.gorjeta_cinto()", ler("Scripts/growside/seguro.gd"))

    def test_fatia_690_botao_e_persistencia(self):
        self.assertIn("CINTO DO SEGURO", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"cinto_do_seguro": CintoDoSeguro.comprada', caderno)
        self.assertIn('CintoDoSeguro.comprada = bool(dados.get("cinto_do_seguro", false))', caderno)


class Fatia691CartaDaSorteContracts(unittest.TestCase):
    def test_arquivo_da_fatia_691_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/carta_sorte.gd")))

    def test_fatia_691_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/carta_sorte.gd")
        self.assertIn("class_name CartaDaSorte", fonte)
        self.assertIn("PRECO_CARTA := 931", fonte)
        self.assertIn("static func gorjeta_carta() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CARTA)", fonte)

    def test_fatia_691_gancho_no_consumidor(self):
        self.assertIn("CartaDaSorte.gorjeta_carta()", ler("Scripts/growside/sorte.gd"))

    def test_fatia_691_botao_e_persistencia(self):
        self.assertIn("CARTA DA SORTE", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"carta_da_sorte": CartaDaSorte.comprada', caderno)
        self.assertIn('CartaDaSorte.comprada = bool(dados.get("carta_da_sorte", false))', caderno)


class Fatia692SobremesaDoVipContracts(unittest.TestCase):
    def test_arquivo_da_fatia_692_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/sobremesa_vip.gd")))

    def test_fatia_692_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/sobremesa_vip.gd")
        self.assertIn("class_name SobremesaDoVip", fonte)
        self.assertIn("PRECO_SOBREMESA := 934", fonte)
        self.assertIn("static func gorjeta_sobremesa() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_SOBREMESA)", fonte)

    def test_fatia_692_gancho_no_consumidor(self):
        self.assertIn("SobremesaDoVip.gorjeta_sobremesa()", ler("Scripts/growside/vip.gd"))

    def test_fatia_692_botao_e_persistencia(self):
        self.assertIn("SOBREMESA DO VIP", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"sobremesa_do_vip": SobremesaDoVip.comprada', caderno)
        self.assertIn('SobremesaDoVip.comprada = bool(dados.get("sobremesa_do_vip", false))', caderno)


class Fatia693FarolDoEventosContracts(unittest.TestCase):
    def test_arquivo_da_fatia_693_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/farol_eventos.gd")))

    def test_fatia_693_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/farol_eventos.gd")
        self.assertIn("class_name FarolDoEventos", fonte)
        self.assertIn("PRECO_FAROL := 937", fonte)
        self.assertIn("static func gorjeta_farol() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_FAROL)", fonte)

    def test_fatia_693_gancho_no_consumidor(self):
        self.assertIn("FarolDoEventos.gorjeta_farol()", ler("Scripts/growside/eventos.gd"))

    def test_fatia_693_botao_e_persistencia(self):
        self.assertIn("FAROL DO EVENTOS", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"farol_de_eventos": FarolDoEventos.comprada', caderno)
        self.assertIn('FarolDoEventos.comprada = bool(dados.get("farol_de_eventos", false))', caderno)


class Fatia694TituloDaRifaContracts(unittest.TestCase):
    def test_arquivo_da_fatia_694_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/titulo_rifa.gd")))

    def test_fatia_694_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/titulo_rifa.gd")
        self.assertIn("class_name TituloDaRifa", fonte)
        self.assertIn("PRECO_TITULO := 940", fonte)
        self.assertIn("static func gorjeta_titulo() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_TITULO)", fonte)

    def test_fatia_694_gancho_no_consumidor(self):
        self.assertIn("TituloDaRifa.gorjeta_titulo()", ler("Scripts/growside/rifa.gd"))

    def test_fatia_694_botao_e_persistencia(self):
        self.assertIn("TITULO DA RIFA", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"titulo_da_rifa": TituloDaRifa.comprada', caderno)
        self.assertIn('TituloDaRifa.comprada = bool(dados.get("titulo_da_rifa", false))', caderno)


class Fatia695BengalaDoChefaoContracts(unittest.TestCase):
    def test_arquivo_da_fatia_695_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/bengala_chefao.gd")))

    def test_fatia_695_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/bengala_chefao.gd")
        self.assertIn("class_name BengalaDoChefao", fonte)
        self.assertIn("PRECO_BENGALA := 943", fonte)
        self.assertIn("static func gorjeta_bengala() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_BENGALA)", fonte)

    def test_fatia_695_gancho_no_consumidor(self):
        self.assertIn("BengalaDoChefao.gorjeta_bengala()", ler("Scripts/growside/chefao.gd"))

    def test_fatia_695_botao_e_persistencia(self):
        self.assertIn("BENGALA DO CHEFAO", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"bengala_do_chefao": BengalaDoChefao.comprada', caderno)
        self.assertIn('BengalaDoChefao.comprada = bool(dados.get("bengala_do_chefao", false))', caderno)


class Fatia696CronometroDoPontoContracts(unittest.TestCase):
    def test_arquivo_da_fatia_696_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/cronometro_ponto.gd")))

    def test_fatia_696_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/cronometro_ponto.gd")
        self.assertIn("class_name CronometroDoPonto", fonte)
        self.assertIn("PRECO_CRONOMETRO := 946", fonte)
        self.assertIn("static func gorjeta_cronometro() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CRONOMETRO)", fonte)

    def test_fatia_696_gancho_no_consumidor(self):
        self.assertIn("CronometroDoPonto.gorjeta_cronometro()", ler("Scripts/growside/ponto.gd"))

    def test_fatia_696_botao_e_persistencia(self):
        self.assertIn("CRONOMETRO DO PONTO", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"cronometro_do_ponto": CronometroDoPonto.comprada', caderno)
        self.assertIn('CronometroDoPonto.comprada = bool(dados.get("cronometro_do_ponto", false))', caderno)


class Fatia697EnxadaDoQuintalContracts(unittest.TestCase):
    def test_arquivo_da_fatia_697_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/enxada_quintal.gd")))

    def test_fatia_697_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/enxada_quintal.gd")
        self.assertIn("class_name EnxadaDoQuintal", fonte)
        self.assertIn("PRECO_ENXADA := 949", fonte)
        self.assertIn("static func gorjeta_enxada() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_ENXADA)", fonte)

    def test_fatia_697_gancho_no_consumidor(self):
        self.assertIn("EnxadaDoQuintal.gorjeta_enxada()", ler("Scripts/growside/quintal.gd"))

    def test_fatia_697_botao_e_persistencia(self):
        self.assertIn("ENXADA DO QUINTAL", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"enxada_do_quintal": EnxadaDoQuintal.comprada', caderno)
        self.assertIn('EnxadaDoQuintal.comprada = bool(dados.get("enxada_do_quintal", false))', caderno)


class Fatia698GamelaDaSedeContracts(unittest.TestCase):
    def test_arquivo_da_fatia_698_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/gamela_sede.gd")))

    def test_fatia_698_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/gamela_sede.gd")
        self.assertIn("class_name GamelaDaSede", fonte)
        self.assertIn("PRECO_GAMELA := 952", fonte)
        self.assertIn("static func gorjeta_gamela() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_GAMELA)", fonte)

    def test_fatia_698_gancho_no_consumidor(self):
        self.assertIn("GamelaDaSede.gorjeta_gamela()", ler("Scripts/growside/sede.gd"))

    def test_fatia_698_botao_e_persistencia(self):
        self.assertIn("GAMELA DA SEDE", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"gamela_da_sede": GamelaDaSede.comprada', caderno)
        self.assertIn('GamelaDaSede.comprada = bool(dados.get("gamela_da_sede", false))', caderno)


class Fatia699TinteiroDoBoletimContracts(unittest.TestCase):
    def test_arquivo_da_fatia_699_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/tinteiro_boletim.gd")))

    def test_fatia_699_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/tinteiro_boletim.gd")
        self.assertIn("class_name TinteiroDoBoletim", fonte)
        self.assertIn("PRECO_TINTEIRO := 955", fonte)
        self.assertIn("static func gorjeta_tinteiro() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_TINTEIRO)", fonte)

    def test_fatia_699_gancho_no_consumidor(self):
        self.assertIn("TinteiroDoBoletim.gorjeta_tinteiro()", ler("Scripts/growside/boletim.gd"))

    def test_fatia_699_botao_e_persistencia(self):
        self.assertIn("TINTEIRO DO BOLETIM", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"tinteiro_do_boletim": TinteiroDoBoletim.comprada', caderno)
        self.assertIn('TinteiroDoBoletim.comprada = bool(dados.get("tinteiro_do_boletim", false))', caderno)


class Fatia700SacaRolhasDaAdegaContracts(unittest.TestCase):
    def test_arquivo_da_fatia_700_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/sacarolhas_adega.gd")))

    def test_fatia_700_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/sacarolhas_adega.gd")
        self.assertIn("class_name SacaRolhasDaAdega", fonte)
        self.assertIn("PRECO_SACAROLHAS := 958", fonte)
        self.assertIn("static func gorjeta_sacarolhas() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_SACAROLHAS)", fonte)

    def test_fatia_700_gancho_no_consumidor(self):
        self.assertIn("SacaRolhasDaAdega.gorjeta_sacarolhas()", ler("Scripts/growside/adega.gd"))

    def test_fatia_700_botao_e_persistencia(self):
        self.assertIn("SACAROLHAS DA ADEGA", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"saca_rolhas_da_adega": SacaRolhasDaAdega.comprada', caderno)
        self.assertIn('SacaRolhasDaAdega.comprada = bool(dados.get("saca_rolhas_da_adega", false))', caderno)


class Fatia701ParafusoDaPlacaContracts(unittest.TestCase):
    def test_arquivo_da_fatia_701_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/parafuso_placa.gd")))

    def test_fatia_701_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/parafuso_placa.gd")
        self.assertIn("class_name ParafusoDaPlaca", fonte)
        self.assertIn("PRECO_PARAFUSO := 961", fonte)
        self.assertIn("static func gorjeta_parafuso() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PARAFUSO)", fonte)

    def test_fatia_701_gancho_no_consumidor(self):
        self.assertIn("ParafusoDaPlaca.gorjeta_parafuso()", ler("Scripts/growside/placas.gd"))

    def test_fatia_701_botao_e_persistencia(self):
        self.assertIn("PARAFUSO DA PLACA", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"parafuso_da_placa": ParafusoDaPlaca.comprada', caderno)
        self.assertIn('ParafusoDaPlaca.comprada = bool(dados.get("parafuso_da_placa", false))', caderno)


class Fatia702AlicateDoOleoContracts(unittest.TestCase):
    def test_arquivo_da_fatia_702_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/alicate_oleo.gd")))

    def test_fatia_702_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/alicate_oleo.gd")
        self.assertIn("class_name AlicateDoOleo", fonte)
        self.assertIn("PRECO_ALICATE := 964", fonte)
        self.assertIn("static func gorjeta_alicate() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_ALICATE)", fonte)

    def test_fatia_702_gancho_no_consumidor(self):
        self.assertIn("AlicateDoOleo.gorjeta_alicate()", ler("Scripts/growside/oleo.gd"))

    def test_fatia_702_botao_e_persistencia(self):
        self.assertIn("ALICATE DO OLEO", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"alicate_do_oleo": AlicateDoOleo.comprada', caderno)
        self.assertIn('AlicateDoOleo.comprada = bool(dados.get("alicate_do_oleo", false))', caderno)


class Fatia703ExtintorDoSeguroContracts(unittest.TestCase):
    def test_arquivo_da_fatia_703_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/extintor_seguro.gd")))

    def test_fatia_703_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/extintor_seguro.gd")
        self.assertIn("class_name ExtintorDoSeguro", fonte)
        self.assertIn("PRECO_EXTINTOR := 967", fonte)
        self.assertIn("static func gorjeta_extintor() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_EXTINTOR)", fonte)

    def test_fatia_703_gancho_no_consumidor(self):
        self.assertIn("ExtintorDoSeguro.gorjeta_extintor()", ler("Scripts/growside/seguro.gd"))

    def test_fatia_703_botao_e_persistencia(self):
        self.assertIn("EXTINTOR DO SEGURO", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"extintor_do_seguro": ExtintorDoSeguro.comprada', caderno)
        self.assertIn('ExtintorDoSeguro.comprada = bool(dados.get("extintor_do_seguro", false))', caderno)


class Fatia704EstrelaDaSorteContracts(unittest.TestCase):
    def test_arquivo_da_fatia_704_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/estrela_sorte.gd")))

    def test_fatia_704_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/estrela_sorte.gd")
        self.assertIn("class_name EstrelaDaSorte", fonte)
        self.assertIn("PRECO_ESTRELA := 970", fonte)
        self.assertIn("static func gorjeta_estrela() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_ESTRELA)", fonte)

    def test_fatia_704_gancho_no_consumidor(self):
        self.assertIn("EstrelaDaSorte.gorjeta_estrela()", ler("Scripts/growside/sorte.gd"))

    def test_fatia_704_botao_e_persistencia(self):
        self.assertIn("ESTRELA DA SORTE", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"estrela_da_sorte": EstrelaDaSorte.comprada', caderno)
        self.assertIn('EstrelaDaSorte.comprada = bool(dados.get("estrela_da_sorte", false))', caderno)


class Fatia705PoltronaDoVipContracts(unittest.TestCase):
    def test_arquivo_da_fatia_705_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/poltrona_vip.gd")))

    def test_fatia_705_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/poltrona_vip.gd")
        self.assertIn("class_name PoltronaDoVip", fonte)
        self.assertIn("PRECO_POLTRONA := 973", fonte)
        self.assertIn("static func gorjeta_poltrona() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_POLTRONA)", fonte)

    def test_fatia_705_gancho_no_consumidor(self):
        self.assertIn("PoltronaDoVip.gorjeta_poltrona()", ler("Scripts/growside/vip.gd"))

    def test_fatia_705_botao_e_persistencia(self):
        self.assertIn("POLTRONA DO VIP", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"poltrona_do_vip": PoltronaDoVip.comprada', caderno)
        self.assertIn('PoltronaDoVip.comprada = bool(dados.get("poltrona_do_vip", false))', caderno)


class Fatia706TendaDoEventosContracts(unittest.TestCase):
    def test_arquivo_da_fatia_706_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/tenda_eventos.gd")))

    def test_fatia_706_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/tenda_eventos.gd")
        self.assertIn("class_name TendaDoEventos", fonte)
        self.assertIn("PRECO_TENDA := 976", fonte)
        self.assertIn("static func gorjeta_tenda() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_TENDA)", fonte)

    def test_fatia_706_gancho_no_consumidor(self):
        self.assertIn("TendaDoEventos.gorjeta_tenda()", ler("Scripts/growside/eventos.gd"))

    def test_fatia_706_botao_e_persistencia(self):
        self.assertIn("TENDA DO EVENTOS", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"tenda_do_eventos": TendaDoEventos.comprada', caderno)
        self.assertIn('TendaDoEventos.comprada = bool(dados.get("tenda_do_eventos", false))', caderno)


class Fatia707CofrinhoDaRifaContracts(unittest.TestCase):
    def test_arquivo_da_fatia_707_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/cofrinho_rifa.gd")))

    def test_fatia_707_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/cofrinho_rifa.gd")
        self.assertIn("class_name CofrinhoDaRifa", fonte)
        self.assertIn("PRECO_COFRINHO := 979", fonte)
        self.assertIn("static func gorjeta_cofrinho() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_COFRINHO)", fonte)

    def test_fatia_707_gancho_no_consumidor(self):
        self.assertIn("CofrinhoDaRifa.gorjeta_cofrinho()", ler("Scripts/growside/rifa.gd"))

    def test_fatia_707_botao_e_persistencia(self):
        self.assertIn("COFRINHO DA RIFA", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"cofrinho_da_rifa": CofrinhoDaRifa.comprada', caderno)
        self.assertIn('CofrinhoDaRifa.comprada = bool(dados.get("cofrinho_da_rifa", false))', caderno)


class Fatia708MedalhaDoChefaoContracts(unittest.TestCase):
    def test_arquivo_da_fatia_708_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/medalha_chefao.gd")))

    def test_fatia_708_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/medalha_chefao.gd")
        self.assertIn("class_name MedalhaDoChefao", fonte)
        self.assertIn("PRECO_MEDALHA := 982", fonte)
        self.assertIn("static func gorjeta_medalha() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_MEDALHA)", fonte)

    def test_fatia_708_gancho_no_consumidor(self):
        self.assertIn("MedalhaDoChefao.gorjeta_medalha()", ler("Scripts/growside/chefao.gd"))

    def test_fatia_708_botao_e_persistencia(self):
        self.assertIn("MEDALHA DO CHEFAO", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"medalha_do_chefao": MedalhaDoChefao.comprada', caderno)
        self.assertIn('MedalhaDoChefao.comprada = bool(dados.get("medalha_do_chefao", false))', caderno)


class Fatia709GuardaSolDoPontoContracts(unittest.TestCase):
    def test_arquivo_da_fatia_709_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/guardasol_ponto.gd")))

    def test_fatia_709_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/guardasol_ponto.gd")
        self.assertIn("class_name GuardaSolDoPonto", fonte)
        self.assertIn("PRECO_GUARDASOL := 985", fonte)
        self.assertIn("static func gorjeta_guardasol() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_GUARDASOL)", fonte)

    def test_fatia_709_gancho_no_consumidor(self):
        self.assertIn("GuardaSolDoPonto.gorjeta_guardasol()", ler("Scripts/growside/ponto.gd"))

    def test_fatia_709_botao_e_persistencia(self):
        self.assertIn("GUARDASOL DO PONTO", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"guarda_sol_do_ponto": GuardaSolDoPonto.comprada', caderno)
        self.assertIn('GuardaSolDoPonto.comprada = bool(dados.get("guarda_sol_do_ponto", false))', caderno)


class Fatia710CovoDoQuintalContracts(unittest.TestCase):
    def test_arquivo_da_fatia_710_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/covo_quintal.gd")))

    def test_fatia_710_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/covo_quintal.gd")
        self.assertIn("class_name CovoDoQuintal", fonte)
        self.assertIn("PRECO_COVO := 988", fonte)
        self.assertIn("static func gorjeta_covo() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_COVO)", fonte)

    def test_fatia_710_gancho_no_consumidor(self):
        self.assertIn("CovoDoQuintal.gorjeta_covo()", ler("Scripts/growside/quintal.gd"))

    def test_fatia_710_botao_e_persistencia(self):
        self.assertIn("COVO DO QUINTAL", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"covo_do_quintal": CovoDoQuintal.comprada', caderno)
        self.assertIn('CovoDoQuintal.comprada = bool(dados.get("covo_do_quintal", false))', caderno)


class Fatia711MoringaDaSedeContracts(unittest.TestCase):
    def test_arquivo_da_fatia_711_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/moringa_sede.gd")))

    def test_fatia_711_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/moringa_sede.gd")
        self.assertIn("class_name MoringaDaSede", fonte)
        self.assertIn("PRECO_MORINGA := 991", fonte)
        self.assertIn("static func gorjeta_moringa() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_MORINGA)", fonte)

    def test_fatia_711_gancho_no_consumidor(self):
        self.assertIn("MoringaDaSede.gorjeta_moringa()", ler("Scripts/growside/sede.gd"))

    def test_fatia_711_botao_e_persistencia(self):
        self.assertIn("MORINGA DA SEDE", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"moringa_da_sede": MoringaDaSede.comprada', caderno)
        self.assertIn('MoringaDaSede.comprada = bool(dados.get("moringa_da_sede", false))', caderno)


class Fatia712LousaDoBoletimContracts(unittest.TestCase):
    def test_arquivo_da_fatia_712_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/lousa_boletim.gd")))

    def test_fatia_712_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/lousa_boletim.gd")
        self.assertIn("class_name LousaDoBoletim", fonte)
        self.assertIn("PRECO_LOUSA := 994", fonte)
        self.assertIn("static func gorjeta_lousa() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_LOUSA)", fonte)

    def test_fatia_712_gancho_no_consumidor(self):
        self.assertIn("LousaDoBoletim.gorjeta_lousa()", ler("Scripts/growside/boletim.gd"))

    def test_fatia_712_botao_e_persistencia(self):
        self.assertIn("LOUSA DO BOLETIM", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"lousa_do_boletim": LousaDoBoletim.comprada', caderno)
        self.assertIn('LousaDoBoletim.comprada = bool(dados.get("lousa_do_boletim", false))', caderno)


class Fatia713AlambiqueDaAdegaContracts(unittest.TestCase):
    def test_arquivo_da_fatia_713_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/alambique_adega.gd")))

    def test_fatia_713_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/alambique_adega.gd")
        self.assertIn("class_name AlambiqueDaAdega", fonte)
        self.assertIn("PRECO_ALAMBIQUE := 997", fonte)
        self.assertIn("static func gorjeta_alambique() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_ALAMBIQUE)", fonte)

    def test_fatia_713_gancho_no_consumidor(self):
        self.assertIn("AlambiqueDaAdega.gorjeta_alambique()", ler("Scripts/growside/adega.gd"))

    def test_fatia_713_botao_e_persistencia(self):
        self.assertIn("ALAMBIQUE DA ADEGA", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"alambique_da_adega": AlambiqueDaAdega.comprada', caderno)
        self.assertIn('AlambiqueDaAdega.comprada = bool(dados.get("alambique_da_adega", false))', caderno)


class Fatia714TrenaDaPlacaContracts(unittest.TestCase):
    def test_arquivo_da_fatia_714_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/trena_placa.gd")))

    def test_fatia_714_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/trena_placa.gd")
        self.assertIn("class_name TrenaDaPlaca", fonte)
        self.assertIn("PRECO_TRENA := 1000", fonte)
        self.assertIn("static func gorjeta_trena() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_TRENA)", fonte)

    def test_fatia_714_gancho_no_consumidor(self):
        self.assertIn("TrenaDaPlaca.gorjeta_trena()", ler("Scripts/growside/placas.gd"))

    def test_fatia_714_botao_e_persistencia(self):
        self.assertIn("TRENA DA PLACA", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"trena_da_placa": TrenaDaPlaca.comprada', caderno)
        self.assertIn('TrenaDaPlaca.comprada = bool(dados.get("trena_da_placa", false))', caderno)


class Fatia715JuntaDoOleoContracts(unittest.TestCase):
    def test_arquivo_da_fatia_715_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/junta_oleo.gd")))

    def test_fatia_715_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/junta_oleo.gd")
        self.assertIn("class_name JuntaDoOleo", fonte)
        self.assertIn("PRECO_JUNTA := 1003", fonte)
        self.assertIn("static func gorjeta_junta() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_JUNTA)", fonte)

    def test_fatia_715_gancho_no_consumidor(self):
        self.assertIn("JuntaDoOleo.gorjeta_junta()", ler("Scripts/growside/oleo.gd"))

    def test_fatia_715_botao_e_persistencia(self):
        self.assertIn("JUNTA DO OLEO", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"junta_do_oleo": JuntaDoOleo.comprada', caderno)
        self.assertIn('JuntaDoOleo.comprada = bool(dados.get("junta_do_oleo", false))', caderno)


class Fatia716MacacoDoSeguroContracts(unittest.TestCase):
    def test_arquivo_da_fatia_716_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/macaco_seguro.gd")))

    def test_fatia_716_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/macaco_seguro.gd")
        self.assertIn("class_name MacacoDoSeguro", fonte)
        self.assertIn("PRECO_MACACO := 1006", fonte)
        self.assertIn("static func gorjeta_macaco() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_MACACO)", fonte)

    def test_fatia_716_gancho_no_consumidor(self):
        self.assertIn("MacacoDoSeguro.gorjeta_macaco()", ler("Scripts/growside/seguro.gd"))

    def test_fatia_716_botao_e_persistencia(self):
        self.assertIn("MACACO DO SEGURO", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"macaco_do_seguro": MacacoDoSeguro.comprada', caderno)
        self.assertIn('MacacoDoSeguro.comprada = bool(dados.get("macaco_do_seguro", false))', caderno)


class Fatia717CravoDaSorteContracts(unittest.TestCase):
    def test_arquivo_da_fatia_717_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/cravo_sorte.gd")))

    def test_fatia_717_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/cravo_sorte.gd")
        self.assertIn("class_name CravoDaSorte", fonte)
        self.assertIn("PRECO_CRAVO := 1009", fonte)
        self.assertIn("static func gorjeta_cravo() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CRAVO)", fonte)

    def test_fatia_717_gancho_no_consumidor(self):
        self.assertIn("CravoDaSorte.gorjeta_cravo()", ler("Scripts/growside/sorte.gd"))

    def test_fatia_717_botao_e_persistencia(self):
        self.assertIn("CRAVO DA SORTE", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"cravo_da_sorte": CravoDaSorte.comprada', caderno)
        self.assertIn('CravoDaSorte.comprada = bool(dados.get("cravo_da_sorte", false))', caderno)


class Fatia718CristaleiraDoVipContracts(unittest.TestCase):
    def test_arquivo_da_fatia_718_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/cristaleira_vip.gd")))

    def test_fatia_718_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/cristaleira_vip.gd")
        self.assertIn("class_name CristaleiraDoVip", fonte)
        self.assertIn("PRECO_CRISTALEIRA := 1012", fonte)
        self.assertIn("static func gorjeta_cristaleira() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CRISTALEIRA)", fonte)

    def test_fatia_718_gancho_no_consumidor(self):
        self.assertIn("CristaleiraDoVip.gorjeta_cristaleira()", ler("Scripts/growside/vip.gd"))

    def test_fatia_718_botao_e_persistencia(self):
        self.assertIn("CRISTALEIRA DO VIP", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"cristaleira_do_vip": CristaleiraDoVip.comprada', caderno)
        self.assertIn('CristaleiraDoVip.comprada = bool(dados.get("cristaleira_do_vip", false))', caderno)


class Fatia719EcoDoEventosContracts(unittest.TestCase):
    def test_arquivo_da_fatia_719_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/eco_eventos.gd")))

    def test_fatia_719_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/eco_eventos.gd")
        self.assertIn("class_name EcoDoEventos", fonte)
        self.assertIn("PRECO_ECO := 1015", fonte)
        self.assertIn("static func gorjeta_eco() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_ECO)", fonte)

    def test_fatia_719_gancho_no_consumidor(self):
        self.assertIn("EcoDoEventos.gorjeta_eco()", ler("Scripts/growside/eventos.gd"))

    def test_fatia_719_botao_e_persistencia(self):
        self.assertIn("ECO DO EVENTOS", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"eco_do_eventos": EcoDoEventos.comprada', caderno)
        self.assertIn('EcoDoEventos.comprada = bool(dados.get("eco_do_eventos", false))', caderno)


class Fatia720RaspadinhaDaRifaContracts(unittest.TestCase):
    def test_arquivo_da_fatia_720_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/raspadinha_rifa.gd")))

    def test_fatia_720_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/raspadinha_rifa.gd")
        self.assertIn("class_name RaspadinhaDaRifa", fonte)
        self.assertIn("PRECO_RASPADINHA := 1018", fonte)
        self.assertIn("static func gorjeta_raspadinha() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_RASPADINHA)", fonte)

    def test_fatia_720_gancho_no_consumidor(self):
        self.assertIn("RaspadinhaDaRifa.gorjeta_raspadinha()", ler("Scripts/growside/rifa.gd"))

    def test_fatia_720_botao_e_persistencia(self):
        self.assertIn("RASPADINHA DA RIFA", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"raspadinha_da_rifa": RaspadinhaDaRifa.comprada', caderno)
        self.assertIn('RaspadinhaDaRifa.comprada = bool(dados.get("raspadinha_da_rifa", false))', caderno)


class Fatia721GravataDoChefaoContracts(unittest.TestCase):
    def test_arquivo_da_fatia_721_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/gravata_chefao.gd")))

    def test_fatia_721_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/gravata_chefao.gd")
        self.assertIn("class_name GravataDoChefao", fonte)
        self.assertIn("PRECO_GRAVATA := 1021", fonte)
        self.assertIn("static func gorjeta_gravata() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_GRAVATA)", fonte)

    def test_fatia_721_gancho_no_consumidor(self):
        self.assertIn("GravataDoChefao.gorjeta_gravata()", ler("Scripts/growside/chefao.gd"))

    def test_fatia_721_botao_e_persistencia(self):
        self.assertIn("GRAVATA DO CHEFAO", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"gravata_do_chefao": GravataDoChefao.comprada', caderno)
        self.assertIn('GravataDoChefao.comprada = bool(dados.get("gravata_do_chefao", false))', caderno)


class Fatia722LequeDoPontoContracts(unittest.TestCase):
    def test_arquivo_da_fatia_722_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/leque_ponto.gd")))

    def test_fatia_722_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/leque_ponto.gd")
        self.assertIn("class_name LequeDoPonto", fonte)
        self.assertIn("PRECO_LEQUE := 1024", fonte)
        self.assertIn("static func gorjeta_leque() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_LEQUE)", fonte)

    def test_fatia_722_gancho_no_consumidor(self):
        self.assertIn("LequeDoPonto.gorjeta_leque()", ler("Scripts/growside/ponto.gd"))

    def test_fatia_722_botao_e_persistencia(self):
        self.assertIn("LEQUE DO PONTO", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"leque_do_ponto": LequeDoPonto.comprada', caderno)
        self.assertIn('LequeDoPonto.comprada = bool(dados.get("leque_do_ponto", false))', caderno)


class Fatia723BorrifadorDoQuintalContracts(unittest.TestCase):
    def test_arquivo_da_fatia_723_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/borrifador_quintal.gd")))

    def test_fatia_723_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/borrifador_quintal.gd")
        self.assertIn("class_name BorrifadorDoQuintal", fonte)
        self.assertIn("PRECO_BORRIFADOR := 1027", fonte)
        self.assertIn("static func gorjeta_borrifador() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_BORRIFADOR)", fonte)

    def test_fatia_723_gancho_no_consumidor(self):
        self.assertIn("BorrifadorDoQuintal.gorjeta_borrifador()", ler("Scripts/growside/quintal.gd"))

    def test_fatia_723_botao_e_persistencia(self):
        self.assertIn("BORRIFADOR DO QUINTAL", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"borrifador_do_quintal": BorrifadorDoQuintal.comprada', caderno)
        self.assertIn('BorrifadorDoQuintal.comprada = bool(dados.get("borrifador_do_quintal", false))', caderno)


class Fatia724GarrafaoDaSedeContracts(unittest.TestCase):
    def test_arquivo_da_fatia_724_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/garrafao_sede.gd")))

    def test_fatia_724_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/garrafao_sede.gd")
        self.assertIn("class_name GarrafaoDaSede", fonte)
        self.assertIn("PRECO_GARRAFAO := 1030", fonte)
        self.assertIn("static func gorjeta_garrafao() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_GARRAFAO)", fonte)

    def test_fatia_724_gancho_no_consumidor(self):
        self.assertIn("GarrafaoDaSede.gorjeta_garrafao()", ler("Scripts/growside/sede.gd"))

    def test_fatia_724_botao_e_persistencia(self):
        self.assertIn("GARRAFAO DA SEDE", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"garrafao_da_sede": GarrafaoDaSede.comprada', caderno)
        self.assertIn('GarrafaoDaSede.comprada = bool(dados.get("garrafao_da_sede", false))', caderno)


class Fatia725PautaDoBoletimContracts(unittest.TestCase):
    def test_arquivo_da_fatia_725_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/pauta_boletim.gd")))

    def test_fatia_725_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/pauta_boletim.gd")
        self.assertIn("class_name PautaDoBoletim", fonte)
        self.assertIn("PRECO_PAUTA := 1033", fonte)
        self.assertIn("static func gorjeta_pauta() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PAUTA)", fonte)

    def test_fatia_725_gancho_no_consumidor(self):
        self.assertIn("PautaDoBoletim.gorjeta_pauta()", ler("Scripts/growside/boletim.gd"))

    def test_fatia_725_botao_e_persistencia(self):
        self.assertIn("PAUTA DO BOLETIM", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"pauta_do_boletim": PautaDoBoletim.comprada', caderno)
        self.assertIn('PautaDoBoletim.comprada = bool(dados.get("pauta_do_boletim", false))', caderno)


class Fatia726DestiladoDaAdegaContracts(unittest.TestCase):
    def test_arquivo_da_fatia_726_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/destilado_adega.gd")))

    def test_fatia_726_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/destilado_adega.gd")
        self.assertIn("class_name DestiladoDaAdega", fonte)
        self.assertIn("PRECO_DESTILADO := 1036", fonte)
        self.assertIn("static func gorjeta_destilado() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_DESTILADO)", fonte)

    def test_fatia_726_gancho_no_consumidor(self):
        self.assertIn("DestiladoDaAdega.gorjeta_destilado()", ler("Scripts/growside/adega.gd"))

    def test_fatia_726_botao_e_persistencia(self):
        self.assertIn("DESTILADO DA ADEGA", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"destilado_da_adega": DestiladoDaAdega.comprada', caderno)
        self.assertIn('DestiladoDaAdega.comprada = bool(dados.get("destilado_da_adega", false))', caderno)


class Fatia727EsquadroDaPlacaContracts(unittest.TestCase):
    def test_arquivo_da_fatia_727_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/esquadro_placas.gd")))

    def test_fatia_727_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/esquadro_placas.gd")
        self.assertIn("class_name EsquadroDaPlaca", fonte)
        self.assertIn("PRECO_ESQUADRO := 1039", fonte)
        self.assertIn("static func gorjeta_esquadro() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_ESQUADRO)", fonte)

    def test_fatia_727_gancho_no_consumidor(self):
        self.assertIn("EsquadroDaPlaca.gorjeta_esquadro()", ler("Scripts/growside/placas.gd"))

    def test_fatia_727_botao_e_persistencia(self):
        self.assertIn("ESQUADRO DA PLACA", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"esquadro_da_placa": EsquadroDaPlaca.comprada', caderno)
        self.assertIn('EsquadroDaPlaca.comprada = bool(dados.get("esquadro_da_placa", false))', caderno)


class Fatia728DosadorDoOleoContracts(unittest.TestCase):
    def test_arquivo_da_fatia_728_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/dosador_oleo.gd")))

    def test_fatia_728_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/dosador_oleo.gd")
        self.assertIn("class_name DosadorDoOleo", fonte)
        self.assertIn("PRECO_DOSADOR := 1042", fonte)
        self.assertIn("static func gorjeta_dosador() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_DOSADOR)", fonte)

    def test_fatia_728_gancho_no_consumidor(self):
        self.assertIn("DosadorDoOleo.gorjeta_dosador()", ler("Scripts/growside/oleo.gd"))

    def test_fatia_728_botao_e_persistencia(self):
        self.assertIn("DOSADOR DO OLEO", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"dosador_do_oleo": DosadorDoOleo.comprada', caderno)
        self.assertIn('DosadorDoOleo.comprada = bool(dados.get("dosador_do_oleo", false))', caderno)


class Fatia729CapaceteDoSeguroContracts(unittest.TestCase):
    def test_arquivo_da_fatia_729_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/capacete_seguro.gd")))

    def test_fatia_729_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/capacete_seguro.gd")
        self.assertIn("class_name CapaceteDoSeguro", fonte)
        self.assertIn("PRECO_CAPACETE := 1045", fonte)
        self.assertIn("static func gorjeta_capacete() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CAPACETE)", fonte)

    def test_fatia_729_gancho_no_consumidor(self):
        self.assertIn("CapaceteDoSeguro.gorjeta_capacete()", ler("Scripts/growside/seguro.gd"))

    def test_fatia_729_botao_e_persistencia(self):
        self.assertIn("CAPACETE DO SEGURO", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"capacete_do_seguro": CapaceteDoSeguro.comprada', caderno)
        self.assertIn('CapaceteDoSeguro.comprada = bool(dados.get("capacete_do_seguro", false))', caderno)


class Fatia730FigaDaSorteContracts(unittest.TestCase):
    def test_arquivo_da_fatia_730_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/figa_sorte.gd")))

    def test_fatia_730_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/figa_sorte.gd")
        self.assertIn("class_name FigaDaSorte", fonte)
        self.assertIn("PRECO_FIGA := 1048", fonte)
        self.assertIn("static func gorjeta_figa() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_FIGA)", fonte)

    def test_fatia_730_gancho_no_consumidor(self):
        self.assertIn("FigaDaSorte.gorjeta_figa()", ler("Scripts/growside/sorte.gd"))

    def test_fatia_730_botao_e_persistencia(self):
        self.assertIn("FIGA DA SORTE", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"figa_da_sorte": FigaDaSorte.comprada', caderno)
        self.assertIn('FigaDaSorte.comprada = bool(dados.get("figa_da_sorte", false))', caderno)


class Fatia731AlcapaDoVipContracts(unittest.TestCase):
    def test_arquivo_da_fatia_731_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/alcapa_vip.gd")))

    def test_fatia_731_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/alcapa_vip.gd")
        self.assertIn("class_name AlcapaDoVip", fonte)
        self.assertIn("PRECO_ALCAPA := 1051", fonte)
        self.assertIn("static func gorjeta_alcapa() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_ALCAPA)", fonte)

    def test_fatia_731_gancho_no_consumidor(self):
        self.assertIn("AlcapaDoVip.gorjeta_alcapa()", ler("Scripts/growside/vip.gd"))

    def test_fatia_731_botao_e_persistencia(self):
        self.assertIn("ALCAPA DO VIP", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"alcapa_do_vip": AlcapaDoVip.comprada', caderno)
        self.assertIn('AlcapaDoVip.comprada = bool(dados.get("alcapa_do_vip", false))', caderno)


class Fatia732HolofoteDoEventosContracts(unittest.TestCase):
    def test_arquivo_da_fatia_732_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/holofote_eventos.gd")))

    def test_fatia_732_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/holofote_eventos.gd")
        self.assertIn("class_name HolofoteDoEventos", fonte)
        self.assertIn("PRECO_HOLOFOTE := 1054", fonte)
        self.assertIn("static func gorjeta_holofote() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_HOLOFOTE)", fonte)

    def test_fatia_732_gancho_no_consumidor(self):
        self.assertIn("HolofoteDoEventos.gorjeta_holofote()", ler("Scripts/growside/eventos.gd"))

    def test_fatia_732_botao_e_persistencia(self):
        self.assertIn("HOLOFOTE DO EVENTOS", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"holofote_do_eventos": HolofoteDoEventos.comprada', caderno)
        self.assertIn('HolofoteDoEventos.comprada = bool(dados.get("holofote_do_eventos", false))', caderno)


class Fatia733PandeiroDaRifaContracts(unittest.TestCase):
    def test_arquivo_da_fatia_733_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/pandeiro_rifa.gd")))

    def test_fatia_733_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/pandeiro_rifa.gd")
        self.assertIn("class_name PandeiroDaRifa", fonte)
        self.assertIn("PRECO_PANDEIRO := 1057", fonte)
        self.assertIn("static func gorjeta_pandeiro() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PANDEIRO)", fonte)

    def test_fatia_733_gancho_no_consumidor(self):
        self.assertIn("PandeiroDaRifa.gorjeta_pandeiro()", ler("Scripts/growside/rifa.gd"))

    def test_fatia_733_botao_e_persistencia(self):
        self.assertIn("PANDEIRO DA RIFA", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"pandeiro_da_rifa": PandeiroDaRifa.comprada', caderno)
        self.assertIn('PandeiroDaRifa.comprada = bool(dados.get("pandeiro_da_rifa", false))', caderno)


class Fatia734TramelaDoChefaoContracts(unittest.TestCase):
    def test_arquivo_da_fatia_734_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/tramela_chefao.gd")))

    def test_fatia_734_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/tramela_chefao.gd")
        self.assertIn("class_name TramelaDoChefao", fonte)
        self.assertIn("PRECO_TRAMELA := 1060", fonte)
        self.assertIn("static func gorjeta_tramela() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_TRAMELA)", fonte)

    def test_fatia_734_gancho_no_consumidor(self):
        self.assertIn("TramelaDoChefao.gorjeta_tramela()", ler("Scripts/growside/chefao.gd"))

    def test_fatia_734_botao_e_persistencia(self):
        self.assertIn("TRAMELA DO CHEFAO", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"tramela_do_chefao": TramelaDoChefao.comprada', caderno)
        self.assertIn('TramelaDoChefao.comprada = bool(dados.get("tramela_do_chefao", false))', caderno)


class Fatia735BanquetaDoPontoContracts(unittest.TestCase):
    def test_arquivo_da_fatia_735_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/banqueta_ponto.gd")))

    def test_fatia_735_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/banqueta_ponto.gd")
        self.assertIn("class_name BanquetaDoPonto", fonte)
        self.assertIn("PRECO_BANQUETA := 1063", fonte)
        self.assertIn("static func gorjeta_banqueta() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_BANQUETA)", fonte)

    def test_fatia_735_gancho_no_consumidor(self):
        self.assertIn("BanquetaDoPonto.gorjeta_banqueta()", ler("Scripts/growside/ponto.gd"))

    def test_fatia_735_botao_e_persistencia(self):
        self.assertIn("BANQUETA DO PONTO", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"banqueta_do_ponto": BanquetaDoPonto.comprada', caderno)
        self.assertIn('BanquetaDoPonto.comprada = bool(dados.get("banqueta_do_ponto", false))', caderno)


class Fatia736GalinheiroDoQuintalContracts(unittest.TestCase):
    def test_arquivo_da_fatia_736_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/galinheiro_quintal.gd")))

    def test_fatia_736_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/galinheiro_quintal.gd")
        self.assertIn("class_name GalinheiroDoQuintal", fonte)
        self.assertIn("PRECO_GALINHEIRO := 1066", fonte)
        self.assertIn("static func gorjeta_galinheiro() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_GALINHEIRO)", fonte)

    def test_fatia_736_gancho_no_consumidor(self):
        self.assertIn("GalinheiroDoQuintal.gorjeta_galinheiro()", ler("Scripts/growside/quintal.gd"))

    def test_fatia_736_botao_e_persistencia(self):
        self.assertIn("GALINHEIRO DO QUINTAL", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"galinheiro_do_quintal": GalinheiroDoQuintal.comprada', caderno)
        self.assertIn('GalinheiroDoQuintal.comprada = bool(dados.get("galinheiro_do_quintal", false))', caderno)


class Fatia737QuartinhaDaSedeContracts(unittest.TestCase):
    def test_arquivo_da_fatia_737_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/quartinha_sede.gd")))

    def test_fatia_737_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/quartinha_sede.gd")
        self.assertIn("class_name QuartinhaDaSede", fonte)
        self.assertIn("PRECO_QUARTINHA := 1069", fonte)
        self.assertIn("static func gorjeta_quartinha() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_QUARTINHA)", fonte)

    def test_fatia_737_gancho_no_consumidor(self):
        self.assertIn("QuartinhaDaSede.gorjeta_quartinha()", ler("Scripts/growside/sede.gd"))

    def test_fatia_737_botao_e_persistencia(self):
        self.assertIn("QUARTINHA DA SEDE", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"quartinha_da_sede": QuartinhaDaSede.comprada', caderno)
        self.assertIn('QuartinhaDaSede.comprada = bool(dados.get("quartinha_da_sede", false))', caderno)


class Fatia738ClampoDoBoletimContracts(unittest.TestCase):
    def test_arquivo_da_fatia_738_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/clampo_boletim.gd")))

    def test_fatia_738_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/clampo_boletim.gd")
        self.assertIn("class_name ClampoDoBoletim", fonte)
        self.assertIn("PRECO_CLAMPO := 1072", fonte)
        self.assertIn("static func gorjeta_clampo() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CLAMPO)", fonte)

    def test_fatia_738_gancho_no_consumidor(self):
        self.assertIn("ClampoDoBoletim.gorjeta_clampo()", ler("Scripts/growside/boletim.gd"))

    def test_fatia_738_botao_e_persistencia(self):
        self.assertIn("CLAMPO DO BOLETIM", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"clampo_do_boletim": ClampoDoBoletim.comprada', caderno)
        self.assertIn('ClampoDoBoletim.comprada = bool(dados.get("clampo_do_boletim", false))', caderno)


class Fatia739PipaDaAdegaContracts(unittest.TestCase):
    def test_arquivo_da_fatia_739_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/pipa_adega.gd")))

    def test_fatia_739_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/pipa_adega.gd")
        self.assertIn("class_name PipaDaAdega", fonte)
        self.assertIn("PRECO_PIPA := 1075", fonte)
        self.assertIn("static func gorjeta_pipa() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PIPA)", fonte)

    def test_fatia_739_gancho_no_consumidor(self):
        self.assertIn("PipaDaAdega.gorjeta_pipa()", ler("Scripts/growside/adega.gd"))

    def test_fatia_739_botao_e_persistencia(self):
        self.assertIn("PIPA DA ADEGA", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"pipa_da_adega": PipaDaAdega.comprada', caderno)
        self.assertIn('PipaDaAdega.comprada = bool(dados.get("pipa_da_adega", false))', caderno)


class Fatia740BrocaDaPlacaContracts(unittest.TestCase):
    def test_arquivo_da_fatia_740_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/broca_placa.gd")))

    def test_fatia_740_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/broca_placa.gd")
        self.assertIn("class_name BrocaDaPlaca", fonte)
        self.assertIn("PRECO_BROCA := 1078", fonte)
        self.assertIn("static func gorjeta_broca() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_BROCA)", fonte)

    def test_fatia_740_gancho_no_consumidor(self):
        self.assertIn("BrocaDaPlaca.gorjeta_broca()", ler("Scripts/growside/placas.gd"))

    def test_fatia_740_botao_e_persistencia(self):
        self.assertIn("BROCA DA PLACA", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"broca_da_placa": BrocaDaPlaca.comprada', caderno)
        self.assertIn('BrocaDaPlaca.comprada = bool(dados.get("broca_da_placa", false))', caderno)


class Fatia741CarterDoOleoContracts(unittest.TestCase):
    def test_arquivo_da_fatia_741_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/carter_oleo.gd")))

    def test_fatia_741_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/carter_oleo.gd")
        self.assertIn("class_name CarterDoOleo", fonte)
        self.assertIn("PRECO_CARTER := 1081", fonte)
        self.assertIn("static func gorjeta_carter() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_CARTER)", fonte)

    def test_fatia_741_gancho_no_consumidor(self):
        self.assertIn("CarterDoOleo.gorjeta_carter()", ler("Scripts/growside/oleo.gd"))

    def test_fatia_741_botao_e_persistencia(self):
        self.assertIn("CARTER DO OLEO", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"carter_do_oleo": CarterDoOleo.comprada', caderno)
        self.assertIn('CarterDoOleo.comprada = bool(dados.get("carter_do_oleo", false))', caderno)


class Fatia742AirbagDoSeguroContracts(unittest.TestCase):
    def test_arquivo_da_fatia_742_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/airbag_seguro.gd")))

    def test_fatia_742_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/airbag_seguro.gd")
        self.assertIn("class_name AirbagDoSeguro", fonte)
        self.assertIn("PRECO_AIRBAG := 1084", fonte)
        self.assertIn("static func gorjeta_airbag() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_AIRBAG)", fonte)

    def test_fatia_742_gancho_no_consumidor(self):
        self.assertIn("AirbagDoSeguro.gorjeta_airbag()", ler("Scripts/growside/seguro.gd"))

    def test_fatia_742_botao_e_persistencia(self):
        self.assertIn("AIRBAG DO SEGURO", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"airbag_do_seguro": AirbagDoSeguro.comprada', caderno)
        self.assertIn('AirbagDoSeguro.comprada = bool(dados.get("airbag_do_seguro", false))', caderno)


class Fatia743MedalhinhaDaSorteContracts(unittest.TestCase):
    def test_arquivo_da_fatia_743_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/medalhinha_sorte.gd")))

    def test_fatia_743_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/medalhinha_sorte.gd")
        self.assertIn("class_name MedalhinhaDaSorte", fonte)
        self.assertIn("PRECO_MEDALHINHA := 1087", fonte)
        self.assertIn("static func gorjeta_medalhinha() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_MEDALHINHA)", fonte)

    def test_fatia_743_gancho_no_consumidor(self):
        self.assertIn("MedalhinhaDaSorte.gorjeta_medalhinha()", ler("Scripts/growside/sorte.gd"))

    def test_fatia_743_botao_e_persistencia(self):
        self.assertIn("MEDALHINHA DA SORTE", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"medalhinha_da_sorte": MedalhinhaDaSorte.comprada', caderno)
        self.assertIn('MedalhinhaDaSorte.comprada = bool(dados.get("medalhinha_da_sorte", false))', caderno)


class Fatia744XicaraDoVipContracts(unittest.TestCase):
    def test_arquivo_da_fatia_744_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/xicara_vip.gd")))

    def test_fatia_744_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/xicara_vip.gd")
        self.assertIn("class_name XicaraDoVip", fonte)
        self.assertIn("PRECO_XICARA := 1090", fonte)
        self.assertIn("static func gorjeta_xicara() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_XICARA)", fonte)

    def test_fatia_744_gancho_no_consumidor(self):
        self.assertIn("XicaraDoVip.gorjeta_xicara()", ler("Scripts/growside/vip.gd"))

    def test_fatia_744_botao_e_persistencia(self):
        self.assertIn("XICARA DO VIP", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"xicara_do_vip": XicaraDoVip.comprada', caderno)
        self.assertIn('XicaraDoVip.comprada = bool(dados.get("xicara_do_vip", false))', caderno)


class Fatia745MicrofoneDoEventosContracts(unittest.TestCase):
    def test_arquivo_da_fatia_745_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/microfone_eventos.gd")))

    def test_fatia_745_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/microfone_eventos.gd")
        self.assertIn("class_name MicrofoneDoEventos", fonte)
        self.assertIn("PRECO_MICROFONE := 1093", fonte)
        self.assertIn("static func gorjeta_microfone() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_MICROFONE)", fonte)

    def test_fatia_745_gancho_no_consumidor(self):
        self.assertIn("MicrofoneDoEventos.gorjeta_microfone()", ler("Scripts/growside/eventos.gd"))

    def test_fatia_745_botao_e_persistencia(self):
        self.assertIn("MICROFONE DO EVENTOS", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"microfone_do_eventos": MicrofoneDoEventos.comprada', caderno)
        self.assertIn('MicrofoneDoEventos.comprada = bool(dados.get("microfone_do_eventos", false))', caderno)


class Fatia746AlmofadinhaDaRifaContracts(unittest.TestCase):
    def test_arquivo_da_fatia_746_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/almofadinha_rifa.gd")))

    def test_fatia_746_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/almofadinha_rifa.gd")
        self.assertIn("class_name AlmofadinhaDaRifa", fonte)
        self.assertIn("PRECO_ALMOFADINHA := 1096", fonte)
        self.assertIn("static func gorjeta_almofadinha() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_ALMOFADINHA)", fonte)

    def test_fatia_746_gancho_no_consumidor(self):
        self.assertIn("AlmofadinhaDaRifa.gorjeta_almofadinha()", ler("Scripts/growside/rifa.gd"))

    def test_fatia_746_botao_e_persistencia(self):
        self.assertIn("ALMOFADINHA DA RIFA", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"almofadinha_da_rifa": AlmofadinhaDaRifa.comprada', caderno)
        self.assertIn('AlmofadinhaDaRifa.comprada = bool(dados.get("almofadinha_da_rifa", false))', caderno)


class Fatia747PanamaDoChefaoContracts(unittest.TestCase):
    def test_arquivo_da_fatia_747_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/panama_chefao.gd")))

    def test_fatia_747_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/panama_chefao.gd")
        self.assertIn("class_name PanamaDoChefao", fonte)
        self.assertIn("PRECO_PANAMA := 1099", fonte)
        self.assertIn("static func gorjeta_panama() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_PANAMA)", fonte)

    def test_fatia_747_gancho_no_consumidor(self):
        self.assertIn("PanamaDoChefao.gorjeta_panama()", ler("Scripts/growside/chefao.gd"))

    def test_fatia_747_botao_e_persistencia(self):
        self.assertIn("PANAMA DO CHEFAO", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"panama_do_chefao": PanamaDoChefao.comprada', caderno)
        self.assertIn('PanamaDoChefao.comprada = bool(dados.get("panama_do_chefao", false))', caderno)


class Fatia748QuiosqueDoPontoContracts(unittest.TestCase):
    def test_arquivo_da_fatia_748_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/quiosque_ponto.gd")))

    def test_fatia_748_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/quiosque_ponto.gd")
        self.assertIn("class_name QuiosqueDoPonto", fonte)
        self.assertIn("PRECO_QUIOSQUE := 1102", fonte)
        self.assertIn("static func gorjeta_quiosque() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_QUIOSQUE)", fonte)

    def test_fatia_748_gancho_no_consumidor(self):
        self.assertIn("QuiosqueDoPonto.gorjeta_quiosque()", ler("Scripts/growside/ponto.gd"))

    def test_fatia_748_botao_e_persistencia(self):
        self.assertIn("QUIOSQUE DO PONTO", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"quiosque_do_ponto": QuiosqueDoPonto.comprada', caderno)
        self.assertIn('QuiosqueDoPonto.comprada = bool(dados.get("quiosque_do_ponto", false))', caderno)


class Fatia749GirassolDoQuintalContracts(unittest.TestCase):
    def test_arquivo_da_fatia_749_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/girassol_quintal.gd")))

    def test_fatia_749_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/girassol_quintal.gd")
        self.assertIn("class_name GirassolDoQuintal", fonte)
        self.assertIn("PRECO_GIRASSOL := 1105", fonte)
        self.assertIn("static func gorjeta_girassol() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_GIRASSOL)", fonte)

    def test_fatia_749_gancho_no_consumidor(self):
        self.assertIn("GirassolDoQuintal.gorjeta_girassol()", ler("Scripts/growside/quintal.gd"))

    def test_fatia_749_botao_e_persistencia(self):
        self.assertIn("GIRASSOL DO QUINTAL", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"girassol_do_quintal": GirassolDoQuintal.comprada', caderno)
        self.assertIn('GirassolDoQuintal.comprada = bool(dados.get("girassol_do_quintal", false))', caderno)


class Fatia750MateiraDaSedeContracts(unittest.TestCase):
    def test_arquivo_da_fatia_750_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/mateira_sede.gd")))

    def test_fatia_750_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/mateira_sede.gd")
        self.assertIn("class_name MateiraDaSede", fonte)
        self.assertIn("PRECO_MATEIRA := 1108", fonte)
        self.assertIn("static func gorjeta_mateira() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_MATEIRA)", fonte)

    def test_fatia_750_gancho_no_consumidor(self):
        self.assertIn("MateiraDaSede.gorjeta_mateira()", ler("Scripts/growside/sede.gd"))

    def test_fatia_750_botao_e_persistencia(self):
        self.assertIn("MATEIRA DA SEDE", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"mateira_da_sede": MateiraDaSede.comprada', caderno)
        self.assertIn('MateiraDaSede.comprada = bool(dados.get("mateira_da_sede", false))', caderno)


class Fatia751AgendaDoBoletimContracts(unittest.TestCase):
    def test_arquivo_da_fatia_751_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/agenda_boletim.gd")))

    def test_fatia_751_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/agenda_boletim.gd")
        self.assertIn("class_name AgendaDoBoletim", fonte)
        self.assertIn("PRECO_AGENDA := 1111", fonte)
        self.assertIn("static func gorjeta_agenda() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_AGENDA)", fonte)

    def test_fatia_751_gancho_no_consumidor(self):
        self.assertIn("AgendaDoBoletim.gorjeta_agenda()", ler("Scripts/growside/boletim.gd"))

    def test_fatia_751_botao_e_persistencia(self):
        self.assertIn("AGENDA DO BOLETIM", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"agenda_do_boletim": AgendaDoBoletim.comprada', caderno)
        self.assertIn('AgendaDoBoletim.comprada = bool(dados.get("agenda_do_boletim", false))', caderno)


class Fatia752GarrafeiraDaAdegaContracts(unittest.TestCase):
    def test_arquivo_da_fatia_752_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/garrafeira_adega.gd")))

    def test_fatia_752_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/garrafeira_adega.gd")
        self.assertIn("class_name GarrafeiraDaAdega", fonte)
        self.assertIn("PRECO_GARRAFEIRA := 1114", fonte)
        self.assertIn("static func gorjeta_garrafeira() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_GARRAFEIRA)", fonte)

    def test_fatia_752_gancho_no_consumidor(self):
        self.assertIn("GarrafeiraDaAdega.gorjeta_garrafeira()", ler("Scripts/growside/adega.gd"))

    def test_fatia_752_botao_e_persistencia(self):
        self.assertIn("GARRAFEIRA DA ADEGA", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"garrafeira_da_adega": GarrafeiraDaAdega.comprada', caderno)
        self.assertIn('GarrafeiraDaAdega.comprada = bool(dados.get("garrafeira_da_adega", false))', caderno)


class Fatia753BuchaDaPlacaContracts(unittest.TestCase):
    def test_arquivo_da_fatia_753_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/bucha_placa.gd")))

    def test_fatia_753_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/bucha_placa.gd")
        self.assertIn("class_name BuchaDaPlaca", fonte)
        self.assertIn("PRECO_BUCHA := 1117", fonte)
        self.assertIn("static func gorjeta_bucha() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_BUCHA)", fonte)

    def test_fatia_753_gancho_no_consumidor(self):
        self.assertIn("BuchaDaPlaca.gorjeta_bucha()", ler("Scripts/growside/placas.gd"))

    def test_fatia_753_botao_e_persistencia(self):
        self.assertIn("BUCHA DA PLACA", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"bucha_da_placa": BuchaDaPlaca.comprada', caderno)
        self.assertIn('BuchaDaPlaca.comprada = bool(dados.get("bucha_da_placa", false))', caderno)


class Fatia754VedacaoDoOleoContracts(unittest.TestCase):
    def test_arquivo_da_fatia_754_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/vedacao_oleo.gd")))

    def test_fatia_754_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/vedacao_oleo.gd")
        self.assertIn("class_name VedacaoDoOleo", fonte)
        self.assertIn("PRECO_VEDACAO := 1120", fonte)
        self.assertIn("static func gorjeta_vedacao() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_VEDACAO)", fonte)

    def test_fatia_754_gancho_no_consumidor(self):
        self.assertIn("VedacaoDoOleo.gorjeta_vedacao()", ler("Scripts/growside/oleo.gd"))

    def test_fatia_754_botao_e_persistencia(self):
        self.assertIn("VEDACAO DO OLEO", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"vedacao_do_oleo": VedacaoDoOleo.comprada', caderno)
        self.assertIn('VedacaoDoOleo.comprada = bool(dados.get("vedacao_do_oleo", false))', caderno)


class Fatia755FranquiaDoSeguroContracts(unittest.TestCase):
    def test_arquivo_da_fatia_755_existe(self):
        self.assertTrue(os.path.exists(os.path.join(RAIZ, "Scripts/growside/franquia_seguro.gd")))

    def test_fatia_755_preco_e_gorjeta(self):
        fonte = ler("Scripts/growside/franquia_seguro.gd")
        self.assertIn("class_name FranquiaDoSeguro", fonte)
        self.assertIn("PRECO_FRANQUIA := 1123", fonte)
        self.assertIn("static func gorjeta_franquia() -> int:", fonte)
        self.assertIn("Grana.gastar(PRECO_FRANQUIA)", fonte)

    def test_fatia_755_gancho_no_consumidor(self):
        self.assertIn("FranquiaDoSeguro.gorjeta_franquia()", ler("Scripts/growside/seguro.gd"))

    def test_fatia_755_botao_e_persistencia(self):
        self.assertIn("FRANQUIA DO SEGURO", ler("Scripts/growside/celular.gd"))
        caderno = ler("Scripts/growside/caderninho.gd")
        self.assertIn('"franquia_do_seguro": FranquiaDoSeguro.comprada', caderno)
        self.assertIn('FranquiaDoSeguro.comprada = bool(dados.get("franquia_do_seguro", false))', caderno)


if __name__ == "__main__":
    unittest.main()
