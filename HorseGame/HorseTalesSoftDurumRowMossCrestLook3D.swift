import SceneKit
import UIKit

/// Soft HT SoftDurumRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDurumRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAEMBlooms(on: root)
        addAEMStems(on: root)
        addAEMLeaves(on: root)
        addAEMBees(on: root)
        addAEMDew(on: root)
        addAEMGrass(on: root)
        addAEMButterfly(on: root)
        addAEMStone(on: root)
        addAEMSoil(on: root)
        addAEMCloth(on: root)
        addAEMBase(on: root)
        addAEMShadow(on: root)
        polishSoftDurumRowMossCrestMaterials(on: root)
    }

    private static func addAEMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAEMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEMBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softDurumRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAEMStems(on root: SCNNode) {
        if root.childNode(withName: "htAEMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEMStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softDurumRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAEMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAEMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEMLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softDurumRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAEMBees(on root: SCNNode) {
        if root.childNode(withName: "htAEMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEMBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softDurumRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAEMDew(on root: SCNNode) {
        if root.childNode(withName: "htAEMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEMDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softDurumRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAEMGrass(on root: SCNNode) {
        if root.childNode(withName: "htAEMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEMGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softDurumRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAEMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAEMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEMButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softDurumRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAEMStone(on root: SCNNode) {
        if root.childNode(withName: "htAEMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEMStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softDurumRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAEMSoil(on root: SCNNode) {
        if root.childNode(withName: "htAEMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEMSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDurumRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAEMCloth(on root: SCNNode) {
        if root.childNode(withName: "htAEMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEMCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDurumRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAEMBase(on root: SCNNode) {
        if root.childNode(withName: "htAEMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEMBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDurumRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAEMShadow(on root: SCNNode) {
        if root.childNode(withName: "htAEMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAEMShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDurumRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDurumRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
