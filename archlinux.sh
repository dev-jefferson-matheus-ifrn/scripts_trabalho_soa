#!/bin/bash

# Cabeçalho CGI obrigatório
echo "Content-type: text/html;charset=utf-8"
echo ""

QUERY_STRING_ACTION=$(echo "$QUERY_STRING" | sed -n 's/^.*action=\([^&]*\).*$/\1/p')

QUERY_STRING_SEARCH_PACKAGE=$(echo "$QUERY_STRING" | sed -n 's/^.*pkg=\([^&]*\).*$/\1/p') 

cat <<EOF
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <title>Arch Linux Server Dashboard</title>
    <style>
        body {
            background-color: #101010;
            color: #eeeeee;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            padding: 20px;
        }
        .container {
            max-width: 1000px;
            margin: auto;
        }
        h1, h2 {
            color: #1793d1;
            border-bottom: 2px solid #1793d1;
            padding-bottom: 10px;
        }
        /* Estilo do Terminal para o Fastfetch */
        .terminal {
            background-color: #1a1a1a;
            border-left: 5px solid #1793d1;
            padding: 20px;
            font-family: 'Courier New', Courier, monospace;
            box-shadow: 0 4px 15px rgba(0,0,0,0.5);
            overflow-x: auto;
            margin-bottom: 30px;
        }
        pre {
            margin: 0;
            line-height: 1.2;
            color: #ffffff;
        }
        /* Estilo da Tabela de Variáveis */
        table {
            width: 100%;
            border-collapse: collapse;
            background-color: #1a1a1a;
            font-size: 0.9em;
        }
        th {
            background-color: #1793d1;
            color: white;
            text-align: left;
            padding: 12px;
        }
        td {
            padding: 8px 12px;
            border-bottom: 1px solid #333;
            font-family: monospace;
        }
        tr:hover {
            background-color: #252525;
        }
        .var-name {
            color: #1793d1;
            font-weight: bold;
        }

        .nav { margin-bottom: 20px; border-bottom: 1px solid #1793d1; padding-bottom: 10px; }
            a { color: #1793d1; text-decoration: none; margin-right: 15px; }
            .result { background: #1a1a1a; padding: 15px; border-radius: 5px; color: #00ff00; }
        .love{
        	margin:0
        }
    </style>
</head>
<body>

<div class='nav'>
    <a href='?action=list'>📦 Listar pacotes</a>
    <form style='display:inline' method='GET'>
        <input type='hidden' name='action' value='search'>
        <input type='text' name='pkg' placeholder='Buscar pacote...'>
    </form>
</div>

    <div class="container">
        <h1><a href='mylove.sh?nome=Letícia' class='love'>A</a>rch Linux Informaçṍes do sistema</h1>
EOF

case "$QUERY_STRING_ACTION" in
	"list")
		echo "Últimas atividades no Pacman:</h2>"
		echo "<pre class='result'>$(tail -n 15 /var/log/pacman.log)</pre>"
		;;
	"search")
		if [ -n "$QUERY_STRING_SEARCH_PACKAGE" ] ; then
			echo "<h2>Resultado da busca: $QUERY_STRING_SEARCH_PACKAGE</h2>"
			echo "<div class= 'result-box'><pre>$(pacman -Ss $QUERY_STRING_SEARCH_PACKAGE | nl)</pre></div>"
		fi
esac      
cat <<EOF
        
        <h2>Informações da Máquina</h2>
        <div class="terminal">
            <pre>$(hostnamectl)</pre>
        </div>

        <h2>Variáveis de Ambiente (CGI)</h2>
        <table>
            <thead>
                <tr>
                    <th>Variável</th>
                    <th>Valor</th>
                </tr>
            </thead>
            <tbody>
EOF

# Loop para gerar as linhas da tabela
env | sort | while IFS='=' read -r name value; do
    # Escapa caracteres HTML básicos para evitar quebra de layout
    safe_value=$(echo "$value" | sed 's/&/\&amp;/g; s/</\&lt;/g; s/>/\&gt;/g')
    echo "<tr><td class='var-name'>$name</td><td>$safe_value</td></tr>"
done



cat <<EOF
            </tbody>
        </table>
        <p style="text-align: center; margin-top: 30px; color: #555;">
            Gerado via Bash CGI em $(date)
        </p>
    </div>
</body>
</html>
EOF

