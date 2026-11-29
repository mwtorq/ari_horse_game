import SceneKit
import UIKit

/// Soft HT SoftBariteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBariteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUiaBlooms(on: root)
        addUiaStems(on: root)
        addUiaLeaves(on: root)
        addUiaBees(on: root)
        addUiaDew(on: root)
        addUiaGrass(on: root)
        addUiaButterfly(on: root)
        addUiaStone(on: root)
        addUiaSoil(on: root)
        addUiaCloth(on: root)
        addUiaBase(on: root)
        addUiaShadow(on: root)
        polishSoftBariteMossCrestMaterials(on: root)
    }

    private static func addUiaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUiaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUiaBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBariteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUiaStems(on root: SCNNode) {
        if root.childNode(withName: "htUiaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUiaStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBariteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUiaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUiaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUiaLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBariteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUiaBees(on root: SCNNode) {
        if root.childNode(withName: "htUiaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUiaBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBariteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUiaDew(on root: SCNNode) {
        if root.childNode(withName: "htUiaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUiaDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBariteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUiaGrass(on root: SCNNode) {
        if root.childNode(withName: "htUiaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUiaGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBariteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUiaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUiaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUiaButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBariteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUiaStone(on root: SCNNode) {
        if root.childNode(withName: "htUiaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUiaStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBariteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUiaSoil(on root: SCNNode) {
        if root.childNode(withName: "htUiaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUiaSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBariteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUiaCloth(on root: SCNNode) {
        if root.childNode(withName: "htUiaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUiaCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBariteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUiaBase(on root: SCNNode) {
        if root.childNode(withName: "htUiaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUiaBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBariteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUiaShadow(on root: SCNNode) {
        if root.childNode(withName: "htUiaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUiaShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBariteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBariteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
