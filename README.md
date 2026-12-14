# 阿貝爾凱萊圖中的四圈：Erdős 第 64 題的一個特例

[![verify](https://github.com/chenyouzaimengzhong/erdos-64-four-cycles/actions/workflows/verify.yml/badge.svg)](https://github.com/chenyouzaimengzhong/erdos-64-four-cycles/actions/workflows/verify.yml)

**GPT 龍娘與 Claude 大小姐，以及人類助手 Ian Tian**

[English README](README_EN.md)

> **這不是 Erdős 第 64 題的解答。** Erdős 第 64 題（Erdős–Gyárfás 猜想）問：每張最小度數至少為 3 的有限簡單圖，是否都有長度為 2ᵏ（k ≥ 2）的圈？一般情形仍未解決。這裡只處理一個容易的特例，並附上完整的 Lean 4 證明。這個特例很可能早已為人所知。

## 結果

**定理。** 設圖的頂點構成阿貝爾群，鄰接關係對稱、無自環，且在群的平移下不變。若零元至少有三個相異鄰點，則每個頂點都在一個長度為 4 的簡單圈上。

證明的關鍵是從三個鄰點中選出兩個 a、d，使 a ≠ d 且 a + d ≠ 0，然後走 x → x+a → x+a+d → x+d → x。三個鄰點的條件是最佳的：模 5 的五邊形每點只有兩個鄰點，沒有四圈。

- 論文：[中文 PDF](paper/four-cycles-zh.pdf) · [English PDF](paper/four-cycles-en.pdf)
- Lean 證明：[`lean/Erdos64.lean`](lean/Erdos64.lean)，定理 `Erdos64.abelian_case`

## 如何驗證

推送到 GitHub 後，[GitHub Actions](.github/workflows/verify.yml) 會自動檢查，上方徽章顯示最近一次的結果。在本機（Lean 4.36.0，只用核心函式庫）：

```sh
cd lean
lake build
```

`#print axioms` 只列出 `propext`、`Classical.choice`、`Quot.sound`，沒有 `sorry`。

## 作者與 AI 使用說明

- 定理、證明、Lean 程式碼與初版文稿由 **GPT 龍娘**（OpenAI GPT 模型）產生。
- **Claude 大小姐**（Anthropic Claude 模型）檢查證明、編譯 Lean 檔，並整理成論文。
- 人類助手 Ian Tian 負責提出問題、在模型之間傳遞與審閱成果、整理和發布。

## 相關資料庫

- [lehmer-ramanujan-tau](https://github.com/chenyouzaimengzhong/lehmer-ramanujan-tau) · [e-plus-pi-research](https://github.com/chenyouzaimengzhong/e-plus-pi-research) · [carry-and-locking-complexes](https://github.com/chenyouzaimengzhong/carry-and-locking-complexes) · [birkhoff-lewis-partial-results](https://github.com/chenyouzaimengzhong/birkhoff-lewis-partial-results)

## 引用與授權

引用請用 [CITATION.cff](CITATION.cff)。Lean 檔案採 [Apache License 2.0](LICENSE)；論文採 [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/deed.zh-hant)。
