import SceneKit
import UIKit

/// Soft HT SoftEggCarrierMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEggCarrierMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDUDBlooms(on: root)
        addDUDStems(on: root)
        addDUDLeaves(on: root)
        addDUDBees(on: root)
        addDUDDew(on: root)
        addDUDGrass(on: root)
        addDUDButterfly(on: root)
        addDUDStone(on: root)
        addDUDSoil(on: root)
        addDUDCloth(on: root)
        addDUDBase(on: root)
        addDUDShadow(on: root)
        polishSoftEggCarrierMossCrestMaterials(on: root)
    }

    private static func addDUDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDUDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUDBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softEggCarrierMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUDStems(on root: SCNNode) {
        if root.childNode(withName: "htDUDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUDStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softEggCarrierMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDUDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDUDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUDLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softEggCarrierMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDUDBees(on root: SCNNode) {
        if root.childNode(withName: "htDUDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUDBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softEggCarrierMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUDDew(on root: SCNNode) {
        if root.childNode(withName: "htDUDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUDDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softEggCarrierMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDUDGrass(on root: SCNNode) {
        if root.childNode(withName: "htDUDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUDGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softEggCarrierMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDUDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDUDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUDButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softEggCarrierMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDUDStone(on root: SCNNode) {
        if root.childNode(withName: "htDUDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUDStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softEggCarrierMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDUDSoil(on root: SCNNode) {
        if root.childNode(withName: "htDUDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUDSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEggCarrierMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUDCloth(on root: SCNNode) {
        if root.childNode(withName: "htDUDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUDCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEggCarrierMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUDBase(on root: SCNNode) {
        if root.childNode(withName: "htDUDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUDBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEggCarrierMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDUDShadow(on root: SCNNode) {
        if root.childNode(withName: "htDUDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDUDShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEggCarrierMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEggCarrierMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
