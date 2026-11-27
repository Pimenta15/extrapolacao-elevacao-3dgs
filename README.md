# Reflexos Fora do Ângulo Filmado: 3DGS e Ref-Gaussian sob Cobertura Limitada de Elevação

Código, resultados experimentais por vista (JSON), artigo científico e visualizador interativo do projeto sobre extrapolação em elevação na reconstrução 3D de superfícies reflexivas com 3D Gaussian Splatting (3DGS) e Ref-Gaussian.

## Estrutura do repositório

- [`experimentos/extrapolacao_sh/`](experimentos/extrapolacao_sh/) — código completo dos experimentos, módulo `vitrine_worker`, `Dockerfile`, ferramenta CLI `projetar_ply.py`, gerador de tabelas/figuras (`tabelas.py`) e métricas por vista em `saidas/**/resultado*.json`.
- [`documentacao/artigo-extrapolacao/`](documentacao/artigo-extrapolacao/) — código-fonte LaTeX e PDF compilado ([`artigo.pdf`](documentacao/artigo-extrapolacao/artigo.pdf)).
- [`documentacao/demo/`](documentacao/demo/) — comparador interativo em HTML/JS para as 6 cenas do Shiny Blender e correções pós-treino.

## Uso rápido: corrigir um modelo `.ply` em CPU (sem treino)

Requer apenas Python 3 e `numpy`:

```bash
pip install numpy
python experimentos/extrapolacao_sh/projetar_ply.py modelo.ply modelo_corrigido.ply --elev 0.4 3.8 --relatorio
```

- `--elev MIN MAX`: faixa de elevação (em graus, eixo Z para cima) observada pelas câmeras durante a captura (ou passe `--cameras cameras.json`).
- A projeção aplica regularização de Tikhonov na matriz de Gram dos harmônicos esféricos (`lambda = 0.01`), rodando em cerca de 0,6 a 1,4 s em CPU para ~273 mil Gaussianas.
- `--relatorio` exibe os autovalores normalizados da matriz de Gram e a fração de energia direcional removida.

## Abrir a demonstração interativa local

```bash
python -m http.server 8001 --bind 127.0.0.1
```

Acesse `http://127.0.0.1:8001/documentacao/demo/index.html` no navegador para comparar as reconstruções (3DGS, Ref-Gaussian e modelos com vistas de cima) e as correções pós-treino ao longo da elevação.

## Reprodução dos experimentos em GPU

Os treinos e avaliações rodam no ambiente Docker descrito em [`experimentos/extrapolacao_sh/Dockerfile`](experimentos/extrapolacao_sh/Dockerfile) (CUDA 11.8, PyTorch 2.0, `gsplat 1.5.3` e código oficial do Ref-Gaussian). Veja todas as instruções e a descrição de cada script em [`experimentos/extrapolacao_sh/README.md`](experimentos/extrapolacao_sh/README.md).

Para regerar todas as tabelas e gráficos do artigo diretamente a partir dos arquivos JSON incluídos neste repositório:

```bash
python experimentos/extrapolacao_sh/tabelas.py
```

## Compilar o artigo

```bash
cd documentacao/artigo-extrapolacao
pdflatex artigo.tex
pdflatex artigo.tex
```
