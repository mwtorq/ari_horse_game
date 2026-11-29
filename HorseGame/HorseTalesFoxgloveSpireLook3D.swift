import SceneKit
import UIKit

/// Soft HT FoxgloveSpire accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesFoxgloveSpireLook3D {

    static func applyAll(on root: SCNNode) {
        addFoxSpires(on: root)
        addFoxBlooms(on: root)
        addFoxLeaves(on: root)
        addFoxBees(on: root)
        addFoxDew(on: root)
        addFoxGrass(on: root)
        addFoxButterfly(on: root)
        addFoxStone(on: root)
        addFoxSoil(on: root)
        addFoxCloth(on: root)
        addFoxBase(on: root)
        addFoxShadow(on: root)
        polishFoxgloveSpireMaterials(on: root)
    }

    private static func addFoxSpires(on root: SCNNode) {
        if root.childNode(withName: "htFoxSpires", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFoxSpires"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let s = GeometryKit3D.foxgloveSpireBody(index: i)
            s.position = SCNVector3(p.x - 0.6 + Float(i) * 0.15, 0.35, p.z + 0.9)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addFoxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFoxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFoxBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.foxgloveSpireBloom(index: i)
            b.position = SCNVector3(p.x - 0.55 + Float(i % 4) * 0.12, 0.25 + Float(i / 4) * 0.15, p.z + 0.95)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFoxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFoxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFoxLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.foxgloveSpireLeaf(index: i)
            l.position = SCNVector3(p.x - 0.65 + Float(i) * 0.12, 0.1, p.z + 0.85)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFoxBees(on root: SCNNode) {
        if root.childNode(withName: "htFoxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFoxBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.foxgloveSpireBee(index: i)
            b.position = SCNVector3(p.x - 0.5 + Float(i) * 0.12, 0.55, p.z + 1.0)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFoxDew(on root: SCNNode) {
        if root.childNode(withName: "htFoxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFoxDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let d = GeometryKit3D.foxgloveSpireDew(index: i)
            d.position = SCNVector3(p.x - 0.55 + Float(i) * 0.08, 0.4, p.z + 0.92)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFoxGrass(on root: SCNNode) {
        if root.childNode(withName: "htFoxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFoxGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let g = GeometryKit3D.foxgloveSpireGrass(index: i)
            g.position = SCNVector3(p.x - 0.7 + Float(i) * 0.1, 0.1, p.z + 0.8)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFoxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFoxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFoxButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.foxgloveSpireButterfly(index: i)
            b.position = SCNVector3(p.x - 0.4 + Float(i) * 0.2, 0.6, p.z + 1.05)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFoxStone(on root: SCNNode) {
        if root.childNode(withName: "htFoxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFoxStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let s = GeometryKit3D.foxgloveSpireStone(index: i)
            s.position = SCNVector3(p.x - 0.75 + Float(i) * 0.18, 0.05, p.z + 1.0)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addFoxSoil(on root: SCNNode) {
        if root.childNode(withName: "htFoxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFoxSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let s = GeometryKit3D.foxgloveSpireSoil()
        s.position = SCNVector3(p.x - 0.35, 0.03, p.z + 0.9)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addFoxCloth(on root: SCNNode) {
        if root.childNode(withName: "htFoxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFoxCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let c = GeometryKit3D.foxgloveSpireCloth()
        c.position = SCNVector3(p.x - 0.35, 0.04, p.z + 0.9)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addFoxBase(on root: SCNNode) {
        if root.childNode(withName: "htFoxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFoxBase"
        let p = WorldCoords3D.place(.frankGarden)
        let b = GeometryKit3D.foxgloveSpireBase()
        b.position = SCNVector3(p.x - 0.35, 0.01, p.z + 0.9)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addFoxShadow(on root: SCNNode) {
        if root.childNode(withName: "htFoxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFoxShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let sh = GeometryKit3D.foxgloveSpireShadow()
        sh.position = SCNVector3(p.x - 0.35, 0.005, p.z + 0.9)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishFoxgloveSpireMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
