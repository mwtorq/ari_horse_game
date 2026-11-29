import SceneKit
import UIKit

/// Soft HT SoftSpongeBlockMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpongeBlockMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBCDBlooms(on: root)
        addBCDStems(on: root)
        addBCDLeaves(on: root)
        addBCDBees(on: root)
        addBCDDew(on: root)
        addBCDGrass(on: root)
        addBCDButterfly(on: root)
        addBCDStone(on: root)
        addBCDSoil(on: root)
        addBCDCloth(on: root)
        addBCDBase(on: root)
        addBCDShadow(on: root)
        polishSoftSpongeBlockMossCrestMaterials(on: root)
    }

    private static func addBCDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBCDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCDBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpongeBlockMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCDStems(on root: SCNNode) {
        if root.childNode(withName: "htBCDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCDStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpongeBlockMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBCDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBCDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCDLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpongeBlockMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBCDBees(on root: SCNNode) {
        if root.childNode(withName: "htBCDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCDBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpongeBlockMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCDDew(on root: SCNNode) {
        if root.childNode(withName: "htBCDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCDDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpongeBlockMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBCDGrass(on root: SCNNode) {
        if root.childNode(withName: "htBCDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCDGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpongeBlockMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBCDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBCDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCDButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpongeBlockMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCDStone(on root: SCNNode) {
        if root.childNode(withName: "htBCDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCDStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpongeBlockMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBCDSoil(on root: SCNNode) {
        if root.childNode(withName: "htBCDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCDSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpongeBlockMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCDCloth(on root: SCNNode) {
        if root.childNode(withName: "htBCDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCDCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpongeBlockMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCDBase(on root: SCNNode) {
        if root.childNode(withName: "htBCDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCDBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpongeBlockMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCDShadow(on root: SCNNode) {
        if root.childNode(withName: "htBCDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCDShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpongeBlockMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpongeBlockMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
