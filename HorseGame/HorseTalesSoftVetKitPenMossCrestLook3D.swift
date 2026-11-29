import SceneKit
import UIKit

/// Soft HT SoftVetKitPenMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftVetKitPenMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHMDBlooms(on: root)
        addHMDStems(on: root)
        addHMDLeaves(on: root)
        addHMDBees(on: root)
        addHMDDew(on: root)
        addHMDGrass(on: root)
        addHMDButterfly(on: root)
        addHMDStone(on: root)
        addHMDSoil(on: root)
        addHMDCloth(on: root)
        addHMDBase(on: root)
        addHMDShadow(on: root)
        polishSoftVetKitPenMossCrestMaterials(on: root)
    }

    private static func addHMDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHMDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMDBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softVetKitPenMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMDStems(on root: SCNNode) {
        if root.childNode(withName: "htHMDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMDStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softVetKitPenMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHMDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHMDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMDLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softVetKitPenMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHMDBees(on root: SCNNode) {
        if root.childNode(withName: "htHMDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMDBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softVetKitPenMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMDDew(on root: SCNNode) {
        if root.childNode(withName: "htHMDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMDDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softVetKitPenMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHMDGrass(on root: SCNNode) {
        if root.childNode(withName: "htHMDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMDGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softVetKitPenMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHMDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHMDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMDButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softVetKitPenMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHMDStone(on root: SCNNode) {
        if root.childNode(withName: "htHMDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMDStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softVetKitPenMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHMDSoil(on root: SCNNode) {
        if root.childNode(withName: "htHMDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMDSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softVetKitPenMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMDCloth(on root: SCNNode) {
        if root.childNode(withName: "htHMDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMDCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softVetKitPenMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMDBase(on root: SCNNode) {
        if root.childNode(withName: "htHMDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMDBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softVetKitPenMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHMDShadow(on root: SCNNode) {
        if root.childNode(withName: "htHMDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHMDShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softVetKitPenMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftVetKitPenMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
