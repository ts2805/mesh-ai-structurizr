########################################
# Namespace
########################################

resource "kubernetes_namespace" "structurizr" {
  metadata {
    name = var.kubernetes_namespace
    labels = {
      app = "structurizr"
    }
  }
}

########################################
# Service Account (IRSA)
########################################

resource "kubernetes_service_account" "structurizr" {
  metadata {
    name      = "structurizr"
    namespace = kubernetes_namespace.structurizr.metadata[0].name

    annotations = {
      "eks.amazonaws.com/role-arn" = aws_iam_role.structurizr_irsa.arn
    }
  }
}

########################################
# Deployment
########################################

resource "kubernetes_deployment" "structurizr" {
  metadata {
    name      = "structurizr"
    namespace = kubernetes_namespace.structurizr.metadata[0].name
  }

  spec {
    replicas = 1

    selector {
      match_labels = {
        app = "structurizr"
      }
    }

    template {
      metadata {
        labels = {
          app = "structurizr"
        }
      }

      spec {
        service_account_name = kubernetes_service_account.structurizr.metadata[0].name

        container {
          name  = "structurizr"
          image = var.structurizr_image

          port {
            container_port = 8080
          }

          resources {
            requests = {
              cpu    = "250m"
              memory = "256Mi"
            }
            limits = {
              cpu    = "500m"
              memory = "512Mi"
            }
          }
        }
      }
    }
  }
}

########################################
# Service
########################################

resource "kubernetes_service" "structurizr" {
  metadata {
    name      = "structurizr"
    namespace = kubernetes_namespace.structurizr.metadata[0].name
  }

  spec {
    selector = {
      app = "structurizr"
    }

    port {
      port        = 80
      target_port = 8080
    }

    type = "ClusterIP"
  }
}

########################################
# Ingress (ALB)
########################################

resource "kubernetes_ingress_v1" "structurizr" {
  metadata {
    name      = "structurizr"
    namespace = kubernetes_namespace.structurizr.metadata[0].name

    annotations = {
      "kubernetes.io/ingress.class"               = "alb"
      "alb.ingress.kubernetes.io/scheme"          = "internal"
      "alb.ingress.kubernetes.io/target-type"     = "ip"
      "alb.ingress.kubernetes.io/listen-ports"    = "[{\"HTTPS\":443}]"
      "alb.ingress.kubernetes.io/certificate-arn" = var.alb_certificate_arn
    }
  }

  spec {
    rule {
      host = var.domain_name

      http {
        path {
          path      = "/"
          path_type = "Prefix"

          backend {
            service {
              name = kubernetes_service.structurizr.metadata[0].name
              port {
                number = 80
              }
            }
          }
        }
      }
    }
  }
}
