import SceneKit
import UIKit

/// Soft HT SoftBreedingPhantomMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBreedingPhantomMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGFDBlooms(on: root)
        addGFDStems(on: root)
        addGFDLeaves(on: root)
        addGFDBees(on: root)
        addGFDDew(on: root)
        addGFDGrass(on: root)
        addGFDButterfly(on: root)
        addGFDStone(on: root)
        addGFDSoil(on: root)
        addGFDCloth(on: root)
        addGFDBase(on: root)
        addGFDShadow(on: root)
        polishSoftBreedingPhantomMossCrestMaterials(on: root)
    }

    private static func addGFDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGFDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFDBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBreedingPhantomMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFDStems(on root: SCNNode) {
        if root.childNode(withName: "htGFDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFDStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBreedingPhantomMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGFDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGFDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFDLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBreedingPhantomMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGFDBees(on root: SCNNode) {
        if root.childNode(withName: "htGFDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFDBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBreedingPhantomMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFDDew(on root: SCNNode) {
        if root.childNode(withName: "htGFDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFDDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBreedingPhantomMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGFDGrass(on root: SCNNode) {
        if root.childNode(withName: "htGFDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFDGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBreedingPhantomMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGFDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGFDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFDButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBreedingPhantomMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGFDStone(on root: SCNNode) {
        if root.childNode(withName: "htGFDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFDStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBreedingPhantomMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGFDSoil(on root: SCNNode) {
        if root.childNode(withName: "htGFDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFDSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBreedingPhantomMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFDCloth(on root: SCNNode) {
        if root.childNode(withName: "htGFDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFDCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBreedingPhantomMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFDBase(on root: SCNNode) {
        if root.childNode(withName: "htGFDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFDBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBreedingPhantomMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGFDShadow(on root: SCNNode) {
        if root.childNode(withName: "htGFDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGFDShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBreedingPhantomMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBreedingPhantomMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
