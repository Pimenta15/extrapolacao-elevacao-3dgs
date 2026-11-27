#!/bin/bash
# Ref-Gaussian com todas as alturas sem as fotos avaliadas, nas três cenas que faltavam.
EXP="C:\Users\Pimenta\Desktop\Gaussian-Splating\experimentos\extrapolacao_sh"
DADOS="C:\Users\Pimenta\Desktop\Gaussian-Splating\ref-gaussian\data\ref_nerf"
FONTE="C:\Users\Pimenta\Desktop\vitrine3d\services\worker\vitrine_worker"
LOG=saidas/fila_holdout2.log
until docker info > /dev/null 2>&1; do sleep 15; done
echo "$(date +%H:%M) docker pronto" >> $LOG
for c in coffee teapot ball; do
  p=saidas/$c/refgs_holdout; mkdir -p $p
  [ -f $p/por_vista.json ] && continue
  echo "$(date +%H:%M) refgs holdout $c" >> $LOG
  MSYS_NO_PATHCONV=1 docker run --rm --gpus all -v "$DADOS:/dados/ref_nerf:ro" -v "$EXP\dados_holdout:/dados/holdout" \
    -v "$EXP:/exp" -v "$FONTE:/app/vitrine_worker:ro" -v vitrine3d-cache:/cache -e TORCH_HOME=/cache/torch -w /exp \
    vitrine3d-worker:dev python /exp/refgs_rodar.py /dados/holdout/$c /exp/saidas/$c/refgs_holdout 25 28000 > $p/run.log 2>&1
  grep -E "^(faixa|acima|cima):|Error" $p/run.log >> $LOG
done
echo "$(date +%H:%M) fim" >> $LOG
