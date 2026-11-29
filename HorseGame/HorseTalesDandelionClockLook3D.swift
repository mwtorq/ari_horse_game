import SceneKit
import UIKit

/// Soft HT DandelionClock accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesDandelionClockLook3D {

    static func applyAll(on root: SCNNode) {
        addDandeHead(on: root)
        addDandeStem(on: root)
        addDandeSeeds(on: root)
        addDandeYellows(on: root)
        addDandeLeaves(on: root)
        addDandePuffs(on: root)
        addDandeBee(on: root)
        addDandeGrass(on: root)
        addDandeDew(on: root)
        addDandeCloth(on: root)
        addDandeBase(on: root)
        addDandeShadow(on: root)
        polishDandelionClockMaterials(on: root)
    }

    private static func addDandeHead(on root: SCNNode) {
        if root.childNode(withName: "htDandeHead", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDandeHead"
        let p = WorldCoords3D.place(.lawn)
        let h = GeometryKit3D.dandelionClockHead()
        h.position = SCNVector3(p.x - 0.5, 0.45, p.z + 0.5)
        group.addChildNode(h)
        root.addChildNode(group)
    }

    private static func addDandeStem(on root: SCNNode) {
        if root.childNode(withName: "htDandeStem", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDandeStem"
        let p = WorldCoords3D.place(.lawn)
        let s = GeometryKit3D.dandelionClockStem()
        s.position = SCNVector3(p.x - 0.5, 0.2, p.z + 0.5)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addDandeSeeds(on root: SCNNode) {
        if root.childNode(withName: "htDandeSeeds", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDandeSeeds"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<6 {
            let s = GeometryKit3D.dandelionClockSeed(index: i)
            let a = Float(i) * 1.0
            s.position = SCNVector3(p.x - 0.5 + cos(a) * 0.15, 0.55 + Float(i) * 0.03, p.z + 0.5 + sin(a) * 0.15)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addDandeYellows(on root: SCNNode) {
        if root.childNode(withName: "htDandeYellows", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDandeYellows"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let y = GeometryKit3D.dandelionClockYellow(index: i)
            y.position = SCNVector3(p.x - 0.7 + Float(i) * 0.15, 0.2, p.z + 0.4)
            group.addChildNode(y)
        }
        root.addChildNode(group)
    }

    private static func addDandeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDandeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDandeLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let l = GeometryKit3D.dandelionClockLeaf(index: i)
            l.position = SCNVector3(p.x - 0.6 + Float(i) * 0.1, 0.06, p.z + 0.5)
            l.eulerAngles.y = Float(i) * 0.8
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }

    private static func addDandePuffs(on root: SCNNode) {
        if root.childNode(withName: "htDandePuffs", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDandePuffs"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let p2 = GeometryKit3D.dandelionClockPuff(index: i)
            p2.position = SCNVector3(p.x - 0.4 + Float(i) * 0.08, 0.5 + Float(i) * 0.05, p.z + 0.55)
            group.addChildNode(p2)
        }
        root.addChildNode(group)
    }

    private static func addDandeBee(on root: SCNNode) {
        if root.childNode(withName: "htDandeBee", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDandeBee"
        let p = WorldCoords3D.place(.lawn)
        let b = GeometryKit3D.dandelionClockBee()
        b.position = SCNVector3(p.x - 0.4, 0.35, p.z + 0.45)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addDandeGrass(on root: SCNNode) {
        if root.childNode(withName: "htDandeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDandeGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let g = GeometryKit3D.dandelionClockGrass(index: i)
            g.position = SCNVector3(p.x - 0.65 + Float(i) * 0.12, 0.1, p.z + 0.6)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }

    private static func addDandeDew(on root: SCNNode) {
        if root.childNode(withName: "htDandeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDandeDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let d = GeometryKit3D.dandelionClockDew(index: i)
            d.position = SCNVector3(p.x - 0.55 + Float(i) * 0.08, 0.25, p.z + 0.45)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }

    private static func addDandeCloth(on root: SCNNode) {
        if root.childNode(withName: "htDandeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDandeCloth"
        let p = WorldCoords3D.place(.lawn)
        let c = GeometryKit3D.dandelionClockCloth()
        c.position = SCNVector3(p.x - 0.5, 0.03, p.z + 0.5)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addDandeBase(on root: SCNNode) {
        if root.childNode(withName: "htDandeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDandeBase"
        let p = WorldCoords3D.place(.lawn)
        let b = GeometryKit3D.dandelionClockBase()
        b.position = SCNVector3(p.x - 0.5, 0.01, p.z + 0.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addDandeShadow(on root: SCNNode) {
        if root.childNode(withName: "htDandeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDandeShadow"
        let p = WorldCoords3D.place(.lawn)
        let sh = GeometryKit3D.dandelionClockShadow()
        sh.position = SCNVector3(p.x - 0.5, 0.005, p.z + 0.5)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishDandelionClockMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
