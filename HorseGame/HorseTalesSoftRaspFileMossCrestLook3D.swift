import SceneKit
import UIKit

/// Soft HT SoftRaspFileMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRaspFileMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGiaBlooms(on: root)
        addGiaStems(on: root)
        addGiaLeaves(on: root)
        addGiaBees(on: root)
        addGiaDew(on: root)
        addGiaGrass(on: root)
        addGiaButterfly(on: root)
        addGiaStone(on: root)
        addGiaSoil(on: root)
        addGiaCloth(on: root)
        addGiaBase(on: root)
        addGiaShadow(on: root)
        polishSoftRaspFileMossCrestMaterials(on: root)
    }

    private static func addGiaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGiaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGiaBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softRaspFileMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGiaStems(on root: SCNNode) {
        if root.childNode(withName: "htGiaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGiaStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softRaspFileMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGiaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGiaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGiaLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softRaspFileMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGiaBees(on root: SCNNode) {
        if root.childNode(withName: "htGiaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGiaBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softRaspFileMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGiaDew(on root: SCNNode) {
        if root.childNode(withName: "htGiaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGiaDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softRaspFileMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGiaGrass(on root: SCNNode) {
        if root.childNode(withName: "htGiaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGiaGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softRaspFileMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGiaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGiaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGiaButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softRaspFileMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGiaStone(on root: SCNNode) {
        if root.childNode(withName: "htGiaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGiaStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softRaspFileMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGiaSoil(on root: SCNNode) {
        if root.childNode(withName: "htGiaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGiaSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRaspFileMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGiaCloth(on root: SCNNode) {
        if root.childNode(withName: "htGiaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGiaCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRaspFileMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGiaBase(on root: SCNNode) {
        if root.childNode(withName: "htGiaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGiaBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRaspFileMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGiaShadow(on root: SCNNode) {
        if root.childNode(withName: "htGiaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGiaShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRaspFileMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRaspFileMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
