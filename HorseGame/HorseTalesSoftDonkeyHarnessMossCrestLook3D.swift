import SceneKit
import UIKit

/// Soft HT SoftDonkeyHarnessMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDonkeyHarnessMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBZDBlooms(on: root)
        addBZDStems(on: root)
        addBZDLeaves(on: root)
        addBZDBees(on: root)
        addBZDDew(on: root)
        addBZDGrass(on: root)
        addBZDButterfly(on: root)
        addBZDStone(on: root)
        addBZDSoil(on: root)
        addBZDCloth(on: root)
        addBZDBase(on: root)
        addBZDShadow(on: root)
        polishSoftDonkeyHarnessMossCrestMaterials(on: root)
    }

    private static func addBZDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBZDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZDBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softDonkeyHarnessMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZDStems(on root: SCNNode) {
        if root.childNode(withName: "htBZDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZDStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softDonkeyHarnessMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBZDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBZDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZDLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softDonkeyHarnessMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBZDBees(on root: SCNNode) {
        if root.childNode(withName: "htBZDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZDBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softDonkeyHarnessMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZDDew(on root: SCNNode) {
        if root.childNode(withName: "htBZDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZDDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softDonkeyHarnessMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBZDGrass(on root: SCNNode) {
        if root.childNode(withName: "htBZDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZDGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softDonkeyHarnessMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBZDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBZDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZDButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softDonkeyHarnessMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZDStone(on root: SCNNode) {
        if root.childNode(withName: "htBZDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZDStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softDonkeyHarnessMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBZDSoil(on root: SCNNode) {
        if root.childNode(withName: "htBZDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZDSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDonkeyHarnessMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZDCloth(on root: SCNNode) {
        if root.childNode(withName: "htBZDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZDCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDonkeyHarnessMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZDBase(on root: SCNNode) {
        if root.childNode(withName: "htBZDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZDBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDonkeyHarnessMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZDShadow(on root: SCNNode) {
        if root.childNode(withName: "htBZDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZDShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softDonkeyHarnessMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDonkeyHarnessMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
