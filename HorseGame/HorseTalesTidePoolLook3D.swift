import SceneKit
import UIKit

/// Soft HT TidePool accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesTidePoolLook3D {

    static func applyAll(on root: SCNNode) {
        addTideWater(on: root)
        addTideRocks(on: root)
        addTideAnemones(on: root)
        addTideCrab(on: root)
        addTideKelp(on: root)
        addTideBubbles(on: root)
        addTideStar(on: root)
        addTideSand(on: root)
        addTideSnails(on: root)
        addTideCloth(on: root)
        addTideBase(on: root)
        addTideShadow(on: root)
        polishTidePoolMaterials(on: root)
    }

    private static func addTideWater(on root: SCNNode) {
        if root.childNode(withName: "htTideWater", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTideWater"
        let p = WorldCoords3D.place(.beach)
        let w = GeometryKit3D.tidePoolWater()
        w.position = SCNVector3(p.x + 1.2, 0.05, p.z - 0.3)
        group.addChildNode(w)
        root.addChildNode(group)
    }

    private static func addTideRocks(on root: SCNNode) {
        if root.childNode(withName: "htTideRocks", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTideRocks"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let r = GeometryKit3D.tidePoolRock(index: i)
            let a = Float(i) * 1.25
            r.position = SCNVector3(p.x + 1.2 + cos(a) * 0.35, 0.08, p.z - 0.3 + sin(a) * 0.35)
            group.addChildNode(r)
        }
        root.addChildNode(group)
    }

    private static func addTideAnemones(on root: SCNNode) {
        if root.childNode(withName: "htTideAnemones", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTideAnemones"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let a = GeometryKit3D.tidePoolAnemone(index: i)
            a.position = SCNVector3(p.x + 1.1 + Float(i) * 0.08, 0.1, p.z - 0.25)
            group.addChildNode(a)
        }
        root.addChildNode(group)
    }

    private static func addTideCrab(on root: SCNNode) {
        if root.childNode(withName: "htTideCrab", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTideCrab"
        let p = WorldCoords3D.place(.beach)
        let c = GeometryKit3D.tidePoolCrab()
        c.position = SCNVector3(p.x + 1.35, 0.1, p.z - 0.2)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addTideKelp(on root: SCNNode) {
        if root.childNode(withName: "htTideKelp", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTideKelp"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let k = GeometryKit3D.tidePoolKelp(index: i)
            k.position = SCNVector3(p.x + 1.0 + Float(i) * 0.1, 0.2, p.z - 0.4)
            group.addChildNode(k)
        }
        root.addChildNode(group)
    }

    private static func addTideBubbles(on root: SCNNode) {
        if root.childNode(withName: "htTideBubbles", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTideBubbles"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let b = GeometryKit3D.tidePoolBubble(index: i)
            b.position = SCNVector3(p.x + 1.15 + Float(i) * 0.05, 0.12 + Float(i) * 0.03, p.z - 0.3)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }

    private static func addTideStar(on root: SCNNode) {
        if root.childNode(withName: "htTideStar", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTideStar"
        let p = WorldCoords3D.place(.beach)
        let s = GeometryKit3D.tidePoolStarfish()
        s.position = SCNVector3(p.x + 1.3, 0.08, p.z - 0.4)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addTideSand(on root: SCNNode) {
        if root.childNode(withName: "htTideSand", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTideSand"
        let p = WorldCoords3D.place(.beach)
        let s = GeometryKit3D.tidePoolSand()
        s.position = SCNVector3(p.x + 1.2, 0.02, p.z - 0.3)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addTideSnails(on root: SCNNode) {
        if root.childNode(withName: "htTideSnails", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTideSnails"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let s = GeometryKit3D.tidePoolSnail(index: i)
            s.position = SCNVector3(p.x + 1.05 + Float(i) * 0.1, 0.08, p.z - 0.15)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }

    private static func addTideCloth(on root: SCNNode) {
        if root.childNode(withName: "htTideCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTideCloth"
        let p = WorldCoords3D.place(.beach)
        let c = GeometryKit3D.tidePoolCloth()
        c.position = SCNVector3(p.x + 1.4, 0.04, p.z - 0.15)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addTideBase(on root: SCNNode) {
        if root.childNode(withName: "htTideBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTideBase"
        let p = WorldCoords3D.place(.beach)
        let b = GeometryKit3D.tidePoolBase()
        b.position = SCNVector3(p.x + 1.2, 0.01, p.z - 0.3)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addTideShadow(on root: SCNNode) {
        if root.childNode(withName: "htTideShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTideShadow"
        let p = WorldCoords3D.place(.beach)
        let sh = GeometryKit3D.tidePoolShadow()
        sh.position = SCNVector3(p.x + 1.2, 0.005, p.z - 0.3)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishTidePoolMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
