-- =====================================================
-- SENADOR PLAY (STV) - Script SQL para Supabase
-- =====================================================
-- Execute este script no SQL Editor do Supabase
-- =====================================================

-- 1. Criar tabela de categorias
CREATE TABLE IF NOT EXISTS categories (
  id SERIAL PRIMARY KEY,
  name_pt TEXT NOT NULL,
  name_en TEXT NOT NULL,
  name_es TEXT NOT NULL,
  slug TEXT UNIQUE NOT NULL,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 2. Criar tabela de disciplinas (subjects)
CREATE TABLE IF NOT EXISTS subjects (
  id SERIAL PRIMARY KEY,
  name_pt TEXT NOT NULL,
  name_en TEXT,
  name_es TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  created_by UUID REFERENCES auth.users(id) ON DELETE SET NULL
);

-- 3. Criar tabela de vídeos
CREATE TABLE IF NOT EXISTS videos (
  id SERIAL PRIMARY KEY,
  youtube_url TEXT NOT NULL,
  youtube_id TEXT NOT NULL,
  title_pt TEXT NOT NULL,
  title_en TEXT,
  title_es TEXT,
  description_pt TEXT,
  description_en TEXT,
  description_es TEXT,
  category_id INTEGER REFERENCES categories(id) ON DELETE SET NULL,
  subject_id INTEGER REFERENCES subjects(id) ON DELETE SET NULL,
  thumbnail_url TEXT,
  published_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  created_by UUID REFERENCES auth.users(id) ON DELETE SET NULL,
  is_featured BOOLEAN DEFAULT FALSE
);

-- 4. Criar tabela de notícias
CREATE TABLE IF NOT EXISTS news_articles (
  id SERIAL PRIMARY KEY,
  title_pt TEXT NOT NULL,
  title_en TEXT,
  title_es TEXT,
  content_pt TEXT NOT NULL,
  content_en TEXT,
  content_es TEXT,
  image_url TEXT,
  category TEXT,
  published_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  created_by UUID REFERENCES auth.users(id) ON DELETE SET NULL,
  is_featured BOOLEAN DEFAULT FALSE
);

-- =====================================================
-- INSERIR CATEGORIAS PADRÃO
-- =====================================================

INSERT INTO categories (name_pt, name_en, name_es, slug) VALUES
  ('Podcast', 'Podcast', 'Podcast', 'podcast'),
  ('Eventos ao Vivo', 'Live Events', 'Eventos en Vivo', 'eventos-ao-vivo'),
  ('Esporte', 'Sports', 'Deportes', 'esporte'),
  ('Aulas', 'Classes', 'Clases', 'aulas'),
  ('Entretenimento', 'Entertainment', 'Entretenimiento', 'entretenimento'),
  ('Cultura', 'Culture', 'Cultura', 'cultura'),
  ('Aulas do Momento', 'Trending Classes', 'Clases del Momento', 'aulas-do-momento'),
  ('Disciplinas', 'Subjects', 'Materias', 'disciplinas')
ON CONFLICT (slug) DO NOTHING;

-- =====================================================
-- POLÍTICAS DE SEGURANÇA (RLS - Row Level Security)
-- =====================================================

-- Habilitar RLS em todas as tabelas
ALTER TABLE categories ENABLE ROW LEVEL SECURITY;
ALTER TABLE subjects ENABLE ROW LEVEL SECURITY;
ALTER TABLE videos ENABLE ROW LEVEL SECURITY;
ALTER TABLE news_articles ENABLE ROW LEVEL SECURITY;

-- Políticas para CATEGORIES (leitura pública, edição apenas autenticados)
CREATE POLICY "Categories são públicas para leitura"
  ON categories FOR SELECT
  USING (true);

CREATE POLICY "Apenas usuários autenticados podem inserir categorias"
  ON categories FOR INSERT
  TO authenticated
  WITH CHECK (true);

-- Políticas para SUBJECTS
CREATE POLICY "Subjects são públicas para leitura"
  ON subjects FOR SELECT
  USING (true);

CREATE POLICY "Usuários autenticados podem criar subjects"
  ON subjects FOR INSERT
  TO authenticated
  WITH CHECK (true);

CREATE POLICY "Usuários podem deletar suas próprias subjects"
  ON subjects FOR DELETE
  TO authenticated
  USING (auth.uid() = created_by);

-- Políticas para VIDEOS
CREATE POLICY "Videos são públicos para leitura"
  ON videos FOR SELECT
  USING (true);

CREATE POLICY "Usuários autenticados podem criar vídeos"
  ON videos FOR INSERT
  TO authenticated
  WITH CHECK (true);

CREATE POLICY "Usuários podem atualizar seus próprios vídeos"
  ON videos FOR UPDATE
  TO authenticated
  USING (auth.uid() = created_by);

CREATE POLICY "Usuários podem deletar seus próprios vídeos"
  ON videos FOR DELETE
  TO authenticated
  USING (auth.uid() = created_by);

-- Políticas para NEWS_ARTICLES
CREATE POLICY "News são públicas para leitura"
  ON news_articles FOR SELECT
  USING (true);

CREATE POLICY "Usuários autenticados podem criar notícias"
  ON news_articles FOR INSERT
  TO authenticated
  WITH CHECK (true);

CREATE POLICY "Usuários podem atualizar suas próprias notícias"
  ON news_articles FOR UPDATE
  TO authenticated
  USING (auth.uid() = created_by);

CREATE POLICY "Usuários podem deletar suas próprias notícias"
  ON news_articles FOR DELETE
  TO authenticated
  USING (auth.uid() = created_by);

-- =====================================================
-- CRIAR BUCKET DE STORAGE PARA IMAGENS
-- =====================================================
-- Execute este comando no Supabase Dashboard > Storage
-- ou via SQL se tiver as permissões adequadas

-- INSERT INTO storage.buckets (id, name, public)
-- VALUES ('images', 'images', true)
-- ON CONFLICT (id) DO NOTHING;

-- =====================================================
-- ÍNDICES PARA MELHOR PERFORMANCE
-- =====================================================

CREATE INDEX IF NOT EXISTS idx_videos_category ON videos(category_id);
CREATE INDEX IF NOT EXISTS idx_videos_subject ON videos(subject_id);
CREATE INDEX IF NOT EXISTS idx_videos_published ON videos(published_at DESC);
CREATE INDEX IF NOT EXISTS idx_news_published ON news_articles(published_at DESC);
CREATE INDEX IF NOT EXISTS idx_news_featured ON news_articles(is_featured) WHERE is_featured = true;
CREATE INDEX IF NOT EXISTS idx_videos_featured ON videos(is_featured) WHERE is_featured = true;

-- =====================================================
-- DADOS DE EXEMPLO (OPCIONAL)
-- =====================================================

-- Inserir disciplinas de exemplo
INSERT INTO subjects (name_pt, name_en, name_es) VALUES
  ('Matemática', 'Mathematics', 'Matemáticas'),
  ('Português', 'Portuguese', 'Portugués'),
  ('História', 'History', 'Historia'),
  ('Geografia', 'Geography', 'Geografía'),
  ('Ciências', 'Science', 'Ciencias'),
  ('Inglês', 'English', 'Inglés'),
  ('Educação Física', 'Physical Education', 'Educación Física'),
  ('Artes', 'Arts', 'Artes')
ON CONFLICT DO NOTHING;

-- =====================================================
-- FUNÇÕES ÚTEIS
-- =====================================================

-- Função para extrair YouTube ID de uma URL
CREATE OR REPLACE FUNCTION extract_youtube_id(url TEXT)
RETURNS TEXT AS $$
BEGIN
  -- Extrai o ID do YouTube de URLs como:
  -- https://www.youtube.com/watch?v=VIDEO_ID
  -- https://youtu.be/VIDEO_ID
  RETURN SUBSTRING(url FROM 'v=([A-Za-z0-9_-]{11})') 
         COALESCE SUBSTRING(url FROM 'youtu\.be/([A-Za-z0-9_-]{11})');
END;
$$ LANGUAGE plpgsql IMMUTABLE;

-- Trigger para auto-preencher youtube_id ao inserir vídeo
CREATE OR REPLACE FUNCTION set_youtube_id()
RETURNS TRIGGER AS $$
BEGIN
  IF NEW.youtube_id IS NULL OR NEW.youtube_id = '' THEN
    NEW.youtube_id := extract_youtube_id(NEW.youtube_url);
  END IF;
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trigger_set_youtube_id
  BEFORE INSERT OR UPDATE ON videos
  FOR EACH ROW
  EXECUTE FUNCTION set_youtube_id();

-- =====================================================
-- FIM DO SCRIPT
-- =====================================================

-- Verificar se tudo foi criado corretamente:
SELECT 
  'categories' as table_name, COUNT(*) as record_count FROM categories
UNION ALL
SELECT 'subjects', COUNT(*) FROM subjects
UNION ALL
SELECT 'videos', COUNT(*) FROM videos
UNION ALL
SELECT 'news_articles', COUNT(*) FROM news_articles;
