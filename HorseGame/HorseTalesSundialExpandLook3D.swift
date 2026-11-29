import SceneKit
import UIKit

/// Soft HT sundial expand accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSundialExpandLook3D {

    static func applyAll(on root: SCNNode) {
        addDial(on: root)
        addGnomon(on: root)
        addHours(on: root)
        addPedestal(on: root)
        addRing(on: root)
        addMoss(on: root)
        addBench(on: root)
        addFlowers(on: root)
        addCompass(on: root)
        addPath(on: root)
        addBase(on: root)
        addShadow(on: root)
        polishSundialExpandMaterials(on: root)
    }

    private static func addDial(on root: SCNNode) {
        if root.childNode(withName: "htSunDial", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSunDial"
        let p = WorldCoords3D.place(.gardenPlots)
        let d = GeometryKit3D.sundialExpandDial()
        d.position = SCNVector3(p.x - 0.5, 0.9, p.z + 0.5)
        group.addChildNode(d); root.addChildNode(group)
    }

    private static func addGnomon(on root: SCNNode) {
        if root.childNode(withName: "htSunGnomon", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSunGnomon"
        let p = WorldCoords3D.place(.gardenPlots)
        let g = GeometryKit3D.sundialExpandGnomon()
        g.position = SCNVector3(p.x - 0.5, 0.95, p.z + 0.5)
        group.addChildNode(g); root.addChildNode(group)
    }

    private static func addHours(on root: SCNNode) {
        if root.childNode(withName: "htSunHours", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSunHours"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let h = GeometryKit3D.sundialExpandHour(index: i)
            let a = Float(i) * (.pi / 4)
            h.position = SCNVector3(p.x - 0.5 + cos(a) * 0.3, 0.92, p.z + 0.5 + sin(a) * 0.3)
            group.addChildNode(h)
        }
        root.addChildNode(group)
    }

    private static func addPedestal(on root: SCNNode) {
        if root.childNode(withName: "htSunPedestal", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSunPedestal"
        let p = WorldCoords3D.place(.gardenPlots)
        let ped = GeometryKit3D.sundialExpandPedestal()
        ped.position = SCNVector3(p.x - 0.5, 0, p.z + 0.5)
        group.addChildNode(ped); root.addChildNode(group)
    }

    private static func addRing(on root: SCNNode) {
        if root.childNode(withName: "htSunRing", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSunRing"
        let p = WorldCoords3D.place(.gardenPlots)
        let r = GeometryKit3D.sundialExpandRing()
        r.position = SCNVector3(p.x - 0.5, 0.9, p.z + 0.5)
        group.addChildNode(r); root.addChildNode(group)
    }

    private static func addMoss(on root: SCNNode) {
        if root.childNode(withName: "htSunMoss", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSunMoss"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let m = GeometryKit3D.sundialExpandMoss(index: i)
            m.position = SCNVector3(p.x - 0.7 + Float(i) * 0.2, 0.02, p.z + 0.3)
            group.addChildNode(m)
        }
        root.addChildNode(group)
    }

    private static func addBench(on root: SCNNode) {
        if root.childNode(withName: "htSunBench", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSunBench"
        let p = WorldCoords3D.place(.gardenPlots)
        let b = GeometryKit3D.sundialExpandBench()
        b.position = SCNVector3(p.x - 1.2, 0, p.z + 0.8)
        group.addChildNode(b); root.addChildNode(group)
    }

    private static func addFlowers(on root: SCNNode) {
        if root.childNode(withName: "htSunFlowers", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSunFlowers"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let f = GeometryKit3D.sundialExpandFlower(index: i)
            f.position = SCNVector3(p.x - 0.9 + Float(i) * 0.25, 0, p.z + 0.2)
            group.addChildNode(f)
        }
        root.addChildNode(group)
    }

    private static func addCompass(on root: SCNNode) {
        if root.childNode(withName: "htSunCompass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSunCompass"
        let p = WorldCoords3D.place(.gardenPlots)
        let c = GeometryKit3D.sundialExpandCompass()
        c.position = SCNVector3(p.x - 0.5, 0.05, p.z + 0.9)
        group.addChildNode(c); root.addChildNode(group)
    }

    private static func addPath(on root: SCNNode) {
        if root.childNode(withName: "htSunPath", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSunPath"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let s = GeometryKit3D.sundialExpandPath(index: i)
            s.position = SCNVector3(p.x - 0.8 + Float(i) * 0.4, 0, p.z + 1.1)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addBase(on root: SCNNode) {
        if root.childNode(withName: "htSunBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSunBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let b = GeometryKit3D.sundialExpandBase()
        b.position = SCNVector3(p.x - 0.5, 0, p.z + 0.5)
        group.addChildNode(b); root.addChildNode(group)
    }

    private static func addShadow(on root: SCNNode) {
        if root.childNode(withName: "htSunShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSunShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let s = GeometryKit3D.sundialExpandShadow()
        s.position = SCNVector3(p.x - 0.5, 0.01, p.z + 0.5)
        group.addChildNode(s); root.addChildNode(group)
    }

    private static func polishSundialExpandMaterials(on root: SCNNode) {
        let prefixes = ["htSun"]
        root.enumerateChildNodes { node, _ in
            guard let n = node.name, prefixes.contains(where: { n.hasPrefix($0) }) else { return }
            node.geometry?.materials.forEach { mat in
                mat.lightingModel = .physicallyBased
                if mat.roughness.contents == nil { mat.roughness.contents = 0.75 }
                mat.metalness.contents = 0.15
            }
        }
    }
}
