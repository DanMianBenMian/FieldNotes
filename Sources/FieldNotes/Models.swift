import Foundation

struct Callout: Codable {
    let type: String
    let text: String
}

struct Section: Codable, Identifiable {
    let id: UUID
    let heading: String
    let body: String
    let bullets: [String]
    let callout: Callout?
    let callout2: Callout?
    let source: String?

    enum CodingKeys: String, CodingKey {
        case heading, body, bullets, callout, callout2, source
    }

    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        id = UUID()
        heading = try c.decode(String.self, forKey: .heading)
        body = try c.decode(String.self, forKey: .body)
        bullets = try c.decodeIfPresent([String].self, forKey: .bullets) ?? []
        callout = try c.decodeIfPresent(Callout.self, forKey: .callout)
        callout2 = try c.decodeIfPresent(Callout.self, forKey: .callout2)
        source = try c.decodeIfPresent(String.self, forKey: .source)
    }
}

struct Chapter: Codable, Identifiable {
    let id: String
    let title: String
    let subtitle: String
    let symbol: String
    let sections: [Section]
}

struct CourseMeta: Codable {
    let title: String
    let subtitle: String
    let version: String
    let generated: String
}

struct Course: Codable {
    let meta: CourseMeta
    let chapters: [Chapter]
}

enum ContentLoader {
    static func load() -> Course {
        guard let url = Bundle.main.url(forResource: "content", withExtension: "json"),
              let data = try? Data(contentsOf: url),
              let course = try? JSONDecoder().decode(Course.self, from: data) else {
            return Course(meta: CourseMeta(title: "研究手册", subtitle: "内容加载失败", version: "—", generated: "—"),
                          chapters: [])
        }
        return course
    }
}
