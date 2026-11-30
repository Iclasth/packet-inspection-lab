# Análise de Tráfego e Resolução DNS/HTTP em Laboratório (`dns-and-packet-inspection-lab`)

> **Objetivo:** Este repositório reúne atividades práticas de estudo em **Bash/Linux**, com foco em entender como os dados circulam pelas redes de computadores, como os domínios são convertidos em endereços IP por meio do **DNS** e como o **firewall** controla o tráfego de rede. O objetivo é desenvolver uma base sólida sobre redes de computadores e seus principais conceitos aplicados à **cibersegurança**.

---

## Sobre o Projeto

Enquanto o primeiro projeto teve como foco observar as configurações internas da máquina, utilizando ferramentas como `ip`, `resolvectl` e `ss`, este laboratório vai um pouco além: aqui, o objetivo é acompanhar os dados enquanto eles estão circulando pela rede e entender como cada camada participa desse processo.

Durante as atividades, são explorados os seguintes conceitos:

* **Camada de enlace:** responsável pela comunicação entre dispositivos dentro da rede local. Trabalha com quadros (*frames*) e endereços físicos MAC.
* **Camada de rede:** responsável pelo endereçamento IP e pelo encaminhamento dos pacotes entre diferentes redes, passando por roteadores e gateways.
* **Camada de transporte:** organiza a comunicação entre dispositivos por meio dos protocolos **TCP** e **UDP**, utilizando portas para identificar os serviços envolvidos.
* **Camada de aplicação:** reúne protocolos e serviços utilizados diretamente pelas aplicações, como a resolução de nomes por **DNS** e a comunicação por **HTTP**.
* **Filtragem e segurança:** permite entender como o firewall local controla o tráfego de entrada e saída, utilizando regras para permitir ou bloquear determinadas conexões com o `ufw`.

---

## Aviso de Segurança e Laboratório

Antes de começar os testes, é importante lembrar que algumas atividades podem revelar informações da sua rede ou modificar a forma como sua máquina se comunica com outros dispositivos.

* **Capturas e consultas:** comandos como `dig`, `nslookup`, `ping`, `traceroute` e `ufw status` são utilizados para consultar e diagnosticar o funcionamento da rede. Já ferramentas como `tcpdump` permitem visualizar e registrar os pacotes que passam pela interface de rede. Essas capturas podem conter informações como endereços IP, domínios e até dados sensíveis, dependendo do tráfego observado. Por isso, mantenha capturas originais e relatórios locais fora do controle de versão, utilizando o `.gitignore`.

* **Testes de firewall e tráfego:** ao liberar ou bloquear portas com o `ufw`, ou gerar tráfego para testar a comunicação entre dispositivos, utilize preferencialmente uma máquina virtual (VM) ou um ambiente controlado. Ao terminar os testes, lembre-se de remover as regras temporárias criadas para evitar que portas permaneçam abertas ou bloqueadas sem necessidade.

---

## Estrutura do Repositório

```text
.
├── scripts/               # Scripts utilizados nas atividades, consultas e testes de rede
├── .gitignore             # Ignora capturas (.pcap), logs, relatórios locais e arquivos de editor
├── README.md              # Documentação principal do projeto
└── assets/                # Pasta destinada às imagens e aos codesnaps da documentação
    ├── codesnap_dig_nslookup.png
    ├── codesnap_ping_traceroute.png
    ├── codesnap_tcpdump.png
    └── codesnap_ufw.png
```

## Como Usar

1. Primeiro, dê permissão de execução aos scripts do projeto. Caso eles estejam dentro da pasta `scripts/`, utilize:

   **Bash**
   ```bash
   chmod +x scripts/*.sh
   ```

2. Execute os testes em um ambiente controlado. Você pode começar consultando um domínio com `dig` ou `nslookup`, verificar a comunicação com outro dispositivo utilizando `ping`, acompanhar os caminhos percorridos pelos pacotes com `traceroute` e observar o tráfego da interface utilizando `tcpdump`. Também é possível comparar o comportamento da rede antes e depois de aplicar uma regra de firewall.

3. Ao finalizar as atividades, remova as regras temporárias criadas no firewall e confira se o ambiente voltou ao estado esperado.

---

## Referência de Comandos e Uso em Cibersegurança

### 1. `dig` e `nslookup` (Resolução DNS)

Permitem consultar servidores DNS para descobrir qual endereço IP está associado a um domínio e visualizar informações sobre os registros DNS.

- **Analogia:** imagine que o DNS seja uma agenda telefônica da internet: você informa o nome de alguém e ela encontra o número correspondente. Nesse cenário, o `dig` funciona como um investigador mais detalhista, apresentando informações como o registro encontrado, o tempo de validade da resposta (`TTL`) e o tempo que a consulta levou para ser concluída (`Query time`). Já o `nslookup` funciona como uma consulta mais rápida e direta, mostrando as principais informações sem tantos detalhes na saída padrão.

- **Por que importa em cibersegurança:** esses comandos ajudam a verificar se um domínio está apontando para o endereço IP esperado e se as respostas estão vindo do servidor DNS correto. Também permitem observar valores de TTL muito baixos e registros ou subdomínios incomuns, que podem merecer uma investigação mais aprofundada em situações envolvendo possíveis ataques como *DNS spoofing* ou *DNS tunneling*.

> **Codesnap (`dig/nslookup`):** ![Codesnap ip addr](assets/codesnap-dig-nslookup.png)

### 2. `ping` e `traceroute` (Alcançabilidade e Saltos na Rede)

Permitem verificar se um dispositivo ou servidor responde pela rede e acompanhar o caminho percorrido pelos pacotes até chegar ao destino.

- **Analogia:** o `ping` funciona como perguntar: *"Ei, você está aí?"* e esperar uma resposta. Ele utiliza pacotes **ICMP** para verificar se o destino responde, medir o tempo de comunicação (`time`, em milissegundos) e identificar possíveis perdas de pacotes. Já o `traceroute` funciona como um mapa de viagem, mostrando os pontos de passagem (*hops*) pelos quais os pacotes passam até chegar ao destino.

- **Por que importa em cibersegurança:** esses comandos ajudam a identificar problemas de comunicação, diferenciar possíveis falhas de conectividade de bloqueios de serviço e descobrir em qual ponto do caminho os pacotes podem estar sendo interrompidos ou demorando mais que o esperado. Também permitem observar mudanças inesperadas nas rotas utilizadas pela rede.

> **Codesnap (`ping/traceroute`):** ![Codesnap ip addr](assets/codesnap-ping-traceroute.png)

### 3. `tcpdump` (Inspeção de Pacotes na Interface)

Permite capturar e visualizar os pacotes que entram e saem de uma interface de rede em tempo real. A opção `-n` evita que os endereços IP e as portas sejam convertidos automaticamente em nomes, facilitando a identificação direta das informações.

- **Analogia:** imagine uma lupa posicionada na entrada e na saída da placa de rede do computador. O `tcpdump` permite observar os pacotes que passam por esse ponto, mostrando informações como origem, destino, protocolo utilizado (`ICMP`, `UDP`/`DNS` ou `TCP`) e horário da comunicação. Enquanto o `traceroute` mostra os pontos pelos quais um pacote passa durante o caminho, o `tcpdump` permite observar os pacotes que chegam ou saem pela interface da própria máquina.

- **Por que importa em cibersegurança:** essa ferramenta permite verificar na prática se determinado pacote foi enviado ou recebido, observar como os dispositivos estão se comunicando e investigar comportamentos inesperados na rede. Também ajuda a conferir se uma regra de firewall está permitindo ou bloqueando o tráfego conforme o esperado.

> **Codesnap (`tcpdump`):** ![Codesnap ip addr](assets/codesnap-tcpdump.png)

### 4. `ufw` (Firewall Local no Linux)

Permite consultar o estado do firewall e gerenciar regras que controlam quais conexões podem entrar ou sair da máquina utilizando o *Uncomplicated Firewall*.

- **Analogia:** imagine o firewall como um porteiro que controla quem pode entrar ou sair de um prédio. Ele segue regras previamente definidas para decidir quais conexões serão permitidas (`allow`) e quais serão bloqueadas (`deny`). No Linux, o `ufw` facilita a criação e o gerenciamento dessas regras.

- **Por que importa em cibersegurança:** o firewall é uma das ferramentas fundamentais para proteger um computador contra conexões indesejadas. Seu uso ajuda a aplicar o princípio do menor privilégio, permitindo somente as comunicações realmente necessárias. Também facilita a identificação de portas que estão expostas sem necessidade e permite testar, na prática, como diferentes regras afetam o tráfego de rede.

> **Codesnap (`ufw`):** ![Codesnap ip addr](assets/codesnap-ufw.png)