import re


def ler_terraform():
    with open("main.tf", "r", encoding="utf-8") as f:
        return f.read()


# TESTE CUSTOMIZADO 1: Governança & FinOps (Exige tag Owner)
def test_tag_owner_obrigatoria():
    conteudo = ler_terraform()
    assert re.search(r'Owner\s*=\s*"[^"]+"', conteudo), (
        "FALHA DE GOVERNANÇA: Todo recurso Terraform deve conter a tag 'Owner' para rastreabilidade."
    )


# TESTE CUSTOMIZADO 2: Compliance & Autorização de Região (GDPR - Apenas eu-west-1)
def test_regiao_autorizada_gdpr():
    conteudo = ler_terraform()
    assert 'region = "eu-west-1"' in conteudo, (
        "FALHA DE COMPLIANCE: Recursos só podem ser provisionados na região 'eu-west-1' (Irlanda) devido ao GDPR."
    )
