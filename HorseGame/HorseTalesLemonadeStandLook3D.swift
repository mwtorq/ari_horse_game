import SceneKit
import UIKit

/// Soft HT LemonadeStand accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesLemonadeStandLook3D {

    static func applyAll(on root: SCNNode) {
        addLemonCounter(on: root)
        addLemonCanopy(on: root)
        addLemonPoles(on: root)
        addLemonPitcher(on: root)
        addLemonCups(on: root)
        addLemonFruit(on: root)
        addLemonSign(on: root)
        addLemonJar(on: root)
        addLemonCoin(on: root)
        addLemonStool(on: root)
        addLemonBase(on: root)
        addLemonShadow(on: root)
        polishLemonadeStandMaterials(on: root)
    }

    private static func addLemonCounter(on root: SCNNode) {
        if root.childNode(withName: "htLemonCounter", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLemonCounter"
        let p = WorldCoords3D.place(.townPlaza)
        let c = GeometryKit3D.lemonadeStandCounter()
        c.position = SCNVector3(p.x + 1.5, 0.35, p.z - 1.0)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addLemonCanopy(on root: SCNNode) {
        if root.childNode(withName: "htLemonCanopy", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLemonCanopy"
        let p = WorldCoords3D.place(.townPlaza)
        let c = GeometryKit3D.lemonadeStandCanopy()
        c.position = SCNVector3(p.x + 1.5, 1.4, p.z - 1.0)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addLemonPoles(on root: SCNNode) {
        if root.childNode(withName: "htLemonPoles", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLemonPoles"
        let p = WorldCoords3D.place(.townPlaza)
        for i in 0..<4 {
            let pole = GeometryKit3D.lemonadeStandPole(index: i)
            pole.position = SCNVector3(p.x + 0.9 + Float(i % 2) * 1.2, 0.7, p.z - 1.3 + Float(i / 2) * 0.6)
            group.addChildNode(pole)
        }
        root.addChildNode(group)
    }

    private static func addLemonPitcher(on root: SCNNode) {
        if root.childNode(withName: "htLemonPitcher", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLemonPitcher"
        let p = WorldCoords3D.place(.townPlaza)
        let p2 = GeometryKit3D.lemonadeStandPitcher()
        p2.position = SCNVector3(p.x + 1.3, 0.85, p.z - 1.0)
        group.addChildNode(p2)
        root.addChildNode(group)
    }

    private static func addLemonCups(on root: SCNNode) {
        if root.childNode(withName: "htLemonCups", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLemonCups"
        let p = WorldCoords3D.place(.townPlaza)
        for i in 0..<4 {
            let c = GeometryKit3D.lemonadeStandCup(index: i)
            c.position = SCNVector3(p.x + 1.6 + Float(i) * 0.12, 0.78, p.z - 0.9)
            group.addChildNode(c)
        }
        root.addChildNode(group)
    }

    private static func addLemonFruit(on root: SCNNode) {
        if root.childNode(withName: "htLemonFruit", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLemonFruit"
        let p = WorldCoords3D.place(.townPlaza)
        for i in 0..<5 {
            let l = GeometryKit3D.lemonadeStandLemon(index: i)
            l.position = SCNVector3(p.x + 1.1 + Float(i) * 0.1, 0.78, p.z - 1.15)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }

    private static func addLemonSign(on root: SCNNode) {
        if root.childNode(withName: "htLemonSign", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLemonSign"
        let p = WorldCoords3D.place(.townPlaza)
        let s = GeometryKit3D.lemonadeStandSign()
        s.position = SCNVector3(p.x + 1.5, 1.55, p.z - 1.0)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addLemonJar(on root: SCNNode) {
        if root.childNode(withName: "htLemonJar", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLemonJar"
        let p = WorldCoords3D.place(.townPlaza)
        let j = GeometryKit3D.lemonadeStandJar()
        j.position = SCNVector3(p.x + 1.9, 0.85, p.z - 1.1)
        group.addChildNode(j)
        root.addChildNode(group)
    }

    private static func addLemonCoin(on root: SCNNode) {
        if root.childNode(withName: "htLemonCoin", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLemonCoin"
        let p = WorldCoords3D.place(.townPlaza)
        let c = GeometryKit3D.lemonadeStandCoin()
        c.position = SCNVector3(p.x + 1.7, 0.72, p.z - 0.85)
        group.addChildNode(c)
        root.addChildNode(group)
    }

    private static func addLemonStool(on root: SCNNode) {
        if root.childNode(withName: "htLemonStool", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLemonStool"
        let p = WorldCoords3D.place(.townPlaza)
        let s = GeometryKit3D.lemonadeStandStool()
        s.position = SCNVector3(p.x + 1.5, 0, p.z - 0.4)
        group.addChildNode(s)
        root.addChildNode(group)
    }

    private static func addLemonBase(on root: SCNNode) {
        if root.childNode(withName: "htLemonBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLemonBase"
        let p = WorldCoords3D.place(.townPlaza)
        let b = GeometryKit3D.lemonadeStandBase()
        b.position = SCNVector3(p.x + 1.5, 0.02, p.z - 1.0)
        group.addChildNode(b)
        root.addChildNode(group)
    }

    private static func addLemonShadow(on root: SCNNode) {
        if root.childNode(withName: "htLemonShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLemonShadow"
        let p = WorldCoords3D.place(.townPlaza)
        let sh = GeometryKit3D.lemonadeStandShadow()
        sh.position = SCNVector3(p.x + 1.5, 0.005, p.z - 1.0)
        group.addChildNode(sh)
        root.addChildNode(group)
    }

    private static func polishLemonadeStandMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
