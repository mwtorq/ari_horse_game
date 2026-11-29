import SceneKit
import UIKit

/// Soft HT Carousel accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesCarouselLook3D {

    static func applyAll(on root: SCNNode) {
        addCarouselPlat(on: root)
        addCarouselPole(on: root)
        addCarouselCanopy(on: root)
        addCarouselHorses(on: root)
        addCarouselRods(on: root)
        addCarouselLights(on: root)
        addCarouselTrim(on: root)
        addCarouselSteps(on: root)
        addCarouselTicket(on: root)
        addCarouselBanner(on: root)
        addCarouselBase(on: root)
        addCarouselShadow(on: root)
        polishCarouselMaterials(on: root)
    }

    private static func addCarouselPlat(on root: SCNNode) {
        if root.childNode(withName: "htCarouselPlat", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCarouselPlat"
        let p = WorldCoords3D.place(.townPlaza)
        let plat = GeometryKit3D.carouselPlatform()
        plat.position = SCNVector3(p.x + 2.5, 0.2, p.z - 1.5)
        group.addChildNode(plat)
        root.addChildNode(group)
    }

    private static func addCarouselPole(on root: SCNNode) {
        if root.childNode(withName: "htCarouselPole", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCarouselPole"
        let p = WorldCoords3D.place(.townPlaza)
        let pole = GeometryKit3D.carouselPole()
        pole.position = SCNVector3(p.x + 2.5, 1.1, p.z - 1.5)
        group.addChildNode(pole)
        root.addChildNode(group)
    }

    private static func addCarouselCanopy(on root: SCNNode) {
        if root.childNode(withName: "htCarouselCanopy", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCarouselCanopy"
        let p = WorldCoords3D.place(.townPlaza)
        let c = GeometryKit3D.carouselCanopy()
        c.position = SCNVector3(p.x + 2.5, 2.0, p.z - 1.5)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addCarouselHorses(on root: SCNNode) {
        if root.childNode(withName: "htCarouselHorses", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCarouselHorses"
        let p = WorldCoords3D.place(.townPlaza)
        for i in 0..<6 {
            let h = GeometryKit3D.carouselHorse(index: i)
            let a = Float(i) * (.pi * 2 / 6)
            h.position = SCNVector3(p.x + 2.5 + cos(a) * 0.85, 0.55, p.z - 1.5 + sin(a) * 0.85)
            h.eulerAngles.y = a + .pi / 2
            group.addChildNode(h)
        }
        root.addChildNode(group)
    }

    private static func addCarouselRods(on root: SCNNode) {
        if root.childNode(withName: "htCarouselRods", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCarouselRods"
        let p = WorldCoords3D.place(.townPlaza)
        for i in 0..<6 {
            let r = GeometryKit3D.carouselRod(index: i)
            let a = Float(i) * (.pi * 2 / 6)
            r.position = SCNVector3(p.x + 2.5 + cos(a) * 0.85, 1.0, p.z - 1.5 + sin(a) * 0.85)
            group.addChildNode(r)
        }
        root.addChildNode(group)
    }

    private static func addCarouselLights(on root: SCNNode) {
        if root.childNode(withName: "htCarouselLights", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCarouselLights"
        let p = WorldCoords3D.place(.townPlaza)
        for i in 0..<8 {
            let l = GeometryKit3D.carouselLight(index: i)
            let a = Float(i) * (.pi * 2 / 8)
            l.position = SCNVector3(p.x + 2.5 + cos(a) * 1.1, 1.85, p.z - 1.5 + sin(a) * 1.1)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }

    private static func addCarouselTrim(on root: SCNNode) {
        if root.childNode(withName: "htCarouselTrim", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCarouselTrim"
        let p = WorldCoords3D.place(.townPlaza)
        let t = GeometryKit3D.carouselTrim()
        t.position = SCNVector3(p.x + 2.5, 0.28, p.z - 1.5)
        group.addChildNode(t)
        root.addChildNode(group)
    }

    private static func addCarouselSteps(on root: SCNNode) {
        if root.childNode(withName: "htCarouselSteps", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCarouselSteps"
        let p = WorldCoords3D.place(.townPlaza)
        let s = GeometryKit3D.carouselSteps()
        s.position = SCNVector3(p.x + 2.5, 0.08, p.z - 0.3)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addCarouselTicket(on root: SCNNode) {
        if root.childNode(withName: "htCarouselTicket", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCarouselTicket"
        let p = WorldCoords3D.place(.townPlaza)
        let t = GeometryKit3D.carouselTicket()
        t.position = SCNVector3(p.x + 4.0, 0.35, p.z - 1.5)
        group.addChildNode(t)
        root.addChildNode(group)
    }

    private static func addCarouselBanner(on root: SCNNode) {
        if root.childNode(withName: "htCarouselBanner", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCarouselBanner"
        let p = WorldCoords3D.place(.townPlaza)
        let b = GeometryKit3D.carouselBanner()
        b.position = SCNVector3(p.x + 2.5, 2.25, p.z - 1.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addCarouselBase(on root: SCNNode) {
        if root.childNode(withName: "htCarouselBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCarouselBase"
        let p = WorldCoords3D.place(.townPlaza)
        let b = GeometryKit3D.carouselBase()
        b.position = SCNVector3(p.x + 2.5, 0.02, p.z - 1.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addCarouselShadow(on root: SCNNode) {
        if root.childNode(withName: "htCarouselShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCarouselShadow"
        let p = WorldCoords3D.place(.townPlaza)
        let sh = GeometryKit3D.carouselShadow()
        sh.position = SCNVector3(p.x + 2.5, 0.005, p.z - 1.5)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishCarouselMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
