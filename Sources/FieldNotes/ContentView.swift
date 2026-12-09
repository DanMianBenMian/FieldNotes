import SwiftUI

struct ContentView: View {
    @Environment(\.horizontalSizeClass) private var sizeClass
    @State private var course = ContentLoader.load()
    @State private var selectedChapterID: String?

    private var selectedChapter: Chapter? {
        course.chapters.first { $0.id == selectedChapterID } ?? course.chapters.first
    }

    var body: some View {
        Group {
            if sizeClass == .regular {
                NavigationSplitView {
                    ChapterList(chapters: course.chapters, selection: $selectedChapterID)
                } detail: {
                    if let chapter = selectedChapter {
                        ChapterReader(chapter: chapter, meta: course.meta)
                    } else {
                        Text("研究手册").foregroundColor(Ink.textMuted)
                    }
                }
            } else {
                NavigationStack {
                    ChapterList(chapters: course.chapters, selection: $selectedChapterID, inlineNavigation: true)
                        .navigationDestination(for: String.self) { id in
                            if let chapter = course.chapters.first(where: { $0.id == id }) {
                                ChapterReader(chapter: chapter, meta: course.meta)
                            }
                        }
                }
            }
        }
        .background(Ink.paper.ignoresSafeArea())
    }
}

// MARK: - Chapter list (editorial sidebar)

private struct ChapterList: View {
    let chapters: [Chapter]
    @Binding var selection: String?
    var inlineNavigation: Bool = false

    var body: some View {
        List(chapters, selection: $selection) { chapter in
            if inlineNavigation {
                NavigationLink(value: chapter.id) {
                    ChapterRow(chapter: chapter)
                }
            } else {
                Button {
                    selection = chapter.id
                } label: {
                    ChapterRow(chapter: chapter)
                }
                .buttonStyle(.plain)
            }
        }
        .listStyle(.plain)
        .scrollContentBackground(.hidden)
        .background(Ink.paperSoft)
        .navigationTitle("研究手册")
    }
}

private struct ChapterRow: View {
    let chapter: Chapter

    var body: some View {
        HStack(spacing: Space.lg) {
            Text(chapter.symbol)
                .font(.system(size: 22, weight: .light))
                .foregroundColor(Ink.accent)
                .frame(width: 30, alignment: .center)
            VStack(alignment: .leading, spacing: Space.xs) {
                Text(chapter.title)
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundColor(Ink.text)
                Text(chapter.subtitle)
                    .font(.system(size: 13))
                    .foregroundColor(Ink.textMuted)
                    .lineLimit(2)
            }
        }
        .padding(.vertical, Space.sm)
    }
}

// MARK: - Reader

private struct ChapterReader: View {
    let chapter: Chapter
    let meta: CourseMeta

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Space.section) {
                header
                ForEach(chapter.sections) { section in
                    SectionBlock(section: section)
                }
                footer
            }
            .padding(.horizontal, Space.xxl)
            .padding(.vertical, Space.xl)
            .frame(maxWidth: 760, alignment: .leading)
            .frame(maxWidth: .infinity, alignment: .top)
        }
        .background(Ink.paper)
        .navigationTitle(chapter.title)
        .navigationBarTitleDisplayMode(.inline)
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: Space.md) {
            Text(chapter.symbol)
                .font(.system(size: 40, weight: .light))
                .foregroundColor(Ink.accent)
            Text(chapter.title)
                .font(.system(size: 34, weight: .bold, design: .serif))
                .foregroundColor(Ink.text)
                .fixedSize(horizontal: false, vertical: true)
            Text(chapter.subtitle)
                .font(.system(size: 17))
                .foregroundColor(Ink.textMuted)
                .fixedSize(horizontal: false, vertical: true)
            Rectangle()
                .fill(Ink.accent)
                .frame(width: 44, height: 2)
                .padding(.top, Space.sm)
        }
        .padding(.top, Space.md)
    }

    private var footer: some View {
        HStack(spacing: Space.sm) {
            Image(systemName: "book.closed")
                .font(.system(size: 12))
            Text(meta.title)
                .font(.system(size: 12))
            Text("·")
            Text("v\(meta.version)")
                .font(.system(size: 12))
        }
        .foregroundColor(Ink.textMuted)
        .padding(.top, Space.xl)
    }
}

// MARK: - Section block

private struct SectionBlock: View {
    let section: Section

    var body: some View {
        VStack(alignment: .leading, spacing: Space.lg) {
            Text(section.heading)
                .font(.system(size: 22, weight: .semibold, design: .serif))
                .foregroundColor(Ink.text)
                .fixedSize(horizontal: false, vertical: true)

            Text(section.body)
                .font(.system(size: 16))
                .lineSpacing(6)
                .foregroundColor(Ink.text)
                .fixedSize(horizontal: false, vertical: true)

            if !section.bullets.isEmpty {
                VStack(alignment: .leading, spacing: Space.md) {
                    ForEach(section.bullets, id: \.self) { bullet in
                        HStack(alignment: .firstTextBaseline, spacing: Space.md) {
                            Circle()
                                .fill(Ink.accent)
                                .frame(width: 5, height: 5)
                                .padding(.top, 7)
                            Text(bullet)
                                .font(.system(size: 15))
                                .lineSpacing(4)
                                .foregroundColor(Ink.text)
                                .fixedSize(horizontal: false, vertical: true)
                        }
                    }
                }
                .padding(.leading, Space.sm)
            }

            if let callout = section.callout {
                CalloutView(callout: callout)
            }

            if let callout2 = section.callout2 {
                CalloutView(callout: callout2)
            }

            if let source = section.source, !source.isEmpty {
                HStack(alignment: .top, spacing: Space.sm) {
                    Image(systemName: "bookmark")
                        .font(.system(size: 11))
                    Text("来源  \(source)")
                        .font(.system(size: 12))
                        .lineSpacing(3)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .foregroundColor(Ink.textMuted)
                .padding(.top, Space.sm)
            }
        }
    }
}

// MARK: - Callout

private struct CalloutView: View {
    let callout: Callout

    private var tone: Color {
        switch callout.type.lowercased() {
        case "warn", "warning": return Ink.blocker
        case "hard": return Ink.hard
        case "hyp", "hypothesis": return Ink.hypothesis
        default: return Ink.accent
        }
    }

    private var label: String {
        switch callout.type.lowercased() {
        case "warn", "warning": return "注意"
        case "hard": return "硬结论"
        case "hyp", "hypothesis": return "假设"
        default: return "要点"
        }
    }

    var body: some View {
        HStack(alignment: .top, spacing: Space.md) {
            Rectangle()
                .fill(tone)
                .frame(width: 3)
            VStack(alignment: .leading, spacing: Space.xs) {
                Text(label)
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundColor(tone)
                Text(callout.text)
                    .font(.system(size: 15))
                    .lineSpacing(4)
                    .foregroundColor(Ink.text)
                    .fixedSize(horizontal: false, vertical: true)
            }
            .padding(.vertical, Space.sm)
        }
        .padding(Space.lg)
        .background(tone.opacity(0.08))
        .cornerRadius(Radius.md)
    }
}

// MARK: - Entry

@main
struct FieldNotesApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .preferredColorScheme(nil) // respect system, both themes designed
        }
    }
}
