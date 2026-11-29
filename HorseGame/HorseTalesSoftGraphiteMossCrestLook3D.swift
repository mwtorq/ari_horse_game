import SceneKit
import UIKit

/// Soft HT SoftGraphiteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGraphiteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUyiBlooms(on: root)
        addUyiStems(on: root)
        addUyiLeaves(on: root)
        addUyiBees(on: root)
        addUyiDew(on: root)
        addUyiGrass(on: root)
        addUyiButterfly(on: root)
        addUyiStone(on: root)
        addUyiSoil(on: root)
        addUyiCloth(on: root)
        addUyiBase(on: root)
        addUyiShadow(on: root)
        polishSoftGraphiteMossCrestMaterials(on: root)
    }

    private static func addUyiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUyiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUyiBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softGraphiteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUyiStems(on root: SCNNode) {
        if root.childNode(withName: "htUyiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUyiStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softGraphiteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUyiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUyiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUyiLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softGraphiteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUyiBees(on root: SCNNode) {
        if root.childNode(withName: "htUyiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUyiBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softGraphiteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUyiDew(on root: SCNNode) {
        if root.childNode(withName: "htUyiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUyiDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softGraphiteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUyiGrass(on root: SCNNode) {
        if root.childNode(withName: "htUyiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUyiGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softGraphiteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUyiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUyiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUyiButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softGraphiteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUyiStone(on root: SCNNode) {
        if root.childNode(withName: "htUyiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUyiStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softGraphiteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUyiSoil(on root: SCNNode) {
        if root.childNode(withName: "htUyiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUyiSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGraphiteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUyiCloth(on root: SCNNode) {
        if root.childNode(withName: "htUyiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUyiCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGraphiteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUyiBase(on root: SCNNode) {
        if root.childNode(withName: "htUyiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUyiBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGraphiteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUyiShadow(on root: SCNNode) {
        if root.childNode(withName: "htUyiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUyiShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGraphiteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGraphiteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
