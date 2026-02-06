import React, { useState, useRef, useEffect } from 'react';

const WEBHOOK_URL = 'http://localhost:5678/webhook/faq-chatbot';

export default function ChatbotFAQ() {
  const [messages, setMessages] = useState([]);
  const [input, setInput] = useState('');
  const [loading, setLoading] = useState(false);
  const messagesEndRef = useRef(null);
  const sessionId = useRef('web-' + Date.now());

  useEffect(() => {
    // Mensagem inicial
    enviarMensagem('menu', true);
  }, []);

  useEffect(() => {
    messagesEndRef.current?.scrollIntoView({ behavior: 'smooth' });
  }, [messages]);

  const enviarMensagem = async (texto, isInit = false) => {
    if (!texto.trim()) return;

    if (!isInit) {
      setMessages(prev => [...prev, { tipo: 'user', texto }]);
    }
    setInput('');
    setLoading(true);

    try {
      const res = await fetch(WEBHOOK_URL, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
          mensagem: texto,
          sessao_id: sessionId.current,
          canal: 'web'
        })
      });

      const data = await res.json();
      
      if (data.resposta) {
        setMessages(prev => [...prev, { tipo: 'bot', texto: data.resposta }]);
      }
    } catch (error) {
      setMessages(prev => [...prev, { 
        tipo: 'bot', 
        texto: '❌ Erro ao conectar com o servidor. Verifique se o n8n está ativo.' 
      }]);
    } finally {
      setLoading(false);
    }
  };

  const handleSubmit = (e) => {
    e.preventDefault();
    enviarMensagem(input);
  };

  const formatarTexto = (texto) => {
    return texto
      .replace(/\*([^*]+)\*/g, '<strong>$1</strong>')
      .replace(/_([^_]+)_/g, '<em>$1</em>')
      .replace(/\n/g, '<br>');
  };

  const sugestoes = ['menu', 'reprovei', 'estágio', 'diploma', 'periódicos', 'SIGAA'];

  return (
    <div className="flex flex-col h-screen bg-gray-900 text-gray-100">
      {/* Header */}
      <header className="bg-gray-800 border-b border-gray-700 p-4">
        <h1 className="text-lg font-semibold">🎓 FAQ Bot — FASI / UFPA Cametá</h1>
        <p className="text-xs text-gray-400">Conectado ao PostgreSQL via n8n</p>
      </header>

      {/* Messages */}
      <div className="flex-1 overflow-y-auto p-4 space-y-3">
        {messages.map((msg, i) => (
          <div
            key={i}
            className={`max-w-[80%] p-3 rounded-lg ${
              msg.tipo === 'user'
                ? 'ml-auto bg-blue-600 text-white'
                : 'bg-gray-800 border border-gray-700'
            }`}
          >
            <div 
              className="text-sm leading-relaxed"
              dangerouslySetInnerHTML={{ __html: formatarTexto(msg.texto) }} 
            />
          </div>
        ))}
        
        {loading && (
          <div className="bg-gray-800 border border-gray-700 p-3 rounded-lg w-fit">
            <div className="flex gap-1">
              <span className="w-2 h-2 bg-gray-500 rounded-full animate-bounce" />
              <span className="w-2 h-2 bg-gray-500 rounded-full animate-bounce" style={{ animationDelay: '0.1s' }} />
              <span className="w-2 h-2 bg-gray-500 rounded-full animate-bounce" style={{ animationDelay: '0.2s' }} />
            </div>
          </div>
        )}
        
        <div ref={messagesEndRef} />
      </div>

      {/* Sugestões */}
      <div className="px-4 pb-2 flex gap-2 flex-wrap">
        {sugestoes.map(s => (
          <button
            key={s}
            onClick={() => enviarMensagem(s)}
            className="text-xs bg-gray-800 hover:bg-gray-700 border border-gray-600 px-3 py-1 rounded-full transition"
          >
            {s}
          </button>
        ))}
      </div>

      {/* Input */}
      <form onSubmit={handleSubmit} className="p-4 bg-gray-800 border-t border-gray-700">
        <div className="flex gap-2">
          <input
            type="text"
            value={input}
            onChange={(e) => setInput(e.target.value)}
            placeholder="Digite sua dúvida..."
            className="flex-1 bg-gray-700 border border-gray-600 rounded-lg px-4 py-2 text-sm focus:outline-none focus:border-blue-500"
            disabled={loading}
          />
          <button
            type="submit"
            disabled={loading || !input.trim()}
            className="bg-blue-600 hover:bg-blue-500 disabled:opacity-50 px-4 py-2 rounded-lg font-medium transition"
          >
            Enviar
          </button>
        </div>
      </form>
    </div>
  );
}