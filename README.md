[README_GERAR_APK.md](https://github.com/user-attachments/files/35895686/README_GERAR_APK.md)
# SG2S — Aplicativo Android (.APK) de AET NR-17 / NR-1

Este pacote contém o projeto completo do aplicativo **SG2S AET NR-17** já configurado com:

- **Coleta 100% Offline em Campo** (IndexedDB de alta capacidade + LocalStorage + Service Worker) para fotos, checklists NR-17, NIOSH, MOGT®, Triagem 30 Fatores e histórico sequencial de AETs (`AET-001`, `AET-002`...).
- **Monitor de Rede em Tempo Real** (`🟢 ONLINE · IA PRONTA` / `🟠 OFFLINE · COLETA LOCAL ATIVA`).
- **Integração com IA (Gemini)** no próprio APK para:
  - Analisar vídeos com minutagem (Seção 5);
  - **Estruturar o Laudo Completo com IA** (Seção 8) usando os dados coletados em campo assim que houver internet.
- **Layouts Oficiais Preservados**:
  - Impressão / PDF na folha oficial **SG2S CREA 2193596** (até 4 páginas, sem assinatura individual, cores **AET na Prática®**);
  - Exportação **Word (.doc)** nativa alinhada (com suporte a compartilhamento direto no Android).

---

## Opção 1 — Gerar o APK na nuvem em 3 minutos (SEM instalar Android Studio)

1. Crie uma conta gratuita em **github.com** e crie um repositório **Privado** (ex: `sg2s-aet-apk`).
2. Extraia este arquivo `.zip` e envie todos os arquivos e pastas (incluindo a pasta oculta `.github/workflows/build-apk.yml`) para o repositório.
3. No GitHub, clique na aba **Actions** → **Gerar APK SG2S AET NR-17** → **Run workflow**.
4. Aguarde cerca de 3 minutos. Quando ficar verde, clique no artefato **`SG2S-AET-NR17-APK`** para baixar o `app-debug.apk`.
5. Envie o `.apk` para o celular Android e instale (habilitando "Instalar apps desconhecidos" se solicitado).

## Opção 2 — Gerar o APK no seu computador (Windows + Android Studio)

1. Instale **Node.js 20+** e **Android Studio** (com Android SDK e Java 17).
2. Extraia este `.zip` e dê duplo clique em **`gerar_apk_windows.bat`**.
3. O APK será salvo automaticamente em:
   `android/app/build/outputs/apk/debug/app-debug.apk`
4. Se quiser gerar uma versão assinada para a Play Store, execute `npm run android:open` para abrir no Android Studio e vá em **Build → Generate Signed App Bundle / APK**.
