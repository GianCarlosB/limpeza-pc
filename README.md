# limpeza-pc

Scripts `.bat` para limpar caches e históricos do Windows. Cada script é independente e faz uma única limpeza: não há instalação nem dependências além do que já vem no Windows.

## Scripts

| Script | O que limpa | Pede administrador? | Dá para desfazer? |
| --- | --- | --- | --- |
| [`limpar_cache_icones.bat`](limpar_cache_icones.bat) | Arquivo `IconCache.db`, o cache de ícones do Windows | Sim | Não |
| [`limpar_cache_steam.bat`](limpar_cache_steam.bat) | Pasta `htmlcache`, o cache do navegador interno da Steam | Não | Sim, pela Lixeira |
| [`limpar_historico_executar.bat`](limpar_historico_executar.bat) | Histórico de comandos da janela Executar (`Win + R`) | Não | Não |

## Como usar

1. Baixe o repositório pelo botão **Code > Download ZIP** do GitHub ou clone:

   ```powershell
   git clone https://github.com/GianCarlosB/limpeza-pc.git
   ```

2. Dê dois cliques no script desejado.
3. Leia a mensagem na janela e pressione qualquer tecla para fechar.

Os scripts começam a limpeza assim que são abertos, sem pedir confirmação.

## Detalhes

### Cache de ícones

Apaga `%userprofile%\AppData\Local\IconCache.db`. Use quando ícones aparecem errados, em branco ou desatualizados.

- Se não estiver como administrador, o script pede a elevação (UAC) e abre de novo em outra janela.
- Se você elevar com a senha de **outra** conta, a limpeza acontece no perfil dessa conta, não no seu.
- O script não apaga os arquivos `iconcache_*.db` de `%LocalAppData%\Microsoft\Windows\Explorer`, onde versões recentes do Windows também guardam ícones, nem reinicia o Explorer. Por isso, ele pode não resolver todos os casos.

### Cache da Steam

Envia `%LocalAppData%\Steam\htmlcache` para a Lixeira. Use quando a loja, a biblioteca ou outras páginas dentro da Steam não carregam direito.

- Feche a Steam antes de executar, para que os arquivos não estejam em uso.
- O espaço em disco só é liberado depois de esvaziar a Lixeira.
- Se a pasta não existir, o script avisa e encerra sem alterar nada.

### Histórico do Executar

Remove do Registro a chave abaixo, que guarda os comandos digitados no `Win + R` pelo usuário atual:

```text
HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\RunMRU
```

Se o histórico já estiver vazio e a chave não existir, o `reg` mostra um erro. Nesse caso, não há nada para limpar.

## Observação sobre as mensagens

Os scripts não verificam se a remoção deu certo: a mensagem de conclusão aparece mesmo quando um arquivo está em uso ou ocorre um erro. Na dúvida, confira se o arquivo, a pasta ou o histórico foi mesmo removido.

## Licença

Domínio público, sob a [Unlicense](LICENSE).
