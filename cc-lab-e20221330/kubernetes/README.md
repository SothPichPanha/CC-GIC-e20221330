# Submission — Kubernetes and Amazon EKS

Copy this template to `cc-lab-YOUR_ID/kubernetes/README.md` in your own repository. Follow [the instructions](kubernetes-instruction.md). Put your screenshots in `kubernetes/images/`, your application files in `kubernetes/app/` and your YAML files in `kubernetes/k8s/`.

- **Student name: soth Pichpanha
- **Student ID: e20221330
- **Learner Lab user name: sothpichpanha
- **Date completed: 25-12-2026

---

# Part 1 — Kubernetes on my computer

## 1. Local cluster

![Docker Desktop with tickets-web, 3/3 pods](images/01-local-cluster.png)

## 2. Version 1 in the browser

![Campus Tickets v1 with my student ID](images/02-local-v1.png)

## 3. Self-healing

![The deleted pod and its replacement](images/03-self-healing.png)

## 4. Version 2 in the browser

![Campus Tickets v2 with my student ID](images/04-local-v2.png)

# Part 2 — Amazon EKS

## 5. EKS cluster

![tickets-eks, Active](images/05-eks-cluster.png)

## 6. Image in ECR

![ECR repository tickets-web with the image v2](images/06-ecr-image.png)

## 7. Nodes

![Two nodes, Ready](images/07-eks-nodes.png)

## 8. Application on AWS

- **Web address:** `http://…elb.amazonaws.com:8080`
- **Tested by:** (alone, or team number and tests passed, for example 6 of 7)

![The load balancer with the DNS name of my web address](images/08-load-balancer.png)

## 9. High availability

![The pods before and after the node was drained](images/09-node-drain.png)

## Files

- [app/default.conf.template](app/default.conf.template)
- [app/Dockerfile](app/Dockerfile)
- [k8s/deployment.yaml](k8s/deployment.yaml)
- [k8s/service.yaml](k8s/service.yaml)

---

## Questions

1. The Deployment made a replacement pod. It continuously compares the actual pods with its desired state (including the pod count and labels) and creates a pod when one is missing.
2. Applying version 2 reapplied the Deployment's desired replica count of three, so Kubernetes scaled the pods back from five. Change `spec.replicas` to `5` in `deployment.yaml` before applying it to keep five pods.
3. The `readinessProbe` sends an HTTP request to `/whoami` on port 80. Kubernetes only considers a pod ready when that check succeeds, so the Service routes traffic only to ready pods while the new version starts and old pods are replaced.
4. The `LoadBalancer` Service exposes the app on port 8080 and forwards traffic to container port 80. On Docker Desktop it makes the service accessible locally; on AWS, EKS provisions an AWS load balancer with a DNS address for external access.
5. In this lab, we had to manage the EC2 worker nodes and node group; ECS Fargate managed the compute infrastructure for us. Kubernetes provides a portable, declarative way to deploy and manage workloads across different environments.

## Problems and how I solved them (optional)

## AI note (optional)

One suggestion an AI tool gave you and how you checked it.

## Clean up

- [x] Application deleted with `kubectl delete -f k8s/`, and the load balancer is gone.
- [x] Node group `tickets-nodes` deleted, then cluster `tickets-eks` deleted.
- [x] ECR repository `tickets-web` deleted.
- [x] No EC2 instance is running.
- [x] Local application deleted and the Docker Desktop cluster stopped.