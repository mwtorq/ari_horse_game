import SceneKit
import UIKit

/// Soft HT CookieJar accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesCookieJarLook3D {

    static func applyAll(on root: SCNNode) {
        addCookieBody(on: root)
        addCookieLid(on: root)
        addCookieCookies(on: root)
        addCookieCrumbs(on: root)
        addCookieLabel(on: root)
        addCookieShelf(on: root)
        addCookieChips(on: root)
        addCookiePlate(on: root)
        addCookieNapkin(on: root)
        addCookieMilk(on: root)
        addCookieBase(on: root)
        addCookieShadow(on: root)
        polishCookieJarMaterials(on: root)
    }

    private static func addCookieBody(on root: SCNNode) {
        if root.childNode(withName: "htCookieBody", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCookieBody"
        let p = WorldCoords3D.place(.house)
        let b = GeometryKit3D.cookieJarBody()
        b.position = SCNVector3(p.x - 1.0, 0.22, p.z + 0.4)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addCookieLid(on root: SCNNode) {
        if root.childNode(withName: "htCookieLid", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCookieLid"
        let p = WorldCoords3D.place(.house)
        let l = GeometryKit3D.cookieJarLid()
        l.position = SCNVector3(p.x - 1.0, 0.4, p.z + 0.4)
        group.addChildNode(l)
        root.addChildNode(group)
    }

    private static func addCookieCookies(on root: SCNNode) {
        if root.childNode(withName: "htCookieCookies", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCookieCookies"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let c = GeometryKit3D.cookieJarCookie(index: i)
            c.position = SCNVector3(p.x - 0.7 + Float(i) * 0.1, 0.1, p.z + 0.5)
            group.addChildNode(c)
        }
        root.addChildNode(group)
    }

    private static func addCookieCrumbs(on root: SCNNode) {
        if root.childNode(withName: "htCookieCrumbs", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCookieCrumbs"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let c = GeometryKit3D.cookieJarCrumb(index: i)
            c.position = SCNVector3(p.x - 0.75 + Float(i) * 0.06, 0.08, p.z + 0.35)
            group.addChildNode(c)
        }
        root.addChildNode(group)
    }

    private static func addCookieLabel(on root: SCNNode) {
        if root.childNode(withName: "htCookieLabel", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCookieLabel"
        let p = WorldCoords3D.place(.house)
        let lab = GeometryKit3D.cookieJarLabel()
        lab.position = SCNVector3(p.x - 1.0, 0.25, p.z + 0.55)
        group.addChildNode(lab)
        root.addChildNode(group)
    }

    private static func addCookieShelf(on root: SCNNode) {
        if root.childNode(withName: "htCookieShelf", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCookieShelf"
        let p = WorldCoords3D.place(.house)
        let s = GeometryKit3D.cookieJarShelf()
        s.position = SCNVector3(p.x - 1.0, 0.05, p.z + 0.4)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addCookieChips(on root: SCNNode) {
        if root.childNode(withName: "htCookieChips", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCookieChips"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let c = GeometryKit3D.cookieJarChip(index: i)
            c.position = SCNVector3(p.x - 0.65 + Float(i) * 0.05, 0.12, p.z + 0.55)
            group.addChildNode(c)
        }
        root.addChildNode(group)
    }

    private static func addCookiePlate(on root: SCNNode) {
        if root.childNode(withName: "htCookiePlate", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCookiePlate"
        let p = WorldCoords3D.place(.house)
        let p2 = GeometryKit3D.cookieJarPlate()
        p2.position = SCNVector3(p.x - 0.65, 0.08, p.z + 0.5)
        group.addChildNode(p2)
        root.addChildNode(group)
    }

    private static func addCookieNapkin(on root: SCNNode) {
        if root.childNode(withName: "htCookieNapkin", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCookieNapkin"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.cookieJarNapkin()
        n.position = SCNVector3(p.x - 0.85, 0.08, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }

    private static func addCookieMilk(on root: SCNNode) {
        if root.childNode(withName: "htCookieMilk", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCookieMilk"
        let p = WorldCoords3D.place(.house)
        let m = GeometryKit3D.cookieJarMilk()
        m.position = SCNVector3(p.x - 1.25, 0.15, p.z + 0.45)
        group.addChildNode(m)
        root.addChildNode(group)
    }

    private static func addCookieBase(on root: SCNNode) {
        if root.childNode(withName: "htCookieBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCookieBase"
        let p = WorldCoords3D.place(.house)
        let b = GeometryKit3D.cookieJarBase()
        b.position = SCNVector3(p.x - 1.0, 0.01, p.z + 0.4)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addCookieShadow(on root: SCNNode) {
        if root.childNode(withName: "htCookieShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCookieShadow"
        let p = WorldCoords3D.place(.house)
        let sh = GeometryKit3D.cookieJarShadow()
        sh.position = SCNVector3(p.x - 1.0, 0.005, p.z + 0.4)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishCookieJarMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
