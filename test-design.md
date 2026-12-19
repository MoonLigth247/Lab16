# Лаб 16 — Тест дизайн (спецификацид тулгуурласан)

> Энэ загварыг тестийн код нэмэхээс **өмнө** commit хийв. Эх сурвалж: `TicketPricing.java` Javadoc.

## 1. Equivalence partitioning (EP)

| № | Анги | Муж/утга | Хүлээгдэх үр дүн |
|---|---|---|---|
| E1 | Хүчингүй доод нас | age < 0 | IllegalArgumentException |
| E2 | Багачууд | 0 <= age <= 5 | 0 |
| E3 | Хүүхэд | 6 <= age <= 17 | 5000 |
| E4 | Том хүн | 18 <= age <= 64 | 10000 |
| E5 | Ахмад | 65 <= age <= 120 | 4000 |
| E6 | Хүчингүй дээд нас | age > 120 | IllegalArgumentException |
| F1 | Энгийн өдөр | weekend = false | Нэмэгдэлгүй |
| F2 | Амралтын өдөр | weekend = true | Суурь үнэд 20% нэмнэ |
| F3 | Буруу бүлэг | groupSize < 1 | IllegalArgumentException |
| F4 | Жижиг бүлэг | 1 <= groupSize <= 9 | Хөнгөлөлтгүй |
| F5 | Том бүлэг | groupSize >= 10 | Нэмэгдлийн дараах үнийн 15%-ийг хасна |

## 2. Boundary value analysis (BVA)

| Зааг | Тестлэх утгууд | Яагаад |
|---|---|---|
| -1 / 0 | -2, -1, 0, 1 | Насны доод баталгаажуулалт |
| 5 / 6 | 4, 5, 6, 7 | Багачууд/хүүхэд |
| 17 / 18 | 16, 17, 18, 19 | Хүүхэд/том хүн |
| 64 / 65 | 63, 64, 65, 66 | Том хүн/ахмад |
| 120 / 121 | 119, 120, 121, 122 | Насны дээд баталгаажуулалт |
| 0 / 1 | -1, 0, 1, 2 | Бүлгийн доод баталгаажуулалт |
| 9 / 10 | 8, 9, 10, 11 | Бүлгийн хөнгөлөлтийн зааг |
| false / true | false, true | Weekend-ийн хоёр боломж |

## 3. Тестийн төлөвлөгөө

| ID | Дуудлага / сорил | Хүлээгдэх үр дүн | EP/BVA эх |
|---|---|---|---|
| T01 | basePrice(-2), basePrice(-1) | IllegalArgumentException | E1, -1/0 |
| T02 | basePrice(0), basePrice(1) | 0 | E2, -1/0 |
| T03 | basePrice(4), basePrice(5) | 0 | E2, 5/6 |
| T04 | basePrice(6), basePrice(7) | 5000 | E3, 5/6 |
| T05 | basePrice(16), basePrice(17) | 5000 | E3, 17/18 |
| T06 | basePrice(18), basePrice(19) | 10000 | E4, 17/18 |
| T07 | basePrice(63), basePrice(64) | 10000 | E4, 64/65 |
| T08 | basePrice(65), basePrice(66) | 4000 | E5, 64/65 |
| T09 | basePrice(119), basePrice(120) | 4000 | E5, 120/121 |
| T10 | basePrice(121), basePrice(122) | IllegalArgumentException | E6, 120/121 |
| T11 | finalPrice(30,false,1) | 10000 | F1, F4 |
| T12 | finalPrice(30,true,1) | 12000 | F2, F4 |
| T13 | finalPrice(30,false,8/9) | 10000 | F4, 9/10 |
| T14 | finalPrice(30,false,10/11) | 8500 | F5, 9/10 |
| T15 | finalPrice(30,true,9) | 12000 | F2, F4 |
| T16 | finalPrice(30,true,10) | 10200 | F2, F5; хөнгөлөлтийн дараалал |
| T17 | finalPrice(30,false,-1/0) | IllegalArgumentException | F3, 0/1 |
| T18 | finalPrice(30,false,2) | 10000 | F4, 0/1 |
| T19 | finalPrice(5,true,10) | 0 | E2, F2, F5 |
| T20 | finalPrice(6,true,10) | 5100 | E3, F2, F5 |
| T21 | finalPrice(65,true,10) | 4080 | E5, F2, F5 |
| T22 | finalPrice(120,false,1) | 4000 | E5 |
| T23 | finalPrice(121,false,1) | IllegalArgumentException | E6 |

Төлөвлөгөөний нэг мөр нь нэг logical parameterized test эсвэл exception test болж хэрэгжинэ. Parameterized test дотор олон заагийн data row оруулж болно.

## Хүлээгдэх үр дүнгийн тооцоолол

`basePrice`-ийн үнэ нь насны ангиллын утгатай таарна. `weekend=true` бол 20% нэмнэ. `groupSize>=10` бол нэмэгдлийн дараах дүнгээс 15% хасна. Бүх тооцоо Java `int`-ээр хийгдэх тул үржүүлэг, хуваах дарааллыг заавал шалгана.
