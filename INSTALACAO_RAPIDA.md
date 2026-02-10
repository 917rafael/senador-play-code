# 🚀 GUIA RÁPIDO DE INSTALAÇÃO - SENADOR PLAY

## ⚡ Passos Rápidos

### 1. Instalar Dependências
```bash
npm install
```

### 2. Configurar Supabase

1. Crie projeto em: https://supabase.com
2. Copie `.env.example` para `.env`
3. Cole suas credenciais no `.env`:
   - URL do projeto
   - Chave anônima (anon key)

### 3. Criar Banco de Dados

1. Vá em **SQL Editor** no Supabase
2. Cole o conteúdo de `database.sql`
3. Clique em **Run**

### 4. Criar Bucket de Imagens

1. Vá em **Storage** no Supabase
2. Crie bucket chamado `images`
3. Marque como **Public**

### 5. Criar Usuário Admin

1. Vá em **Authentication** > **Users**
2. Clique em **Add user**
3. Preencha email e senha
4. Marque **Auto Confirm User**

### 6. Executar o Projeto

```bash
npm run dev
```

Acesse: http://localhost:3000

## 🎯 Primeiros Passos no App

1. Clique em **Entrar**
2. Use as credenciais criadas no Supabase
3. Vá em **Administração**
4. Cadastre seu primeiro vídeo ou notícia!

## 📚 Estrutura de Tradução

- **Português**: Campo obrigatório (todas as notícias e vídeos)
- **Inglês/Espanhol**: Campos opcionais
- Se não preencher EN/ES, o sistema mostra o conteúdo em PT

## ❓ Problemas Comuns

**"Missing Supabase environment variables"**
→ Verifique se o arquivo `.env` existe e está preenchido

**Erro ao fazer login**
→ Certifique-se de que criou o usuário no Supabase Auth

**Imagens não aparecem**
→ Verifique se o bucket `images` está público

## 📞 Suporte

Consulte o `README.md` completo para mais detalhes!

---
**Senador Play (STV)** - Desenvolvido para fins educacionais
