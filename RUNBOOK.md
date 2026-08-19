# Runbook NexaDesk

## Checklist Pré-Deploy

- [ ] Testes automatizados passaram na CI
- [ ] Imagem Docker gerada e publicada no registry
- [ ] Tag da imagem validada no pipeline

## Resposta a Incidentes

### Erro 500 ou Alta Latência

1. Verificar status dos pods:
   ```bash
   kubectl get pods -n prod
   ```

2. Consultar logs da aplicação:
   ```bash
   kubectl logs -l app=nexadesk -n prod --tail=100
   ```

3. Executar rollback imediato:
   ```bash
   kubectl rollout undo deployment/nexadesk -n prod
   ```

4. Validar recuperação:
   ```bash
   kubectl rollout status deployment/nexadesk -n prod
   ```
