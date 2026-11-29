import SceneKit
import UIKit

/// Soft HT SnapdragonSpire accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSnapdragonSpireLook3D {

    static func applyAll(on root: SCNNode) {
        addSnapBlooms(on: root)
        addSnapStems(on: root)
        addSnapLeaves(on: root)
        addSnapBees(on: root)
        addSnapDew(on: root)
        addSnapGrass(on: root)
        addSnapButterfly(on: root)
        addSnapStone(on: root)
        addSnapSoil(on: root)
        addSnapCloth(on: root)
        addSnapBase(on: root)
        addSnapShadow(on: root)
        polishSnapdragonSpireMaterials(on: root)
    }

    private static func addSnapBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSnapBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnapBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.snapdragonSpireBloom(index: i)
            b.position = SCNVector3(p.x + 0.6 + Float(i % 4) * 0.12, 0.18, p.z + 1.1 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSnapStems(on root: SCNNode) {
        if root.childNode(withName: "htSnapStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnapStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let s = GeometryKit3D.snapdragonSpireStem(index: i)
            s.position = SCNVector3(p.x + 0.6 + Float(i % 4) * 0.12, 0.08, p.z + 1.1 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addSnapLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSnapLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnapLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.snapdragonSpireLeaf(index: i)
            l.position = SCNVector3(p.x + 0.5499999999999999 + Float(i) * 0.12, 0.07, p.z + 1.05)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSnapBees(on root: SCNNode) {
        if root.childNode(withName: "htSnapBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnapBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.snapdragonSpireBee(index: i)
            b.position = SCNVector3(p.x + 0.7 + Float(i) * 0.12, 0.32, p.z + 1.2000000000000002)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSnapDew(on root: SCNNode) {
        if root.childNode(withName: "htSnapDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnapDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.snapdragonSpireDew(index: i)
            d.position = SCNVector3(p.x + 0.65 + Float(i) * 0.08, 0.16, p.z + 1.1500000000000001)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSnapGrass(on root: SCNNode) {
        if root.childNode(withName: "htSnapGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnapGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.snapdragonSpireGrass(index: i)
            g.position = SCNVector3(p.x + 0.5 + Float(i) * 0.1, 0.1, p.z + 1.0)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSnapButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSnapButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnapButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.snapdragonSpireButterfly(index: i)
            b.position = SCNVector3(p.x + 0.75 + Float(i) * 0.2, 0.38, p.z + 1.25)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSnapStone(on root: SCNNode) {
        if root.childNode(withName: "htSnapStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnapStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let s = GeometryKit3D.snapdragonSpireStone(index: i)
            s.position = SCNVector3(p.x + 0.44999999999999996 + Float(i) * 0.18, 0.05, p.z + 1.25)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addSnapSoil(on root: SCNNode) {
        if root.childNode(withName: "htSnapSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnapSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let s = GeometryKit3D.snapdragonSpireSoil()
        s.position = SCNVector3(p.x + 0.75, 0.03, p.z + 1.1500000000000001)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addSnapCloth(on root: SCNNode) {
        if root.childNode(withName: "htSnapCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnapCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let c = GeometryKit3D.snapdragonSpireCloth()
        c.position = SCNVector3(p.x + 0.75, 0.04, p.z + 1.1500000000000001)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addSnapBase(on root: SCNNode) {
        if root.childNode(withName: "htSnapBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnapBase"
        let p = WorldCoords3D.place(.frankGarden)
        let b = GeometryKit3D.snapdragonSpireBase()
        b.position = SCNVector3(p.x + 0.75, 0.01, p.z + 1.1500000000000001)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addSnapShadow(on root: SCNNode) {
        if root.childNode(withName: "htSnapShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSnapShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let sh = GeometryKit3D.snapdragonSpireShadow()
        sh.position = SCNVector3(p.x + 0.75, 0.005, p.z + 1.1500000000000001)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishSnapdragonSpireMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
