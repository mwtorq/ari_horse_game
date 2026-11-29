import SceneKit
import UIKit

/// Soft HT SoftHoofKnifeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHoofKnifeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIiaBlooms(on: root)
        addIiaStems(on: root)
        addIiaLeaves(on: root)
        addIiaBees(on: root)
        addIiaDew(on: root)
        addIiaGrass(on: root)
        addIiaButterfly(on: root)
        addIiaStone(on: root)
        addIiaSoil(on: root)
        addIiaCloth(on: root)
        addIiaBase(on: root)
        addIiaShadow(on: root)
        polishSoftHoofKnifeMossCrestMaterials(on: root)
    }

    private static func addIiaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIiaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIiaBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softHoofKnifeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIiaStems(on root: SCNNode) {
        if root.childNode(withName: "htIiaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIiaStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softHoofKnifeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIiaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIiaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIiaLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softHoofKnifeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIiaBees(on root: SCNNode) {
        if root.childNode(withName: "htIiaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIiaBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softHoofKnifeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIiaDew(on root: SCNNode) {
        if root.childNode(withName: "htIiaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIiaDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softHoofKnifeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIiaGrass(on root: SCNNode) {
        if root.childNode(withName: "htIiaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIiaGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softHoofKnifeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIiaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIiaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIiaButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softHoofKnifeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIiaStone(on root: SCNNode) {
        if root.childNode(withName: "htIiaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIiaStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softHoofKnifeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIiaSoil(on root: SCNNode) {
        if root.childNode(withName: "htIiaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIiaSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHoofKnifeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIiaCloth(on root: SCNNode) {
        if root.childNode(withName: "htIiaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIiaCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHoofKnifeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIiaBase(on root: SCNNode) {
        if root.childNode(withName: "htIiaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIiaBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHoofKnifeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIiaShadow(on root: SCNNode) {
        if root.childNode(withName: "htIiaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIiaShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softHoofKnifeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHoofKnifeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
