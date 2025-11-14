//
//  ContentView.swift
//  ZeMiTemplate
//
//  Created by 川岸遥奈 on 2025/11/14.
//
import SwiftUI
import SlideKit
// レイアウトを左上寄せにするためのヘルパーView
struct LeftTopAlignedSlide<Content: View>: View {
    @ViewBuilder let content: Content

    var body: some View {
        GeometryReader { geometry in
            VStack(alignment: .leading, spacing: 35) { // 間隔を少し広げて、項目の区切りを明確に
                // スライドの内容
                content
            }
            // スライド全体に広がり、左上に配置する
            .frame(width: geometry.size.width, height: geometry.size.height, alignment: .topLeading)
            .padding(60) // 全体のパディング
        }
    }
}

// ===============================
// スライド1: タイトル
// ===============================
@Slide
struct TitleSlide {
    static var slideTitle: String = "タイトル"

    var body: some View {
        // タイトルは中央寄せのまま
        VStack(spacing: 40) {
            Text("研究テーマ: ○○○○")
                .font(.system(size: 88, weight: .bold))
                .bold()

            Spacer().frame(height: 80)

            Text("名前: [あなたの名前]")
                .font(.title)
            Text("日付: 2025/11/11")
                .font(.title)
            Text("ゼミ名: ○○ゼミ")
                .font(.title)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

// ===============================
// スライド2: 目的・背景
// ===============================
@Slide
struct PurposeSlide {
    static var slideTitle: String = "目的・背景"

    var body: some View {
        LeftTopAlignedSlide {
            Text("研究の目的・背景")
                .font(.system(size: 48, weight: .bold))
                .bold()
                .underline()

            Spacer().frame(height: 35)

            Text("• ○○の課題を解決したい")
                .font(.title)
            Text("• 先行研究では△△が不足している")
                .font(.title) 
        }
    }
}

// ===============================
// スライド3: 研究環境
// ===============================
@Slide
struct EnvironmentSlide {
    static var slideTitle: String = "研究環境・ツール"

    var body: some View {
        LeftTopAlignedSlide {
            Text("研究環境・ツール")
                .font(.system(size: 48, weight: .bold))
                .bold()
                .underline()

            Spacer().frame(height: 35)

            Text("• 端末: MacBook Pro 16インチ")
                .font(.title)
            Text("• 言語: Swift, Python")
                .font(.title)
            Text("• フレームワーク: SlideKit, SwiftUI")
                .font(.title)
            Text("• OS: macOS 14.0")
                .font(.title)
        }
    }
}

// ===============================
// スライド4: 方法
// ===============================
@Slide
struct MethodSlide {
    static var slideTitle: String = "実験・分析方法"

    var body: some View {
        LeftTopAlignedSlide {
            Text("実験・分析方法")
                .font(.system(size: 48, weight: .bold))
                .bold()
                .underline()

            Spacer().frame(height: 35)

            Text("• データ収集方法")
                .font(.title)
            Text("• 使用した手法やアルゴリズム")
                .font(.title)
            Text("• 分析の手順")
                .font(.title)
        }
    }
}

// ===============================
// スライド5: 結果・考察
// ===============================
@Slide
struct ResultSlide {
    static var slideTitle: String = "結果・考察"

    var body: some View {
        LeftTopAlignedSlide {
            Text("結果・考察")
                .font(.system(size: 48, weight: .bold))
                .bold()
                .underline()

            Spacer().frame(height: 35)

            Text("• 実験結果")
                .font(.title)
            Text("• 分析からわかったこと")
                .font(.title)
            Text("• 課題や改善点")
                .font(.title)
        }
    }
}

// ===============================
// スライド6: まとめ
// ===============================
@Slide
struct SummarySlide {
    static var slideTitle: String = "まとめ・今後の課題"

    var body: some View {
        LeftTopAlignedSlide {
            Text("まとめ・今後の課題")
                .font(.system(size: 48, weight: .bold))
                .bold()
                .underline()

            Spacer().frame(height: 35)

            Text("• 研究のまとめ")
                .font(.title)
            Text("• 今後取り組みたいこと")
                .font(.title)
        }
    }
}

// ===============================
// スライド7: スケジュール
// ===============================
@Slide
struct ScheduleSlide {
    static var slideTitle: String = "今後のスケジュール"

    var body: some View {
        LeftTopAlignedSlide {
            Text("今後のスケジュール")
                .font(.system(size: 48, weight: .bold))
                .bold()
                .underline()

            Spacer().frame(height: 35)

            Text("• 11月: データ収集・予備分析")
                .font(.title)
            Text("• 12月: 本格的なデータ分析と結果のまとめ")
                .font(.title)
            Text("• 1月: 論文ドラフト作成と発表準備")
                .font(.title)
        }
    }
}
