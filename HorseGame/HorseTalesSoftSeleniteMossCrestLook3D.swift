import SceneKit
import UIKit

/// Soft HT SoftSeleniteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSeleniteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addSiaBlooms(on: root)
        addSiaStems(on: root)
        addSiaLeaves(on: root)
        addSiaBees(on: root)
        addSiaDew(on: root)
        addSiaGrass(on: root)
        addSiaButterfly(on: root)
        addSiaStone(on: root)
        addSiaSoil(on: root)
        addSiaCloth(on: root)
        addSiaBase(on: root)
        addSiaShadow(on: root)
        polishSoftSeleniteMossCrestMaterials(on: root)
    }

    private static func addSiaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSiaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSiaBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSeleniteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSiaStems(on root: SCNNode) {
        if root.childNode(withName: "htSiaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSiaStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSeleniteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSiaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSiaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSiaLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSeleniteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSiaBees(on root: SCNNode) {
        if root.childNode(withName: "htSiaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSiaBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSeleniteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSiaDew(on root: SCNNode) {
        if root.childNode(withName: "htSiaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSiaDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSeleniteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSiaGrass(on root: SCNNode) {
        if root.childNode(withName: "htSiaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSiaGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSeleniteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSiaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSiaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSiaButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSeleniteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSiaStone(on root: SCNNode) {
        if root.childNode(withName: "htSiaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSiaStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSeleniteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSiaSoil(on root: SCNNode) {
        if root.childNode(withName: "htSiaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSiaSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSeleniteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSiaCloth(on root: SCNNode) {
        if root.childNode(withName: "htSiaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSiaCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSeleniteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSiaBase(on root: SCNNode) {
        if root.childNode(withName: "htSiaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSiaBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSeleniteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSiaShadow(on root: SCNNode) {
        if root.childNode(withName: "htSiaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSiaShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSeleniteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSeleniteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
