
-- Crear tabla de usuarios
CREATE TABLE IF NOT EXISTS users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Crear tabla de configuración de usuarios
CREATE TABLE IF NOT EXISTS user_settings (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    theme VARCHAR(20) DEFAULT 'light',
    personality VARCHAR(50) DEFAULT 'professional',
    first_time BOOLEAN DEFAULT true,
    welcome_messages_shown JSONB DEFAULT '[]'::jsonb,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Crear tabla de historial de chats
CREATE TABLE IF NOT EXISTS chat_histories (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    chat_id VARCHAR(100) NOT NULL,
    title VARCHAR(255) NOT NULL,
    messages JSONB NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    UNIQUE(username, chat_id)
);

-- Crear índices para mejor rendimiento
CREATE INDEX IF NOT EXISTS idx_users_username ON users(username);
CREATE INDEX IF NOT EXISTS idx_user_settings_username ON user_settings(username);
CREATE INDEX IF NOT EXISTS idx_chat_histories_username ON chat_histories(username);
CREATE INDEX IF NOT EXISTS idx_chat_histories_chat_id ON chat_histories(chat_id);
CREATE INDEX IF NOT EXISTS idx_chat_histories_created_at ON chat_histories(created_at DESC);

-- Habilitar RLS (Row Level Security) - opcional pero recomendado
ALTER TABLE users ENABLE ROW LEVEL SECURITY;
ALTER TABLE user_settings ENABLE ROW LEVEL SECURITY;
ALTER TABLE chat_histories ENABLE ROW LEVEL SECURITY;

-- Políticas básicas de seguridad (opcional)
CREATE POLICY "Users can view own data" ON users FOR SELECT USING (true);
CREATE POLICY "Users can insert own data" ON users FOR INSERT WITH CHECK (true);

CREATE POLICY "Users can view own settings" ON user_settings FOR ALL USING (true);
CREATE POLICY "Users can insert own settings" ON user_settings FOR INSERT WITH CHECK (true);

CREATE POLICY "Users can view own chats" ON chat_histories FOR ALL USING (true);
CREATE POLICY "Users can insert own chats" ON chat_histories FOR INSERT WITH CHECK (true);
