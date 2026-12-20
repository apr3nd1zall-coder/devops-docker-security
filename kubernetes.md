# Kubernetes cluster

```mermaid
flowchart LR
  PC["My computer · kubectl"] -->|"Apply Deployments and Services"| API
  Internet["Internet client"] -->|"HTTPS GET /blog"| Ingress
  subgraph Cluster["Kubernetes Cluster"]
    subgraph CP["Host 1 · Control plane"]
      API["API server"]
      Controllers["Controllers and scheduler"]
      etcd["etcd"]
      Controllers <--> API
      API <--> etcd
    end
    Ingress["Ingress controller · Node 1"]
    BlogS["Service · Blog"]
    CatalogS["Service · Catalog"]
    subgraph W1["Host 2 · Worker node 1"]
      P1["Pod · Blog container"]
    end
    subgraph W2["Host 3 · Worker node 2"]
      P2["Pod · Catalog container"]
      V["Volume · catalog data"]
    end
    Controllers -. "Reconcile workloads" .-> P1
    Controllers -. "Reconcile workloads" .-> P2
    Ingress -->|"/blog"| BlogS --> P1
    Ingress -->|"/catalog"| CatalogS --> P2
    P2 -->|"Mount"| V
  end
```

The scheduler assigns each Pod to a worker node. A Service gives its application a stable address and routes requests to matching Pods. The Ingress controller routes external HTTP requests to the Blog or Catalog Service by path. The Catalog container mounts a persistent Volume for its data.
