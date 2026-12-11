FROM alpine:3.18
RUN adduser -D appuser
USER appuser
CMD ["echo", "Servico de infraestrutura rodando"]
