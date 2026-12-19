# Лаб 16 — Эцсийн нэгтгэсэн даалгавар

**Хичээл:** F.CSA313 — Программ хангамжийн чанарын баталгаа ба тест (2026)  
**GitHub хэрэглэгч:** MoonLigth247  
**Төсөл:** `TicketPricing` — кино тасалбарын нас, weekend, groupSize дээр суурилсан үнийн логик.

> Илгээхээсээ өмнө оюутан өөрийн овог нэр, оюутны код, `results/versions.txt`-д
> бүртгэгдсэн локал Java/Maven хувилбараа нэмж бөглөнө. Эдгээр хувийн мэдээллийг
> GitHub профайлтай адилтган таамаглаагүй.

## 1. Test design (EP + BVA)

Бөглөсөн загвар: [test-design.md](test-design.md).
Насыг зургаан equivalent partition-д хуваасан.
Заагууд: `-1/0`, `5/6`, `17/18`, `64/65`, `120/121`,
`groupSize 0/1`, `9/10`, `weekend false/true`.
Хүлээгдэх үр дүнг эх кодын Javadoc спецификациас тооцсон.

**Тест-эхэлж урсгал:** `9871e56` дизайн commit → `32e3334` JUnit тест commit →
GitHub Actions [улаан CI](https://github.com/MoonLigth247/Lab16/actions/runs/50535084741)
(45 tests, 7 failures) → гурван тусдаа засварын commit →
[ногоон CI](https://github.com/MoonLigth247/Lab16/actions/runs/50535109693).

Анхны найман регрессийн тестийг устгаагүй; шинэ `TicketPricingBoundaryTest` нэмсэн.

## 2. Олдсон нуугдсан алдаанууд

| № | Кодын байрлал | Спецификаци | Илрүүлсэн тест, бодит red CI алдаа | Төрөл | Зассан commit |
|---|---|---|---|---|---|
| 1 | `TicketPricing.java:36` — `age <= 6` | 6–17 нас 5000; 0–5 нас 0 | `basePriceAtBoundaries`: `expected: <5000> but was: <0>` | 5/6 off-by-one | `e528a58` |
| 2 | `TicketPricing.java:42` — `age > 65` | 65–120 нас 4000 | `basePriceAtBoundaries`: `expected: <4000> but was: <10000>` | 64/65 off-by-one | `8441b66` |
| 3 | `TicketPricing.java:55` — `price / 20` | Weekend үед суурь үнэд 20% нэмэх | `finalPriceMatchesSpecification`: `expected: <12000> but was: <10500>` | Буруу тогтмол/буруу хувь | `9d0a93d` |

Нэг алдаа олон тестийг унагаж болно; долоон failing case нь гурван өөр кодын
байрлал дахь алдааг илрүүлсэн. Эх сурвалж:
[red CI workflow](https://github.com/MoonLigth247/Lab16/actions/runs/50535084741),
[red CI log extract](results/mvn-test-red.txt).
Бүх засвар тусдаа, зөвхөн `src/main/`-ийг өөрчилсөн commit-уудтай.

## 3. PIT mutation testing

| Үе | Generated | Killed | Score | Бодит нотолгоо |
|---|---:|---:|---:|---|
| PR #2 эхлэхэд | 31 | 31 | **100%** | [PIT baseline CI](https://github.com/MoonLigth247/Lab16/actions/runs/50535209363), [pit-before.txt](results/pit-before.txt) |\n| PR #2 дахин шалгахад | 31 | 31 | **100%** | [PIT follow-up CI](https://github.com/MoonLigth247/Lab16/actions/runs/50535262650), [pit-after.txt](results/pit-after.txt) |

`PIT` STRONGER mutators-тай ажилласан; `SURVIVED 0`, `NO_COVERAGE 0`.
Багшийн зааврын тусгай нөхцөлийн дагуу 100% болсон үед нэмэлт тестээр
хоёр амьд мутант устгах боломжгүй: амьд мутант үлдээгүй.
Учир нь насны хоёр талын зааг, invalid аргумент, weekend-ийн яг 20%,
бүлгийн 9/10 зааг болон хосолсон тооцоог `@ParameterizedTest` шалгаж байна.
Дахин шалгах ажиллагааны үр дүн [pit-after.txt](results/pit-after.txt)
файлд бүртгэгдэнэ.

## 4. CI, Git workflow, review

- CI: `.github/workflows/ci.yml` — `mvn -B verify` (Checkstyle, JUnit, JaCoCo >= 80%).
- PIT: `.github/workflows/pit.yml` — GitHub Actions дахь бодит mutation analysis.
- PR #1: [spec-first tests and fixes](https://github.com/MoonLigth247/Lab16/pull/1) — merged; улаан → ногоон түүхтэй.
- PR #1 дээр `review-checklist.md`-ийн correctness/tests/design чиглэлтэй
  холбоотой 2 inline self-review comment бичсэн.
- `scripts/capture-results.sh` — орон нутгийн үр дүнг `tee`-ээр хадгалах скрипт.
- Branch protection болон direct-push rejection-ийг GitHub Settings дээр тусад нь
  баталгаажуулах шаардлагатай; одоогоор бүртгэгдсэн нотолгоо байхгүй.

## 5. Дүгнэлт

1. EP аргаар насны хүчингүй болон хүчинтэй бүх мужийг зургаан ангид хувааж шалгах төлөвлөгөө боловсруулав.
2. BVA аргаар 5/6 болон 64/65 заагийг тестэлснээр хоёр off-by-one алдааг илрүүлэв.
3. Weekend нэмэгдлийг яг тэнцүү утгаар assert хийснээр 20%-ийн оронд 5% бодож байсан гурав дахь алдааг оллоо.
4. Эхлэлийн найман ногоон тест зааг утгуудыг сонгоогүй учраас эдгээр алдааг олж чадаагүй.
5. Тэр найман тест өндөр line coverage өгсөн нь бүх логик зөв гэсэн баталгаа биш юм.
6. JaCoCo кодын мөр ажилласан эсэхийг хэмждэг бол PIT тестүүд кодын зориудын өөрчлөлтийг илрүүлж байгаа эсэхийг хэмждэг.
7. PR #1-ийн параметртэй BVA тестүүдийн дараа PIT 31 мутантаас 31-ийг устгаж, 100% mutation score хэмжигдэв.
8. Шинэ тест эхэлж улаан CI үүссэн, харин зөвхөн production кодод хийсэн засваруудын дараа CI ногоон болсон нь регрессийн хамгаалалт өгч байна.
9. PR, code review, CI-ийн түүхийг тусад нь хадгалах нь бодит багийн программ хангамжийн чанарын хяналтад хэрэгтэй.

## 6. Ажиллуулах

```bash
mvn -B clean verify
mvn -B test-compile org.pitest:pitest-maven:mutationCoverage
bash scripts/capture-results.sh
```

**Баримтын бүрэн байдал:** GitHub Actions-ийн нотолгооны файлуудыг локал
`tee` ажиллуулсан мэтээр тэмдэглээгүй. Оюутны локал хувилбар, анхны PIT/JaCoCo,
direct-push rejected лог зэрэг байхгүй нотолгоог зохиож нэмээгүй.
