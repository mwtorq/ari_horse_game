import SceneKit
import UIKit

/// Soft HT SoftTieHuntBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTieHuntBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addILDBlooms(on: root)
        addILDStems(on: root)
        addILDLeaves(on: root)
        addILDBees(on: root)
        addILDDew(on: root)
        addILDGrass(on: root)
        addILDButterfly(on: root)
        addILDStone(on: root)
        addILDSoil(on: root)
        addILDCloth(on: root)
        addILDBase(on: root)
        addILDShadow(on: root)
        polishSoftTieHuntBarnMossCrestMaterials(on: root)
    }

    private static func addILDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htILDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILDBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTieHuntBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILDStems(on root: SCNNode) {
        if root.childNode(withName: "htILDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILDStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTieHuntBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addILDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htILDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILDLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTieHuntBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addILDBees(on root: SCNNode) {
        if root.childNode(withName: "htILDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILDBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTieHuntBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILDDew(on root: SCNNode) {
        if root.childNode(withName: "htILDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILDDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTieHuntBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addILDGrass(on root: SCNNode) {
        if root.childNode(withName: "htILDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILDGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTieHuntBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addILDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htILDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILDButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTieHuntBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addILDStone(on root: SCNNode) {
        if root.childNode(withName: "htILDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILDStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTieHuntBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addILDSoil(on root: SCNNode) {
        if root.childNode(withName: "htILDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILDSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTieHuntBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILDCloth(on root: SCNNode) {
        if root.childNode(withName: "htILDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILDCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTieHuntBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILDBase(on root: SCNNode) {
        if root.childNode(withName: "htILDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILDBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTieHuntBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addILDShadow(on root: SCNNode) {
        if root.childNode(withName: "htILDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htILDShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTieHuntBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTieHuntBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
