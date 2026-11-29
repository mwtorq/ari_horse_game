import SceneKit
import UIKit

/// Soft HT SoftDielectricGreaseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDielectricGreaseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCSWBlooms(on: root)
        addCSWStems(on: root)
        addCSWLeaves(on: root)
        addCSWBees(on: root)
        addCSWDew(on: root)
        addCSWGrass(on: root)
        addCSWButterfly(on: root)
        addCSWStone(on: root)
        addCSWSoil(on: root)
        addCSWCloth(on: root)
        addCSWBase(on: root)
        addCSWShadow(on: root)
        polishSoftDielectricGreaseMossCrestMaterials(on: root)
    }

    private static func addCSWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCSWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSWBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softDielectricGreaseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSWStems(on root: SCNNode) {
        if root.childNode(withName: "htCSWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSWStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softDielectricGreaseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCSWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCSWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSWLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softDielectricGreaseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCSWBees(on root: SCNNode) {
        if root.childNode(withName: "htCSWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSWBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softDielectricGreaseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSWDew(on root: SCNNode) {
        if root.childNode(withName: "htCSWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSWDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softDielectricGreaseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCSWGrass(on root: SCNNode) {
        if root.childNode(withName: "htCSWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSWGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softDielectricGreaseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCSWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCSWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSWButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softDielectricGreaseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCSWStone(on root: SCNNode) {
        if root.childNode(withName: "htCSWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSWStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softDielectricGreaseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCSWSoil(on root: SCNNode) {
        if root.childNode(withName: "htCSWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSWSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDielectricGreaseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSWCloth(on root: SCNNode) {
        if root.childNode(withName: "htCSWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSWCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDielectricGreaseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSWBase(on root: SCNNode) {
        if root.childNode(withName: "htCSWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSWBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDielectricGreaseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCSWShadow(on root: SCNNode) {
        if root.childNode(withName: "htCSWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCSWShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDielectricGreaseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDielectricGreaseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
