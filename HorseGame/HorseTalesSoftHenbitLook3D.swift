import SceneKit
import UIKit

/// Soft HT SoftHenbit accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHenbitLook3D {

    static func applyAll(on root: SCNNode) {
        addHnbBlooms(on: root)
        addHnbStems(on: root)
        addHnbLeaves(on: root)
        addHnbBees(on: root)
        addHnbDew(on: root)
        addHnbGrass(on: root)
        addHnbButterfly(on: root)
        addHnbStone(on: root)
        addHnbSoil(on: root)
        addHnbCloth(on: root)
        addHnbBase(on: root)
        addHnbShadow(on: root)
        polishSoftHenbitMaterials(on: root)
    }

    private static func addHnbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHnbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHnbBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHenbitBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHnbStems(on root: SCNNode) {
        if root.childNode(withName: "htHnbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHnbStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHenbitStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHnbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHnbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHnbLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHenbitLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHnbBees(on root: SCNNode) {
        if root.childNode(withName: "htHnbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHnbBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHenbitBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHnbDew(on root: SCNNode) {
        if root.childNode(withName: "htHnbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHnbDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHenbitDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHnbGrass(on root: SCNNode) {
        if root.childNode(withName: "htHnbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHnbGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHenbitGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHnbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHnbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHnbButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHenbitButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHnbStone(on root: SCNNode) {
        if root.childNode(withName: "htHnbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHnbStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHenbitStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHnbSoil(on root: SCNNode) {
        if root.childNode(withName: "htHnbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHnbSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHenbitSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHnbCloth(on root: SCNNode) {
        if root.childNode(withName: "htHnbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHnbCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHenbitCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHnbBase(on root: SCNNode) {
        if root.childNode(withName: "htHnbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHnbBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHenbitBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHnbShadow(on root: SCNNode) {
        if root.childNode(withName: "htHnbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHnbShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHenbitShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHenbitMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
