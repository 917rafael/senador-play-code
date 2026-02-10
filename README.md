# 📺 SENADOR PLAY (STV)

![Senador Play Logo](https://img.shields.io/badge/STV-Senador%20Play-7d2e2e?style=for-the-badge)
![React](https://img.shields.io/badge/React-18.2-61DAFB?style=flat-square&logo=react)
![Supabase](https://img.shields.io/badge/Supabase-Database-3ECF8E?style=flat-square&logo=supabase)
![Tailwind CSS](https://img.shields.io/badge/Tailwind-CSS-38B2AC?style=flat-square&logo=tailwind-css)

> Plataforma educacional de vídeos e notícias para alunos e professores

## 🎯 Sobre o Projeto

Senador Play (STV) é uma plataforma web desenvolvida como projeto escolar que permite o compartilhamento de vídeos educacionais hospedados no YouTube e notícias em formato de texto. O sistema suporta três idiomas (Português, Inglês e Espanhol) e possui área administrativa para cadastro de conteúdo.

### ✨ Funcionalidades Principais

- ✅ **Página Inicial** com vídeo mais recente e notícias em destaque
- ✅ **Categorias de Vídeos**: Podcast, Eventos ao Vivo, Esporte, Aulas, Entretenimento, Cultura, Aulas do Momento
- ✅ **Disciplinas Personalizáveis**: Sistema de filtros customizáveis
- ✅ **Sistema Multilíngue**: Português, Inglês e Espanhol
- ✅ **Área Administrativa**: Cadastro simplificado de vídeos e notícias
- ✅ **Autenticação**: Login seguro para editores
- ✅ **Upload de Imagens**: Para notícias em texto
- ✅ **Design Responsivo**: Funciona em celular, tablet e desktop

## 🚀 Começando

### Pré-requisitos

Antes de começar, você precisa ter instalado:

- [Node.js](https://nodejs.org/) (versão 18 ou superior)
- [Git](https://git-scm.com/)
- Conta no [Supabase](https://supabase.com/) (gratuita)

### 📦 Instalação Passo a Passo

#### 1. Baixar o Projeto

Você tem duas opções:

**Opção A: Clonar com Git**
```bash
git clone https://github.com/seu-usuario/senador-play.git
cd senador-play
```

**Opção B: Download Manual**
1. Baixe o arquivo ZIP deste repositório
2. Extraia para uma pasta
3. Abra o terminal/prompt na pasta extraída

#### 2. Instalar Dependências

```bash
npm install
```

Isso pode levar alguns minutos. O npm vai baixar todas as bibliotecas necessárias.

#### 3. Configurar o Supabase

##### 3.1. Criar Projeto no Supabase

1. Acesse [supabase.com](https://supabase.com/)
2. Crie uma conta (se ainda não tiver)
3. Clique em "New Project"
4. Escolha:
   - Nome do projeto: `senador-play`
   - Database Password: crie uma senha forte
   - Region: escolha o mais próximo de você
5. Aguarde a criação do projeto (leva ~2 minutos)

##### 3.2. Obter Credenciais

1. No dashboard do Supabase, clique em **Settings** (engrenagem no menu lateral)
2. Vá em **API**
3. Copie:
   - **Project URL**
   - **anon public** (API Key)

##### 3.3. Configurar Variáveis de Ambiente

1. Copie o arquivo `.env.example` e renomeie para `.env`:
   ```bash
   cp .env.example .env
   ```

2. Abra o arquivo `.env` e cole suas credenciais:
   ```env
   VITE_SUPABASE_URL=https://xxxxxxxxxxxxx.supabase.co
   VITE_SUPABASE_ANON_KEY=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
   ```

##### 3.4. Criar Banco de Dados

1. No dashboard do Supabase, vá em **SQL Editor**
2. Clique em **New Query**
3. Abra o arquivo `database.sql` (na raiz do projeto)
4. Copie todo o conteúdo e cole no SQL Editor
5. Clique em **Run** (ou pressione Ctrl+Enter)
6. Aguarde a confirmação de sucesso

##### 3.5. Criar Bucket de Imagens

1. No dashboard do Supabase, vá em **Storage**
2. Clique em **Create a new bucket**
3. Nome do bucket: `images`
4. Marque como **Public**
5. Clique em **Create bucket**

##### 3.6. Criar Primeiro Usuário

1. No dashboard do Supabase, vá em **Authentication** > **Users**
2. Clique em **Add user** > **Create new user**
3. Preencha:
   - Email: seu email
   - Password: sua senha
   - Marque "Auto Confirm User"
4. Clique em **Create user**

Pronto! Agora você pode fazer login no app com essas credenciais.

#### 4. Executar o Projeto

```bash
npm run dev
```

O aplicativo abrirá automaticamente em: http://localhost:3000

### 🎨 Personalização de Cores

Para mudar as cores do tema, edite o arquivo `tailwind.config.js`:

```javascript
colors: {
  primary: {
    500: '#7d2e2e', // Cor principal (bordô) - MUDE AQUI
    // ...
  }
}
```

## 📖 Guia de Uso

### Para Visitantes

1. **Página Inicial**: Veja o vídeo mais recente e notícias em destaque
2. **Categorias**: Navegue pelos diferentes tipos de conteúdo
3. **Notícias**: Leia as últimas notícias publicadas
4. **Idioma**: Clique na bandeira no canto superior para mudar o idioma

### Para Editores (Alunos e Professores)

#### Login

1. Clique em **Entrar** no menu
2. Digite seu email e senha
3. Clique em **Entrar**

#### Cadastrar Notícia

1. Após o login, vá em **Administração** > **Criar Notícia**
2. Preencha os campos em 3 idiomas:
   - **Português**: obrigatório
   - **Inglês**: opcional (se vazio, mostrará português)
   - **Espanhol**: opcional (se vazio, mostrará português)
3. Faça upload de uma imagem (opcional)
4. Marque "Destacar" se quiser que apareça na página inicial
5. Clique em **Publicar Notícia**

#### Cadastrar Vídeo

1. Vá em **Administração** > **Adicionar Vídeo**
2. Cole a URL do YouTube:
   - Exemplo: `https://www.youtube.com/watch?v=dQw4w9WgXcQ`
3. Preencha título e descrição em 3 idiomas
4. Selecione a categoria
5. (Opcional) Selecione uma disciplina
6. Marque "Destacar" se necessário
7. Clique em **Adicionar Vídeo**

#### Gerenciar Disciplinas

1. Vá em **Administração** > **Gerenciar Disciplinas**
2. Para criar nova:
   - Preencha os nomes em 3 idiomas
   - Clique em **Adicionar**
3. Para excluir:
   - Clique no botão de excluir ao lado da disciplina

## 🗂️ Estrutura do Projeto

```
senador-play/
├── public/              # Arquivos públicos estáticos
├── src/
│   ├── assets/         # Imagens e recursos
│   ├── components/     # Componentes React
│   │   ├── common/    # Componentes reutilizáveis
│   │   ├── layout/    # Header, Footer
│   │   └── forms/     # Formulários
│   ├── contexts/      # Contextos (Auth, Language)
│   ├── i18n/          # Traduções
│   ├── lib/           # Configurações (Supabase)
│   ├── pages/         # Páginas
│   │   ├── Admin/    # Páginas administrativas
│   │   └── ...
│   ├── App.jsx        # Componente principal
│   ├── main.jsx       # Entrada da aplicação
│   └── index.css      # Estilos globais
├── database.sql       # Script do banco de dados
├── .env.example       # Exemplo de variáveis de ambiente
├── package.json       # Dependências do projeto
└── README.md         # Este arquivo
```

## 🔧 Tecnologias Utilizadas

### Frontend
- **React 18** - Biblioteca JavaScript para interfaces
- **React Router** - Navegação entre páginas
- **Tailwind CSS** - Framework de CSS utilitário
- **i18next** - Sistema de internacionalização
- **Lucide React** - Ícones modernos
- **date-fns** - Manipulação de datas
- **Vite** - Ferramenta de build ultra-rápida

### Backend
- **Supabase** - Backend as a Service
  - PostgreSQL - Banco de dados
  - Auth - Autenticação
  - Storage - Armazenamento de imagens
  - Realtime - Atualizações em tempo real

## 📱 Capturas de Tela

### Página Inicial
- Vídeo em destaque
- Notícias principais
- Categorias

### Área Administrativa
- Dashboard simples
- Formulários intuitivos
- Upload de imagens

## 🐛 Solução de Problemas

### Erro: "Missing Supabase environment variables"

**Causa**: Arquivo `.env` não foi configurado corretamente.

**Solução**:
1. Verifique se o arquivo `.env` existe na raiz do projeto
2. Confirme que as credenciais do Supabase estão corretas
3. Reinicie o servidor (`npm run dev`)

### Erro ao fazer login: "Invalid login credentials"

**Causa**: Usuário não foi criado no Supabase.

**Solução**:
1. Acesse o dashboard do Supabase
2. Vá em Authentication > Users
3. Crie um novo usuário manualmente

### Imagens não aparecem

**Causa**: Bucket de storage não foi criado ou não é público.

**Solução**:
1. Vá em Storage no Supabase
2. Verifique se o bucket `images` existe
3. Confirme que ele está marcado como público

### Erro ao executar database.sql

**Causa**: Pode haver problemas de permissão ou sintaxe.

**Solução**:
1. Execute o script em partes menores
2. Verifique erros específicos no console
3. Certifique-se de estar usando PostgreSQL 14+

## 📝 Tarefas Futuras

- [ ] Adicionar busca de vídeos
- [ ] Sistema de comentários
- [ ] Estatísticas de visualização
- [ ] Edição de conteúdo existente
- [ ] Notificações push
- [ ] Modo escuro
- [ ] PWA (Progressive Web App)
- [ ] Export de relatórios

## 🤝 Contribuindo

Este é um projeto educacional, mas sugestões são bem-vindas!

1. Faça um Fork do projeto
2. Crie uma Branch para sua feature (`git checkout -b feature/MinhaFeature`)
3. Commit suas mudanças (`git commit -m 'Adiciona MinhaFeature'`)
4. Push para a Branch (`git push origin feature/MinhaFeature`)
5. Abra um Pull Request

## 📄 Licença

Este projeto é de código aberto e está disponível sob a Licença MIT.

## 👥 Autores

- **Seu Nome** - *Desenvolvedor Principal* - [Seu GitHub](https://github.com/seu-usuario)
- **Professores e Alunos** - *Contribuidores*

## 🙏 Agradecimentos

- Comunidade React
- Time do Supabase
- Desenvolvedores do Tailwind CSS
- Todos os alunos e professores que usarão esta plataforma

---

**Desenvolvido com ❤️ para fins educacionais**

📺 **Senador Play (STV)** - Conectando educação através de vídeos e notícias
