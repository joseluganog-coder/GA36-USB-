# GA36 Display Fix v0.1 — experimental
Port do driver JD9366 e tabela DCS do GA36 BSP (commit d9953a259a1861beae3fc16a2d2ea20adeb5f4f1) para Debianator (a40b2d8e989a0432296b98f521f389d8d9d6e191). Mantém o restante do DTS e o kernel 6.18.56. Ajusta compatible, power-supply e alimentação DSI/DPHY conforme BSP. Driver registrado usando a opção NV3051D já habilitada; ambos permanecem compilados. Não confirmado para o lote de outubro nem compilado/testado em hardware.

## GitHub Actions (Windows)
Crie um repositório vazio no GitHub, envie o conteúdo desta pasta incluindo .github (preferencialmente via git), habilite Actions e execute manualmente GA36 Display Fix v0.1. Baixe o artifact se o build passar. Alternativamente, em Linux com Docker execute `./build.sh kernel`. Requer internet para baixar Linux e dependências.

## Teste
Use cartão separado com Debianator funcional em áudio. Faça backup de zImage e sun8i-a33-gameconsole-r36s-ga36.dtb da partição de boot. Substitua ambos pelos arquivos compilados, ejete e teste. Se falhar, restaure ambos. Não use em EmuELEC. Não altere bootloader. Se continuar cinza, conecte OTG ao PC, abra serial 115200 e capture `dmesg` (especialmente drm, dsi, jd9366, regulator). Não há garantia de que o painel físico seja JD9366.

## Limites
Não contém binários compilados. O código do BSP foi escrito para Linux 6.12.41 e pode precisar de ajustes de API no 6.18.56. A alimentação do painel foi mantida conforme o BSP; não foram alteradas tensões. O restante da placa pode diferir. Não execute em outra revisão sem verificar.
