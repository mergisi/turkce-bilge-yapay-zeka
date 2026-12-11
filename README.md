# Bilge 9B GGUF

**Türkçe** · [English](#english)

TÜBİTAK BİLGEM'in Türkçe dil modeli **Bilge-9B-base**'in telefon ve dizüstü bilgisayarda çalışacak şekilde küçültülmüş (GGUF) sürümü. Model dosyası Hugging Face'te:
👉 **[huggingface.co/mergisi/mergisi-Bilge-9B-GGUF](https://huggingface.co/mergisi/mergisi-Bilge-9B-GGUF)**

> **Resmî değildir.** Bu depo TÜBİTAK veya TÜBİTAK BİLGEM ile bağlantılı değildir ve onlar tarafından onaylanmamıştır. Bilge'nin resmî sitesi: [bilge.gov.tr](https://bilge.gov.tr)

## Hangi dosya hangi cihaza?

| Cihaz | Dosya | Boyut | Gereken bellek |
|---|---|---|---|
| iPhone (15 Pro, 16 ve sonrası) | Q3_K_S GGUF | 4,12 GB | 8 GB |
| Mac (Apple Silicon) / PC | Q3_K_S GGUF | 4,12 GB | 8 GB, tercihen 16 GB |
| Ekran kartı (resmî) | [BILGEM-AI/Bilge-9B-base](https://huggingface.co/BILGEM-AI) BF16 | ~18 GB | 24 GB VRAM, önerilen 48 GB |

## Nasıl kullanılır?

- **iPhone (internetsiz):** [OnDevice LLM](https://apps.apple.com/app/id6761696880) ile, uygulamanın bir sonraki güncellemesinde.
- **Mac / PC (internetsiz):** güncel [llama.cpp](https://github.com/ggml-org/llama.cpp) ile, aşağıdaki gibi.
- **Bulutta, tam boy model:** kendi GPU sunucunuzu kurmak isterseniz topluluk projesi [saidsurucu/bilge9b-chatbot](https://github.com/saidsurucu/bilge9b-chatbot) (Modal.com hesabı gerekir).
- Adım adım Türkçe rehber: [ondevicellm.app/tr/bilge-nasil-kullanilir](https://ondevicellm.app/tr/bilge-nasil-kullanilir)

### Mac / PC'de llama.cpp ile

```bash
brew install llama.cpp        # veya github.com/ggml-org/llama.cpp
hf download mergisi/mergisi-Bilge-9B-GGUF mergisi-Bilge-9B-Q3_K_S.gguf --local-dir .
git clone https://github.com/mergisi/turkce-bilge-yapay-zeka && cd turkce-bilge-yapay-zeka
./examples/sor.sh "Kahvaltı için üç sağlıklı öneri ver." ../mergisi-Bilge-9B-Q3_K_S.gguf
```

Bilge bir temel model olduğu için `sor.sh` soruyu birkaç örnek "Soru: / Cevap:" çiftinin ([examples/ornek-prompt.txt](examples/ornek-prompt.txt)) arkasına ekler; sıcaklık 0,3, tekrar cezası kapalı (açıkken örnekleri yok sayıyor). M3 MacBook'ta, llama.cpp build 11960 ile denendi: kısa bir cevap ~6 sn, üç maddelik bir cevap ~10 sn.

Not: Bilge-9B bir **temel (base) modeldir**, sohbet için eğitilmemiştir; sohbet programlarında metni devam ettirebilir. Bilgi hatası yapabilir, önemli bilgileri kontrol edin.

## iPhone'da çalışırken

iPhone 15 Pro'da, internetsiz, saniyede ~3-6 token: [video](https://x.com/mustafaergisi/status/2131410112304570778)

---

<a id="english"></a>
## English

Quantized (GGUF) build of **Bilge-9B-base**, the Turkish language model by TÜBİTAK BİLGEM, sized for phones and laptops. Files: **[huggingface.co/mergisi/mergisi-Bilge-9B-GGUF](https://huggingface.co/mergisi/mergisi-Bilge-9B-GGUF)**

> **Unofficial.** Not affiliated with or endorsed by TÜBİTAK or TÜBİTAK BİLGEM. Official site: [bilge.gov.tr](https://bilge.gov.tr)

| Device | File | Size | Memory |
|---|---|---|---|
| iPhone (15 Pro, 16 and later) | Q3_K_S GGUF | 4.12 GB | 8 GB |
| Mac (Apple Silicon) / PC | Q3_K_S GGUF | 4.12 GB | 8 GB, 16 GB recommended |
| GPU (official) | BILGEM-AI/Bilge-9B-base BF16 | ~18 GB | 24 GB VRAM, 48 GB recommended |

- **Mac / PC:** with a recent [llama.cpp](https://github.com/ggml-org/llama.cpp): `./examples/sor.sh "your question" path/to/mergisi-Bilge-9B-Q3_K_S.gguf` (few-shot "Soru:/Cevap:" prompt, temp 0.3, no repeat penalty; tested on an M3 MacBook, llama.cpp build 11960).
- **Cloud, full-size model:** community project [saidsurucu/bilge9b-chatbot](https://github.com/saidsurucu/bilge9b-chatbot) (needs a Modal.com account).
- **iPhone:** in [OnDevice LLM](https://apps.apple.com/app/id6761696880), with the app's next update. Demo: [running offline on iPhone 15 Pro](https://x.com/mustafaergisi/status/2131410112304570778).

Bilge-9B is a **base model** (not chat-tuned) and can state wrong facts.

## License

Model weights: **TÜBİTAK Bilge Community License 1.0** ([bilge.gov.tr/license](https://bilge.gov.tr/license)); see `LICENSE`, `NOTICE` and `TRADEMARK` (same files as on the Hugging Face repo).

**Built with Bilge — https://bilge.gov.tr/license**
