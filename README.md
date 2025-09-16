# 📌 Script de Teleportes (MTA:SA)

Script em **Lua** para o **Multi Theft Auto: San Andreas**, que facilita o teleporte de administradores por meio do comando `/teleportes`.  

## 🚀 Funcionalidades
- Comando **/teleportes** restrito a administradores via **ACL**.  
- Configuração centralizada dos pontos de teleporte no arquivo **shared.lua**.  
- Validação no **servidor** para maior segurança.  
- Estrutura modular para fácil manutenção e expansão.  

---

## ⚙️ Instalação

1. Copie a pasta **teleportes** para `server/mods/deathmatch/resources/`.  

2. Certifique-se de adicionar o resource ao `mtaserver.conf`:
   ```xml
   <resource src="teleportes" startup="1" protected="0" />

   