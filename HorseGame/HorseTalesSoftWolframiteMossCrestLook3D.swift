import SceneKit
import UIKit

/// Soft HT SoftWolframiteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWolframiteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHqiBlooms(on: root)
        addHqiStems(on: root)
        addHqiLeaves(on: root)
        addHqiBees(on: root)
        addHqiDew(on: root)
        addHqiGrass(on: root)
        addHqiButterfly(on: root)
        addHqiStone(on: root)
        addHqiSoil(on: root)
        addHqiCloth(on: root)
        addHqiBase(on: root)
        addHqiShadow(on: root)
        polishSoftWolframiteMossCrestMaterials(on: root)
    }

    private static func addHqiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHqiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHqiBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softWolframiteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHqiStems(on root: SCNNode) {
        if root.childNode(withName: "htHqiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHqiStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softWolframiteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHqiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHqiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHqiLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softWolframiteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHqiBees(on root: SCNNode) {
        if root.childNode(withName: "htHqiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHqiBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softWolframiteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHqiDew(on root: SCNNode) {
        if root.childNode(withName: "htHqiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHqiDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softWolframiteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHqiGrass(on root: SCNNode) {
        if root.childNode(withName: "htHqiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHqiGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softWolframiteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHqiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHqiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHqiButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softWolframiteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHqiStone(on root: SCNNode) {
        if root.childNode(withName: "htHqiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHqiStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softWolframiteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHqiSoil(on root: SCNNode) {
        if root.childNode(withName: "htHqiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHqiSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWolframiteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHqiCloth(on root: SCNNode) {
        if root.childNode(withName: "htHqiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHqiCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWolframiteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHqiBase(on root: SCNNode) {
        if root.childNode(withName: "htHqiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHqiBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWolframiteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHqiShadow(on root: SCNNode) {
        if root.childNode(withName: "htHqiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHqiShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWolframiteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWolframiteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
