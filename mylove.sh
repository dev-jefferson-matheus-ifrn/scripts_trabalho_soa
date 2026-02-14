#!/bin/bash

# Cabeçalho CGI
echo "Content-type: text/html;charset=utf-8"
echo ""

# Extração de variáveis da Query String
# Formato esperado: ?nome=Alguem&motivo=carinho&cor=ff69b4
NOME=$(echo "$QUERY_STRING" | sed -n 's/^.*nome=\([^&]*\).*$/\1/p' | sed 's/%20/ /g')
MOTIVO=$(echo "$QUERY_STRING" | sed -n 's/^.*motivo=\([^&]*\).*$/\1/p' | sed 's/%20/ /g')
COR=$(echo "$QUERY_STRING" | sed -n 's/^.*cor=\([^&]*\).*$/\1/p')

# Valores padrão caso a URL esteja vazia
[ -z "$NOME" ] && NOME="Meu Amor"
[ -z "$COR" ] && COR="e74c3c" # Vermelho paixão padrão
[ -z "$MOTIVO" ] && MOTIVO="você é a melhor parte do meu código"

cat <<EOF
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <title>Declaração Bash</title>
    <style>
        body {
            background-color: #fce4ec;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
            font-family: 'Comic Sans MS', cursive, sans-serif;
        }
        .card {
            background: white;
            padding: 40px;
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            text-align: center;
            border: 4px solid #$COR;
            max-width: 400px;
        }
        .heart {
            color: #$COR;
            font-size: 50px;
            animation: pulse 1s infinite;
        }
        h1 { color: #333; }
        p { color: #555; font-size: 1.2em; }
        
        @keyframes pulse {
            0% { transform: scale(1); }
            50% { transform: scale(1.2); }
            100% { transform: scale(1); }
        }
        .footer { font-size: 0.8em; color: #999; margin-top: 20px; }
    </style>
</head>
<body>
    <div class="card">
        <div class="heart">❤</div>
        <h1>Olá, $NOME!</h1>
        <p>Eu só queria dizer que...</p>
        <p><strong>$MOTIVO</strong></p>
        <div class="heart">❤</div>
        
        <div class="footer">
            Gerado com amor pelo kernel $(uname -r) <br>
            em $(date +%d/%m/%Y)
        </div>
    </div>
</body>
</html>
EOF
