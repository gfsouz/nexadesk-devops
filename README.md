# NexaDesk DevOps Pipeline

## Arquitetura

O NexaDesk utiliza um pipeline CI/CD com GitHub Actions para automatizar o fluxo de entrega da API Node.js. O processo inclui build, testes, criação de imagem Docker e deploy em Kubernetes. A pasta `k8s/` é sincronizada pelo ArgoCD, garantindo que o estado desejado do cluster esteja sempre atualizado.

## Como Executar

Aplicar os manifestos no cluster Kubernetes:

```bash
kubectl apply -f k8s/staging/deployment.yaml
kubectl apply -f k8s/prod/deployment.yaml
```

## GitOps

O ArgoCD monitora a pasta `k8s/` do repositório e sincroniza automaticamente as mudanças nos ambientes staging e production. Isso garante que o estado do cluster reflita sempre o código versionado.

## Rollback

Em caso de problema, execute o rollback da versão anterior:

```bash
kubectl rollout undo deployment/nexadesk -n staging
kubectl rollout undo deployment/nexadesk -n prod
```
