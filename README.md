# Malto FLOP Agent

**Independent FLOP Testnet Operator CLI**

Malto FLOP Agent, FLOP Testnet üzerinde miner keşfi, analitik görev yürütme, faucet yönetimi, ödeme takibi ve kanal kurtarma işlemlerini yerel bilgisayardan yönetmek için geliştirilmiş bağımsız bir komut satırı aracıdır (CLI).

Proje; ücretli oturumları kontrollü biçimde yürütmeyi, başarısız işlemlerde gereksiz harcamaları önlemeyi, görev sırasını korumayı ve belirsiz zincir sonuçlarında işlem kayıtlarını kaybetmemeyi amaçlar.

- **Proje:** Malto FLOP Agent
- **Mevcut sürüm:** 0.2.0
- **Ağ:** FLOP Testnet
- **Paket:** `malto-flop-agent`
- **Çalışma ortamı:** Node.js
- **Lisans:** Depodaki `LICENSE` dosyasına bakın.

GitHub: https://github.com/alicinar462-tech/malto-flop-agent

---

## İçindekiler

1. Projenin amacı
2. Temel özellikler
3. Sistem mimarisi
4. Gereksinimler
5. Kurulum
6. İlk çalıştırma
7. Komut referansı
8. Görev rotasyonu
9. Miner keşfi ve seçimi
10. Ödeme ve ücret güvenliği
11. Faucet yönetimi
12. Kanal kurtarma
13. Yerel veri ve kayıt yönetimi
14. Güvenlik modeli
15. RPC ve SDK uyumluluğu
16. Hata yönetimi
17. Test ve geliştirme
18. Sürüm geçmişi
19. Katkı ve lisans

---

## 1. Projenin Amacı

FLOP Testnet üzerinde çalışan miner'larla etkileşim kurmak, analitik görevleri yürütmek ve ödemeleri takip etmek birden fazla işlem adımının dikkatli yönetilmesini gerektirir.

Malto FLOP Agent bu süreci tek bir yerel CLI üzerinden yönetir.

Projenin temel tasarım ilkeleri:

- **Kontrollü harcama:** İşlem başlatılmadan önce bütçe ve ağ ücretlerini değerlendirmek.
- **İşlem güvenliği:** Belirsiz sonuçlarda aynı işlemi kontrolsüz biçimde tekrarlamamak.
- **Görev sürekliliği:** Başarısız denemelerde görev sırasını korumak.
- **Miner uygunluğu:** Kapasitesi veya çalışma durumu uygun olmayan miner'lara gereksiz ödeme yapmamak.
- **Yerel kontrol:** Cüzdan ve işlem verilerini kullanıcının bilgisayarında tutmak.
- **Kurtarılabilir durum:** Bekleyen kanal ve işlemlere ilişkin yerel kayıtları korumak.

Malto FLOP Agent, kullanıcı adına sürekli ve denetimsiz işlem yapan bir bulut servisi değildir. İşlemler kullanıcının yerel ortamında, verilen komutlar ve parametreler doğrultusunda yürütülür.

## 2. Temel Özellikler

### 2.1. Miner keşfi

- FLOP Testnet miner bilgilerini kontrol eder.
- Miner uygunluğunu ve kapasitesini değerlendirir.
- Kullanılabilir miner'ları sıralar.
- Uygun olmayan miner'ların neden elendiğini raporlar.
- Başarısız veya aşırı yüklenmiş miner'ların tekrar seçilmesini belirli sürelerle engelleyebilir.

### 2.2. Analitik görev havuzu

- 20 farklı analitik görev içerir.
- Görevler `tasks` komutuyla görüntülenebilir.
- Görev rotasyonu cüzdan başına yerel olarak saklanır.
- Başarısız miner denemelerinde aynı görev korunur.
- Doğrulanmış oturum sonrasında sıradaki göreve geçilir.

### 2.3. Kontrollü ödeme yönetimi

- Toplam harcama bütçesi belirlenebilir.
- Oturum başına ödeme sınırı tanımlanabilir.
- Ağ ücreti çarpanı kontrol edilir.
- Başarısız oturumlar ve iade süreçleri izlenir.
- Belirsiz ödeme sonuçları yerel işlem kayıtlarıyla takip edilir.

### 2.4. Faucet yönetimi

- Faucet talepleri yürütülebilir.
- Bekleyen talepler ve nonce bilgileri korunur.
- Geçici bağlantı ve kapasite sorunları yönetilir.
- Yeniden deneme süreleri ve faucet kısıtlamaları dikkate alınır.

### 2.5. Kanal kurtarma

- Bekleyen kanallar incelenebilir.
- Kurtarma planı işlem göndermeden görüntülenebilir.
- Kullanıcı onayıyla kurtarma işlemi gönderilebilir.
- İade ve kesinleşme süreçleri takip edilebilir.

---

## 3. Sistem Mimarisi

Malto FLOP Agent yerel çalışan bir Node.js uygulamasıdır.

Temel bileşenler:

| Bileşen | Görev |
|---|---|
| `flop.mjs` | CLI giriş noktası, komut yönlendirme ve işlem akışları |
| `lib.mjs` | Yardımcı fonksiyonlar, veri işleme ve mesajlar |
| `miners.json` | Miner ve görevlerle ilişkili yerel katalog verisi |
| `test/` | Otomatik testler |
| `package.json` | Paket bilgileri ve bağımlılıklar |
| `package-lock.json` | Kesin bağımlılık sürümleri |
| `.gitignore` | Yerel ve hassas dosyaların Git dışında tutulması |

### Kullanılan teknolojiler

- Node.js
- JavaScript ES Modules
- `@flop-labs/sdk`
- Polkadot API
- Polkadot Keyring
- Polkadot Util
- Tokenizers

Uygulama, FLOP Testnet ile etkileşim için resmi SDK ve ilgili Polkadot ekosistemi kütüphanelerini kullanır.

---

## 4. Gereksinimler

Kurulumdan önce aşağıdakilerin hazır olması gerekir:

- Windows, Linux veya macOS
- Node.js 20 veya üzeri
- npm
- FLOP Testnet cüzdan dosyası
- Cüzdan parolası
- İnternet bağlantısı
- FLOP Testnet RPC erişimi

Node.js ve npm sürümlerini kontrol etmek için:

```powershell
node --version
npm --version
```

---

## 5. Kurulum

### 5.1. GitHub deposunu klonlama

```powershell
git clone https://github.com/alicinar462-tech/malto-flop-agent.git
cd malto-flop-agent
```

### 5.2. Bağımlılıkları yükleme

```powershell
npm install
```

### 5.3. Sözdizimi kontrolü

```powershell
npm run check
```

### 5.4. Otomatik testleri çalıştırma

```powershell
npm test
```

### 5.5. Sürümü kontrol etme

```powershell
node .\flop.mjs --version
```

Kurulum tamamlandığında CLI kullanıma hazırdır.

---

## 6. İlk Çalıştırma

İlk kullanımda önce cüzdan gerektirmeyen komutlarla uygulamayı tanımak önerilir.

Görev listesini görüntüle:

```powershell
node .\flop.mjs tasks
```

Miner durumlarını incele:

```powershell
node .\flop.mjs miners
```

Cüzdan bakiyesini ve işlem durumunu görüntüle:

```powershell
node .\flop.mjs status --keystore "C:\path\to\flop-wallet.json"
```

İlk aşamada `claim`, `spend` veya `recover --send` komutlarını çalıştırmak yerine salt okunur kontrollerin tamamlanması önerilir.

---

## 7. Komut Referansı

### 7.1. Yardım

```powershell
node .\flop.mjs --help
```

### 7.2. Sürüm

```powershell
node .\flop.mjs --version
```

### 7.3. Görevleri listeleme

```powershell
node .\flop.mjs tasks
```

Görev havuzundaki analitik görevleri görüntüler.

### 7.4. Miner kontrolü

```powershell
node .\flop.mjs miners
```

Oturum üst sınırıyla miner kontrolü:

```powershell
node .\flop.mjs miners --max-per-session 2
```

Bu komut miner uygunluğunu değerlendirmek için kullanılır.

### 7.5. Bakiye ve durum

```powershell
node .\flop.mjs status --keystore "C:\path\to\flop-wallet.json"
```

Cüzdan bakiyesi ve ilgili işlem durumlarını kontrol etmek için kullanılır.

### 7.6. Faucet talebi

```powershell
node .\flop.mjs claim --keystore "C:\path\to\flop-wallet.json"
```

FLOP Testnet faucet üzerinden talep oluşturur.

Faucet talebi zincir üzerinde imzalama ve işlem gönderme içerebilir. Bekleyen veya sonucu belirsiz bir talep varsa yeni bir talep oluşturmadan önce mevcut durum kontrol edilmelidir.

### 7.7. Harcama

Tek oturumluk örnek:

```powershell
node .\flop.mjs spend --keystore "C:\path\to\flop-wallet.json" --per-session 0.5 --max-per-session 1.5 --budget 1.5 --sessions 1
```

Beş oturumluk örnek:

```powershell
node .\flop.mjs spend --keystore "C:\path\to\flop-wallet.json" --per-session 0.5 --max-per-session 1.5 --budget 5 --sessions 5
```

Bu komut miner seçimi, oturum açma, görev yürütme, ödeme ve sonuç takibi süreçlerini yönetir.

### 7.8. Kurtarma planı

Önce salt okunur kurtarma planını görüntüle:

```powershell
node .\flop.mjs recover --keystore "C:\path\to\flop-wallet.json"
```

Planı inceledikten sonra gerekli kurtarma işlemini gönder:

```powershell
node .\flop.mjs recover --keystore "C:\path\to\flop-wallet.json" --send
```

`--send` zincir üzerinde işlem oluşturabilir. Bu nedenle önce kurtarma planı ve mevcut kanal durumu incelenmelidir.

---

## 8. Görev Rotasyonu

Malto FLOP Agent'ın önemli özelliklerinden biri kalıcı görev rotasyonudur.

Görev havuzu 20 analitik görevden oluşur.

### Çalışma mantığı

1. Uygulama cüzdan için kayıtlı görev imlecini okur.
2. Sıradaki görev seçilir.
3. Uygun miner belirlenir.
4. Oturum yürütülür.
5. Oturum sonucu SDK ve işlem kayıtları üzerinden değerlendirilir.
6. Oturum doğrulanırsa görev imleci ilerletilir.
7. Başarısızlık durumunda aynı görev korunur.

### Görev sürekliliği

Örnek:

| Deneme | Miner | Sonuç | Görev |
|---|---|---|---|
| 1 | Miner A | Başarısız | Görev 1 korunur |
| 2 | Miner B | Başarılı | Görev 1 tamamlanır |
| 3 | Miner C | Başarılı | Görev 2 kullanılır |
| 4 | Miner D | Başarısız | Görev 3 korunur |

Bu yaklaşım, miner değişikliği nedeniyle görev sırasının gereksiz yere ilerlemesini önler.

### Kısa veya boş yanıt koruması

Bir miner boş veya çok kısa yanıt döndürdüğünde yeni ücretli oturumların başlatılması durdurulabilir.

Bu koruma, SDK tarafından zaten kesinleştirilmiş bir ödemeyi geri alamaz. Bu nedenle işlem sonucu ve ödeme kaydı ayrıca kontrol edilmelidir.

---

## 9. Miner Keşfi ve Seçimi

Miner seçimi yalnızca listede görünmeye dayanmaz.

Uygulama, miner'ın kullanılabilirliğini ve oturum için uygunluğunu değerlendiren kontroller uygular.

Değerlendirmede kullanılan başlıca unsurlar:

- Miner'ın erişilebilir olması.
- Oturum kapasitesi.
- Minimum oturum tutarı.
- Önceki oturumların durumu.
- Miner'ın yakın geçmişteki başarısızlıkları.
- Açık veya iade bekleyen kanallar.
- Miner'ın yoğunluk durumu.

Uygun olmayan miner'lar elenebilir ve nedenleri raporlanabilir.

### Minimum escrow yönetimi

Bir miner, oturum başlatılmadan önce minimum escrow tutarının yetersiz olduğunu bildirirse:

- Bildirilen minimum tutar öğrenilir ve kaydedilir.
- Aynı oturum başka bir uygun miner ile denenir.
- Bu durum tek başına miner'ın başarısız olarak işaretlenmesine neden olmaz.
- Miner gereksiz yere cooldown listesine alınmaz.

### Bütçe nedeniyle miner bulunamaması

Bütün miner'lar yalnızca kalıcı bütçe kısıtları nedeniyle elenmişse gereksiz bekleme ve yeniden deneme döngüsü başlatılmaz.

Geçici veya farklı nedenlerle uygun miner bulunamaması durumunda mevcut yeniden deneme davranışı korunur.

### Başarısız miner'ların geçici olarak dışlanması

Belirli başarısızlık türlerinde miner veya aynı sunucudaki ilişkili miner'lar belirli süre boyunca yeniden seçilmeyebilir.

Bu mekanizma:

- Aynı hatanın tekrar tekrar yaşanmasını önlemeyi,
- Gereksiz kanal açılışlarını azaltmayı,
- Ağ ücretlerinin boşa harcanmasını önlemeyi amaçlar.

---

## 10. Ödeme ve Ücret Güvenliği

FLOP Testnet üzerinde bir oturumun maliyeti yalnızca miner'a ödenen tutardan oluşmaz.

Kanal açma, ödeme, iade ve diğer zincir işlemleri ayrıca ağ ücreti oluşturabilir.

### Bütçe parametreleri

| Parametre | İşlev |
|---|---|
| `--budget` | Toplam miner ödeme bütçesi |
| `--per-session` | Oturum başına hedef ödeme |
| `--max-per-session` | Oturum başına üst sınır |
| `--sessions` | Yürütülecek oturum sayısı |
| `--max-fee-multiplier` | Ağ ücreti çarpanı için izin verilen sınır |

### 50x ücret sınırı

Varsayılan ücret çarpanı güvenlik sınırı 50x'tir.

Bu sınırın üzerindeki ücretlerde işlem yapmak önerilmez.

Daha yüksek bir sınır açıkça `--max-fee-multiplier` ile belirtilmelidir. Ancak parametrenin kabul edilmesi, yüksek ücretli işlemin ekonomik olarak mantıklı olduğu anlamına gelmez.

### `--yes` davranışı

`--yes` seçeneği, yüksek ücret sınırlarını otomatik olarak aşmak için kullanılmaz.

### Birden fazla oturum

`--sessions 5`, beş ayrı tek oturumluk işlem anlamına gelir.

Bu işlemler:

- Farklı görevler kullanabilir.
- Ayrı kanal açılışları oluşturabilir.
- Ayrı ağ ücretleri doğurabilir.
- Başarısızlık ve iade süreçleri içerebilir.

Bu nedenle toplam bütçe planlanırken ağ ücretleri de hesaba katılmalıdır.

---

## 11. Faucet Yönetimi

Faucet işlemleri, FLOP Testnet üzerinde test bakiyesi edinmek için kullanılır.

Faucet sisteminde geçici kapasite sorunları, IP kısıtlamaları, adres bazlı limitler ve bekleyen talepler görülebilir.

Malto FLOP Agent bu tür durumlarda:

- Faucet yanıtlarını değerlendirir.
- Geçici bağlantı sorunlarını yönetir.
- Uygun olduğunda yeniden deneme yapar.
- Bekleyen nonce ve imza bilgilerini korur.
- Talebin sonucu belirsiz olduğunda yeni bir talep oluşturmadan mevcut durumu izler.

### Önemli: Belirsiz faucet sonucu

Bir talep gönderildikten sonra bağlantı kesilirse, talebin başarısız olduğu varsayılmamalıdır.

İşlem faucet tarafından kabul edilmiş olabilir.

Bu nedenle:

1. Mevcut talebin kaydı korunmalıdır.
2. Bekleyen nonce bilgisi değiştirilmemelidir.
3. Zincir ve faucet durumu kontrol edilmelidir.
4. Sonuç netleşmeden yeni bir talep oluşturulmamalıdır.

Bu yaklaşım, aynı talebin gereksiz yere tekrarlanmasını önlemeyi amaçlar.

---

## 12. Kanal Kurtarma

Kanal işlemleri ağ kesintisi, miner yanıt vermemesi veya zaman aşımı gibi durumlarda beklemede kalabilir.

Kurtarma mekanizması, mevcut kanal durumunu değerlendirerek gerekli adımları belirlemeye yardımcı olur.

### Salt okunur kurtarma

```powershell
node .\flop.mjs recover --keystore "C:\path\to\flop-wallet.json"
```

Bu komut önce mevcut durumu ve kurtarma planını incelemek için kullanılmalıdır.

### Kurtarma işlemi gönderme

```powershell
node .\flop.mjs recover --keystore "C:\path\to\flop-wallet.json" --send
```

Bu komut zincir üzerinde işlem oluşturabilir.

### Kurtarma ilkeleri

- Bekleyen kanal kayıtları korunur.
- Sonucu belirsiz işlemler silinmez.
- Zincirde bulunmayan ancak yerel kaydı olan işlemler izlenebilir.
- İade süreci kesinleşmeden yeni ödeme başlatılmamalıdır.
- RPC bağlantısının değişmesi bekleyen ödeme işlemini otomatik olarak yeniden başlatmamalıdır.

---

## 13. Yerel Veri ve Kayıt Yönetimi

Malto FLOP Agent'ın çalışma verileri varsayılan olarak kullanıcının yerel bilgisayarında tutulur.

Varsayılan dizin:

**Windows**

```text
%USERPROFILE%\.flop-operator
```

**Linux / macOS**

```text
~/.flop-operator
```

Bu dizin, işlem günlüğü ve görev rotasyonu gibi çalışma verilerini içerebilir.

### Yerel kayıtların önemi

İşlem kayıtları yalnızca geçmişi görüntülemek için kullanılmaz.

Ayrıca:

- Bekleyen işlemlerin takip edilmesi,
- Belirsiz ödeme sonuçlarının değerlendirilmesi,
- Faucet nonce sürekliliğinin korunması,
- Kanal kurtarma süreçlerinin sürdürülmesi,
- Görev imlecinin kaldığı yerden devam etmesi

için önemlidir.

### Veri koruma

`.flop-operator` dizinini veya içindeki dosyaları gelişigüzel silmeyin.

Özellikle bekleyen işlem veya kanal varsa yerel kayıtların kaybolması kurtarma sürecini zorlaştırabilir.

---

## 14. Güvenlik Modeli

Malto FLOP Agent yerel çalışacak şekilde tasarlanmıştır.

Temel güvenlik ilkeleri:

1. Cüzdan dosyası kullanıcının bilgisayarında kalır.
2. Cüzdan parolası uzak bir servise gönderilmez.
3. Ödeme ve kurtarma işlemleri açık komutlarla başlatılır.
4. Aynı cüzdan üzerinde eşzamanlı işlem yürütülmesi kilit mekanizmasıyla engellenir.
5. İşlem günlüklerinde özel anahtar veya parola tutulmamalıdır.
6. Belirsiz sonuçlarda işlem tekrarından önce mevcut kayıtlar incelenmelidir.
7. RPC değişikliği, bekleyen bir ödemeyi otomatik olarak yeniden başlatmamalıdır.

### Kullanıcı sorumluluğu

- Cüzdan dosyanızı güvenli bir yerde saklayın.
- Parolanızı kimseyle paylaşmayın.
- Komut satırı geçmişinde hassas bilgi bırakmamaya dikkat edin.
- Ücretleri ve işlem parametrelerini kontrol edin.
- Bekleyen işlemleri kontrol etmeden aynı cüzdanla yeni işlem başlatmayın.

---

## 15. RPC ve SDK Uyumluluğu

Malto FLOP Agent, FLOP Testnet ile etkileşim için `@flop-labs/sdk` paketini kullanır.

Paket bağımlılığı:

```json
"@flop-labs/sdk": "^0.18.0"
```

Kesin çözümlenen bağımlılık sürümü `package-lock.json` içinde tutulur.

### Runtime uyumluluğu

FLOP Testnet runtime sürümü değişebilir.

SDK'nın desteklemediği bir runtime sürümüyle bağlantı kurulmaya çalışılırsa uyumluluk hatası oluşabilir.

Böyle bir durumda:

1. Ücretli işlem başlatmayın.
2. Önce `status` ve `miners` gibi kontrolleri kullanın.
3. RPC bağlantısını ve runtime bilgisini değerlendirin.
4. SDK'nın ilgili runtime sürümünü desteklediğini doğrulayın.
5. Uyumluluk doğrulanmadan ödeme veya kurtarma işlemi göndermeyin.

RPC bağlantısı değiştiğinde bekleyen ödeme işlemi otomatik olarak yeniden başlatılmamalıdır.

---

## 16. Hata Yönetimi

Uygulama, farklı hata türlerini birbirinden ayırarak anlaşılır mesajlar vermeyi amaçlar.

Örnek hata kategorileri:

| Hata kategorisi | Yaklaşım |
|---|---|
| RPC erişim hatası | Bağlantıyı kontrol et ve mevcut işlemi koru |
| Runtime uyumsuzluğu | SDK uyumluluğunu doğrula |
| Faucet yoğunluğu | Bekleyen talebi ve nonce bilgisini koru |
| Miner uygun değil | Başka uygun miner değerlendir |
| Yetersiz bakiye | Yeni kanal açma ve harcama işlemini durdur |
| Yüksek ağ ücreti | Güvenlik sınırını uygula |
| Belirsiz ödeme sonucu | Mevcut işlem kaydını izle |
| Kurtarma beklemesi | Kanal durumunu ve kesinleşme sürecini takip et |

**Önemli:** Bir işlem hata mesajı döndürdüğünde, zincirde hiçbir işlem gerçekleşmediği varsayılmamalıdır. Özellikle ödeme ve faucet işlemlerinde zincir durumu ve yerel kayıtlar birlikte değerlendirilmelidir.

---

## 17. Test ve Geliştirme

Projede otomatik testler Node.js test altyapısıyla yürütülür.

### Sözdizimi kontrolü

```powershell
npm run check
```

### Tam test paketi

```powershell
npm test
```

### Test kapsamı

Testler aşağıdaki temel alanları kapsar:

- Miner sıralama ve uygunluk kontrolleri.
- Spend bütçesi ve oturum yönetimi.
- Başarısız oturum ve iade süreçleri.
- Faucet nonce ve yeniden deneme davranışı.
- RPC bağlantı kesintileri.
- Runtime uyumluluk hataları.
- Ağ ücreti güvenlik sınırları.
- Görev rotasyonu.
- İşlem günlüğü ve belirsiz sonuçların izlenmesi.
- Cüzdan kilidi ve eşzamanlı komut koruması.
- Türkçe ve İngilizce mesajlar.

Testler gerçek kullanıcı cüzdanıyla işlem yürütmek yerine simüle edilmiş bağımlılıklarla çalışacak şekilde tasarlanmıştır.

---

## 18. Sürüm Geçmişi

### 0.2.0

- Malto FLOP Agent marka kimliği oluşturuldu.
- Bağımsız GitHub deposu kullanıma hazırlandı.
- 20 görevlik analitik görev havuzu eklendi.
- Cüzdan başına kalıcı görev rotasyonu eklendi.
- Başarısız miner denemelerinde görev imlecinin korunması sağlandı.
- Boş veya çok kısa yanıt sonrasında yeni ücretli oturumların durdurulması sağlandı.
- Miner uygunluk ve kapasite kontrolleri geliştirildi.
- Ağ ücreti ve harcama güvenlik kontrolleri korundu.
- Faucet nonce sürekliliği ve belirsiz talep yönetimi geliştirildi.
- Kanal kurtarma ve işlem izleme mekanizmaları korundu.
- Türkçe ve İngilizce mesajlar düzenlendi.

---

## 19. Katkı ve Lisans

Proje bağımsız olarak geliştirilmektedir.

Hata bildirimi, öneri ve geliştirme katkıları GitHub deposu üzerinden iletilebilir:

https://github.com/alicinar462-tech/malto-flop-agent

Lisans ve kaynak kod bildirimleri için depodaki `LICENSE` dosyasını inceleyin.

Türetilen veya uyarlanan kodların lisans bildirimleri korunmalıdır.

---

**Malto FLOP Agent — FLOP Testnet üzerinde kontrollü, izlenebilir ve yerel işlem yönetimi.**