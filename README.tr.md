# Unit Test Engineer

[English](README.md)

Claude Code için birim testi skill'i. Projenizin düzenini tanır, senaryoları onayınıza sunar, testleri yazar, çalıştırır ve bulduğu hataları kanıtıyla bildirir.

## Farkı ne?

- **Beklenen sonucu koddan kopyalamaz.** İş kuralından çıkarır, belirsizse sorar.
- **Testi geçirmek için beklentiyi değiştirmez.** Hata bulursa dosya ve satırıyla bildirir.
- **Kalan testi bağımsız inceletir.** Testi yazan, kalma nedenine tek başına karar vermez.
- **Testlerin hata yakalayıp yakalamadığını ölçebilir.** Onayınızla koda küçük hatalar koyar, sonucu ölçer ve her hatayı hemen geri alır.
- **Kapsamı ölçerek artırır.** Turlarla ilerler, kazanç azalınca durur.

Üretim kodunu onaysız değiştirmez. Commit ve push yapmaz.

## Kurulum

`unit-test-engineer` klasörünü skill klasörünüze kopyalayın:

| Kapsam | Klasör |
|---|---|
| Bütün projeleriniz | `~/.claude/skills/unit-test-engineer` |
| Tek proje | `<proje>/.claude/skills/unit-test-engineer` |

PowerShell, bu reponun kök klasöründe:

```powershell
New-Item -ItemType Directory -Force "$HOME\.claude\skills" | Out-Null
Copy-Item -Recurse unit-test-engineer "$HOME\.claude\skills\"
```

macOS / Linux:

```bash
mkdir -p ~/.claude/skills
cp -r unit-test-engineer ~/.claude/skills/
```

## Kullanım

| Komut | Ne yapar | Dosya değiştirir mi? |
|---|---|---|
| `/unit-test-engineer help` | Yardımı gösterir | Hayır |
| `/unit-test-engineer status` | Test düzenini ve eksikleri gösterir | Hayır |
| `/unit-test-engineer plan <hedef>` | Senaryoları ya da kapsam planını çıkarır | Hayır |
| `/unit-test-engineer setup` | Test altyapısı yoksa önerir ve kurar | Onayınızla |
| `/unit-test-engineer <sınıf>` | Tek sınıfın testlerini yazar ve çalıştırır | Test dosyaları |
| `/unit-test-engineer coverage <proje>` | Eksik testleri turlarla tamamlar | Test dosyaları |

Doğal dille de yazabilirsiniz: "OrderService için birim test yaz".

İlk denemede `status`, ardından küçük bir sınıf için `plan` çalıştırın.

## Diller

.NET, Java / Kotlin / Spring Boot, JavaScript / TypeScript, Python, Android, iOS, Flutter, React Native, Go, Rust, C / C++, PHP, Ruby ve Delphi için yönergeler vardır. Diğer dillerde projedeki testleri ve resmî dokümanı izler.

## Kapsam betiği

[`coverage.ps1`](unit-test-engineer/scripts/coverage.ps1) Cobertura, JaCoCo, LCOV ve Go raporlarından dosya bazında satır kapsamını ve başlangıca göre farkı verir. Skill olmadan da çalışır:

```powershell
./unit-test-engineer/scripts/coverage.ps1 -Path ./TestResults -Include "*Orders.Core*"
```

PowerShell yoksa skill aynı hesabı araç raporundan yapar.

## Sınırlar

- Entegrasyon, arayüz ve yük testi yazmaz.
- Yönergeler ve betiğin çıktısı İngilizcedir; skill sizinle yazdığınız dilde konuşur.
- `coverage` birden çok agent kullanabilir; tek sınıfa göre daha çok token harcar.
- Üretilen testleri birleştirmeden önce gözden geçirin.

## Lisans

[MIT](LICENSE)
