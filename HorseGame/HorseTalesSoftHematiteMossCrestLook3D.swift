import SceneKit
import UIKit

/// Soft HT SoftHematiteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHematiteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXiaBlooms(on: root)
        addXiaStems(on: root)
        addXiaLeaves(on: root)
        addXiaBees(on: root)
        addXiaDew(on: root)
        addXiaGrass(on: root)
        addXiaButterfly(on: root)
        addXiaStone(on: root)
        addXiaSoil(on: root)
        addXiaCloth(on: root)
        addXiaBase(on: root)
        addXiaShadow(on: root)
        polishSoftHematiteMossCrestMaterials(on: root)
    }

    private static func addXiaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXiaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXiaBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHematiteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXiaStems(on root: SCNNode) {
        if root.childNode(withName: "htXiaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXiaStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHematiteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXiaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXiaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXiaLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHematiteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXiaBees(on root: SCNNode) {
        if root.childNode(withName: "htXiaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXiaBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHematiteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXiaDew(on root: SCNNode) {
        if root.childNode(withName: "htXiaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXiaDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHematiteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXiaGrass(on root: SCNNode) {
        if root.childNode(withName: "htXiaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXiaGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHematiteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXiaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXiaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXiaButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHematiteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXiaStone(on root: SCNNode) {
        if root.childNode(withName: "htXiaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXiaStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHematiteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXiaSoil(on root: SCNNode) {
        if root.childNode(withName: "htXiaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXiaSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHematiteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXiaCloth(on root: SCNNode) {
        if root.childNode(withName: "htXiaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXiaCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHematiteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXiaBase(on root: SCNNode) {
        if root.childNode(withName: "htXiaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXiaBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHematiteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXiaShadow(on root: SCNNode) {
        if root.childNode(withName: "htXiaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXiaShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHematiteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHematiteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
