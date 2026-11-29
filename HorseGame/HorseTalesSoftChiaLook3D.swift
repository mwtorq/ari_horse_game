import SceneKit
import UIKit

/// Soft HT SoftChia accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChiaLook3D {

    static func applyAll(on root: SCNNode) {
        addCiaBlooms(on: root)
        addCiaStems(on: root)
        addCiaLeaves(on: root)
        addCiaBees(on: root)
        addCiaDew(on: root)
        addCiaGrass(on: root)
        addCiaButterfly(on: root)
        addCiaStone(on: root)
        addCiaSoil(on: root)
        addCiaCloth(on: root)
        addCiaBase(on: root)
        addCiaShadow(on: root)
        polishSoftChiaMaterials(on: root)
    }

    private static func addCiaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCiaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiaBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softChiaBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCiaStems(on root: SCNNode) {
        if root.childNode(withName: "htCiaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiaStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softChiaStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCiaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCiaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiaLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softChiaLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCiaBees(on root: SCNNode) {
        if root.childNode(withName: "htCiaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiaBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softChiaBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCiaDew(on root: SCNNode) {
        if root.childNode(withName: "htCiaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiaDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softChiaDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCiaGrass(on root: SCNNode) {
        if root.childNode(withName: "htCiaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiaGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softChiaGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCiaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCiaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiaButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softChiaButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCiaStone(on root: SCNNode) {
        if root.childNode(withName: "htCiaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiaStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softChiaStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCiaSoil(on root: SCNNode) {
        if root.childNode(withName: "htCiaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiaSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChiaSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCiaCloth(on root: SCNNode) {
        if root.childNode(withName: "htCiaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiaCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChiaCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCiaBase(on root: SCNNode) {
        if root.childNode(withName: "htCiaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiaBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChiaBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCiaShadow(on root: SCNNode) {
        if root.childNode(withName: "htCiaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCiaShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softChiaShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChiaMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
