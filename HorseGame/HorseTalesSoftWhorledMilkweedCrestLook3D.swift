import SceneKit
import UIKit

/// Soft HT SoftWhorledMilkweedCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWhorledMilkweedCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWmwBlooms(on: root)
        addWmwStems(on: root)
        addWmwLeaves(on: root)
        addWmwBees(on: root)
        addWmwDew(on: root)
        addWmwGrass(on: root)
        addWmwButterfly(on: root)
        addWmwStone(on: root)
        addWmwSoil(on: root)
        addWmwCloth(on: root)
        addWmwBase(on: root)
        addWmwShadow(on: root)
        polishSoftWhorledMilkweedCrestMaterials(on: root)
    }

    private static func addWmwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWmwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmwBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softWhorledMilkweedCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWmwStems(on root: SCNNode) {
        if root.childNode(withName: "htWmwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmwStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softWhorledMilkweedCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWmwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWmwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmwLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softWhorledMilkweedCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWmwBees(on root: SCNNode) {
        if root.childNode(withName: "htWmwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmwBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softWhorledMilkweedCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWmwDew(on root: SCNNode) {
        if root.childNode(withName: "htWmwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmwDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softWhorledMilkweedCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWmwGrass(on root: SCNNode) {
        if root.childNode(withName: "htWmwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmwGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softWhorledMilkweedCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWmwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWmwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmwButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softWhorledMilkweedCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWmwStone(on root: SCNNode) {
        if root.childNode(withName: "htWmwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmwStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softWhorledMilkweedCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWmwSoil(on root: SCNNode) {
        if root.childNode(withName: "htWmwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmwSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWhorledMilkweedCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWmwCloth(on root: SCNNode) {
        if root.childNode(withName: "htWmwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmwCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWhorledMilkweedCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWmwBase(on root: SCNNode) {
        if root.childNode(withName: "htWmwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmwBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWhorledMilkweedCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWmwShadow(on root: SCNNode) {
        if root.childNode(withName: "htWmwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWmwShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWhorledMilkweedCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWhorledMilkweedCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
