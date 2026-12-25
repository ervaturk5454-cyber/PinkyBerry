# Pinky Berry

**Geliştirici:** Erva Türk  
**Ders:** Oyun Programlama · Final projesi  
**Tür:** Tek oyunculu 2D platform oyunu  
**Platform:** Bilgisayar · Klavye ve fare

![Pinky Berry ana menüsü. Pembe ormanda Pinkyberry, Oyna düğmesi, ses ayarları ve çıkış seçeneği.](docs/ana-menu.png)

## Proje hakkında

Bir sabah Pinkyberry uyandığında artık küçük, pembe bir meyve değildir. Kolları ve bacakları vardır. Kardeşleri ormanın dört bir yanına dağılmıştır. Onları bulmak için pembe ağaçların arasından yola çıkar, sonbahar ormanını ve sulak alanı geçerek kurak ormana ulaşır.

Bu oyunu Oyun Programlama dersinin final projesi olarak eğitim amacıyla geliştirdim. **Projenin ticari bir amacı yoktur.** Geliştirmeye [G2P Studios’un 2D Platformer Starter Kit](https://github.com/AdilDevStuff/2D-Platformer-Starter-Kit) projesiyle başladım. Hazır platform mekaniklerini temel alarak karakteri, dünyayı, bölüm düzenlerini ve geçiş kurallarını Pinkyberry’nin hikâyesine göre uyarladım.

Kitteki jetonları, Pinkyberry’nin kayıp kardeşlerini temsil eden pembe meyvelere dönüştürdüm. Topladığın her Berry sana bir puan kazandırıyor. Kapıya vardığında tek bir Berry bile eksikse o bölümü tekrar oynuyorsun.

## Oynanış

Ana menüde **Oyna** düğmesine bas. Giriş videosunun ardından ilk bölüm başlar. Aşağıdaki tabloda her bölüm için toplaman gereken Berry sayısını görebilirsin.

| Bölüm | Berry | Nasıl geçilir? |
| --- | ---: | --- |
| 1 · Pembe orman | 3 | Rakunun devriye yolunu izle, üzerinden atla ve üç Berry’yi toplayıp kapıya ulaş. |
| 2 · Sonbahar ormanı | 5 | Farklı yüksekliklerdeki platformlara çift zıplayarak ulaş. Kapıya gitmeden önce üstte kalan Berry’leri kontrol et. |
| 3 · Sulak alan | 8 | Tüm Berry’leri topla ve kapıyı koruyan canavarın başına üç kez zıpla. |
| 4 · Kurak orman | 18 | Dikenlerin üzerinden geç, iki canavarı da yen ve tüm Berry’lerle son kapıya ulaş. |

Dört bölümde toplam **34 Berry** var. Tuzaklara veya rakuna dokunursan bölümün başlangıç noktasına dönersin. Bir canavara hasar vermek için düşüş sırasında başına inmen gerekir. Başarılı bir vuruşta Pinkyberry yukarı seker ve canavar kısa süreliğine kırmızıya döner. Her canavar üç vuruşta yenilir.

Üçüncü ve dördüncü bölümlerde kapı, onu koruyan bütün canavarlar yenilince etkinleşir. Kapıdan eksik Berry ile geçersen tekrar videosu oynar ve puanın o bölümün başındaki değerine döner. Önceki bölümlerde kazandığın puanları korursun. Son bölümde iki canavarı yenip bütün Berry’leri topladığında başarı videosuyla oyunu tamamlarsın.

## Kontroller

| Tuş veya düğme | İşlev |
| --- | --- |
| **A** / **D** | Sola / sağa hareket et |
| **Boşluk** | Zıpla |
| **Havadayken tekrar Boşluk** | İkinci kez zıpla |
| **Oyna** | Giriş videosunu ve ardından ilk bölümü başlat |
| **Dişli simgesi** | Ses seviyesini ayarla |
| **Çıkış simgesi** | Oyunu kapat |

## Özellikler ve geliştirme süreci

### Başlangıç kitinden aldıklarım

Kitte iki örnek bölüm, karakter hareketi, zıplama ve çift zıplama seçeneği, jeton toplama, puan göstergesi, tuzaklara temas edince yeniden doğma, sahne geçişleri ve ses efektleri vardı. Bunlardan yararlandım. `AudioManager.gd`, `GameUI.gd` ve `SceneTransition.gd` dosyalarını başlangıç sürümündeki hâliyle kullandım.

### Vizeye kadar yaptığım çalışmalar

- **Karakter.** Pinkyberry’nin ilk eskizini Procreate’te çizdim. Yaprakları andıran kirpiklerle karakterin ormanla bağını göstermek istedim. Çizimimi GPT desteğiyle animasyon karelerine dönüştürdüm. Godot’ta bekleme, yürüme ve zıplama animasyonlarını bu karelerle düzenledim.
- **Çevre.** Başlangıç kitindeki zeminleri yeniden renklendirdim. Pembe çimenler, kapı ve sudaki balıklar gibi ayrıntıları ekledim. İlk iki örnek haritayı düzenleyip üçüncü bölümü oluşturdum.
- **Arayüz ve anlatı.** Jetonları pembe Berry’lere dönüştürdüm. Puan göstergesini oyunun renklerine uyarladım. After Effects’te hazırladığım animasyonu bölüm geçişine bağlayarak Pinkyberry’nin kardeşlerini neden aradığını anlattım.

### Final sürümünde yaptığım değişiklikler

- **Oyunun başlangıcı.** Ana menüye hareketli bir karakter, ses ayarı ve çıkış düğmesi ekledim. Oyna’ya basıldığında karakter ekrandan yürüyerek çıkar, hikâye videosu başlar ve ardından ilk bölüm açılır.
- **Bölüm geçişi.** Vize sürümünde oyuncu bazı Berry’leri geride bırakıp kapıdan geçebiliyordu. Finalde kapıya bir kontrol ekledim. Kapı, sahnede toplanmamış Berry kalıp kalmadığını denetliyor. Sonuca göre başarı veya tekrar videosu oynuyor.
- **Düşmanlar.** İlk bölümde oyuncunun hareketlerini zamanlamasını gerektiren bir rakun kullandım. Üçüncü bölümde canavarın üzerine zıplayarak kapıyı açma kuralını ekledim. Son bölümde aynı kapıyı farklı hızlarda hareket eden iki canavar koruyor.
- **Dördüncü bölüm.** İlk üç bölümdeki toplama ve zıplama becerilerini daha uzun bir parkurda birleştirdim. Oyuncu bazı Berry’lere ulaşmak için yüksek platformlara çıkarken aşağıdaki canavarın konumunu da takip ediyor.

## Ekran görüntüleri

![Dördüncü bölümün geliştirme görüntüsü. Kurak ormanda farklı yüksekliklerde platformlar, dikenler ve Berry’ler.](docs/orman.png)

**Dördüncü bölümün genel görünümü.** Yüksekteki Berry’ler oyuncuyu üst platformlara yönlendiriyor. Dikenlerin arasındaki alçak zeminler ikinci zıplamanın zamanlamasını önemli hâle getiriyor.

![Dördüncü bölümün çıkışında hareketli canavar, pembe Berry’ler ve yeşil kapı.](docs/son-kapi.png)

**Son kapıya yaklaşırken.** Oyuncu kapıyı görebiliyor. Geçiş için önce iki canavarı da yenmesi ve son Berry’leri toplaması gerekiyor. Bu iki görüntü dördüncü bölümün geliştirme aşamasından alınmıştır.

## Kurulum ve çalıştırma

1. Depoyu bilgisayarına klonla veya GitHub’da **Code → Download ZIP** seçeneğiyle indirip arşivi aç.
2. Standart **Godot 4.7** sürümünü aç. Proje yöneticisinden **Import / İçe Aktar** seçeneğine tıkla.
3. Klasördeki `project.godot` dosyasını seç. **Pinky Berry** projesini aç. Başlangıç sahnesi `Scenes/Menu/MainMenu.tscn` dosyasıdır.
4. Godot görselleri ve sesleri içe aktardıktan sonra **F5** ile projeyi çalıştır. Menüde **Oyna** düğmesine bas.

## Teknolojiler ve proje yapısı

Godot 4.7, GDScript ve GL Compatibility kullandım. Karakter ve düşman hareketlerini `CharacterBody2D`, etkileşimleri `Area2D`, animasyonları `AnimatedSprite2D` ve ara videoları `VideoStreamPlayer` ile yönettim.

| Konum | Görevi |
| --- | --- |
| `Scenes/Menu/MainMenu.tscn` ve `Scripts/MainMenu.gd` | Ana menü, ses ayarı ve giriş videosu |
| `Scenes/Levels/` | Dört bölümün platformları, engelleri, Berry’leri ve çıkışları |
| `Scripts/player.gd` | Hareket, çift zıplama, çarpışma ve yeniden doğma |
| `Scripts/Enemy.gd` ve `Scripts/Boss.gd` | Devriye hareketi, yukarıdan vuruş kontrolü ve kapı kilidi |
| `Scripts/Coin.gd` ve `Scripts/GameManager.gd` | Berry toplama, toplam puan ve bölüm başındaki puanın kaydı |
| `Scripts/LevelFinishDoor.gd` ve `Scripts/LevelEndVideo.gd` | Eksik Berry kontrolü, sonuç videosu ve sahne seçimi |

## Kaynaklar ve krediler

### Başlangıç projesi ve ders materyalleri

- **[2D Platformer Starter Kit](https://github.com/AdilDevStuff/2D-Platformer-Starter-Kit) — G2P Studios / Games2Play Studios.** [Godot Asset Library](https://godotengine.org/asset-library/asset/2201) üzerinden de sunulan bu projeyi başlangıç olarak kullandım. Kitle gelen kod ve sahnelerin bir kısmını korudum, bir kısmını yukarıda açıkladığım şekilde değiştirdim.
- **Copyright (c) 2022 Leon Oscar Kidando** — Başlangıç kitinin MIT lisansındaki telif ve izin bildirimini [LICENSE](LICENSE) dosyasında aynen korudum.
- **Oyun Programlama ders materyalleri.** Hareketli düşman, düşmana yukarıdan vurma ve ana menü örneklerinden yararlandım. Devriye davranışı için hareketli düşman örneğindeki `Enemy.gd` dosyasını kullandım. Videoları Godot’a aktarmak için ders kaydındaki OGV dönüştürme adımlarını izledim.

### Görseller, sesler ve yazı tipleri

| Kaynak | Oyundaki kullanımı ve lisans bilgisi |
| --- | --- |
| [Kenney](https://kenney.nl/assets) | Başlangıç kitinden gelen 2D platform karoları, nesneler ve çevre detayları. Başlangıç kitindeki `platformPack_tilesheet.PNG` dosyasını yeniden renklendirip oyuna uyarladım. Kenney’nin oyun varlıkları [CC0](https://kenney.nl/support) kapsamında sunuluyor. |
| [Gdfxr](https://github.com/timothyqiu/gdfxr) | Başlangıç kitinin [README dosyasında](https://github.com/AdilDevStuff/2D-Platformer-Starter-Kit#credits) ses efektlerinin üretildiği araç olarak belirtilen Godot eklentisi. Kitteki dört efekti kullandım. `jump.wav`, `coin_pickup.wav`, `hurt.wav` ve `level_complete.wav` dosyaları kitteki sürümle aynı. |
| [Star Choco — Khurasan](https://www.dafont.com/star-choco.font) | Kitten gelen oyun içi yazı tipi. © 2023 Khurasan. Tasarımcı kişisel ve ticari kullanıma ücretsiz izin veriyor. [Tasarımcının lisans sayfası](https://khurasanstudio.com/license/). |
| [Arista 2.0 Alternate — Zetafonts](https://www.dafont.com/arista.font) ve [Myriad Variable — Adobe Originals](https://fonts.adobe.com/fonts/myriad-variable) | Ara videolardaki başlık ve açıklama metinleri. Yazılar After Effects’te videoya işlendi. Bu iki yazı tipinin dosyaları oyunla birlikte dağıtılmıyor. |
| [Godot Engine](https://godotengine.org/license/) | Oyun motoru. MIT lisansı, telif bildirimleri ve üçüncü taraf bileşenlerinin bilgileri bağlantıda yer alıyor. |

### Çizim, animasyon ve teknik destek

- **Erva Türk** — Oyun fikri, hikâye, karakter eskizi, görsel düzenlemeler, bölüm tasarımı ve oyun içi uygulamalar. Pinkyberry’yi Procreate’te çizdim. Giriş ekranını Adobe Illustrator’da tasarladım. Ara videoları Adobe After Effects’te hazırladım.
- **OpenAI ChatGPT ve Codex** — Kendi karakter çizimimden animasyon kareleri oluştururken, dört orman arka planını, rakunu, bölüm sonu canavarını ve menü görsellerini hazırlarken yapay zekâ desteği aldım. Bu görsellerin üzerine Procreate’te ek çizimler yaptım. Bölüm geçişleri, düşman davranışları, menü kodu, video entegrasyonu ve hata ayıklama sırasında da kod desteğinden yararlandım.
- **Ders içi destek** — Fizik katmanlarını ve arka plan görsellerinin sahneye yerleştirilmesini öğrenirken sınıf arkadaşlarımdan yardım aldım.

### Telif ve kullanım

Başlangıç kitinin [MIT lisansı](LICENSE), kitle birlikte gelen kodu ve bu kod üzerinde yaptığım uyarlamaları kapsar. Kitin telif bildirimi ile izin metni, kopyalarında ve kodun önemli bir bölümünü içeren dağıtımlarda korunmalıdır. Dışarıdan alınan görseller, sesler ve yazı tipleri kendi kaynaklarında belirtilen kullanım koşullarına tabidir.
