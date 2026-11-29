import SceneKit
import UIKit

/// Soft HT SoftRodClothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRodClothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKIRBlooms(on: root)
        addKIRStems(on: root)
        addKIRLeaves(on: root)
        addKIRBees(on: root)
        addKIRDew(on: root)
        addKIRGrass(on: root)
        addKIRButterfly(on: root)
        addKIRStone(on: root)
        addKIRSoil(on: root)
        addKIRCloth(on: root)
        addKIRBase(on: root)
        addKIRShadow(on: root)
        polishSoftRodClothMossCrestMaterials(on: root)
    }

    private static func addKIRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKIRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIRBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softRodClothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKIRStems(on root: SCNNode) {
        if root.childNode(withName: "htKIRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIRStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softRodClothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKIRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKIRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIRLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softRodClothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKIRBees(on root: SCNNode) {
        if root.childNode(withName: "htKIRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIRBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softRodClothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKIRDew(on root: SCNNode) {
        if root.childNode(withName: "htKIRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIRDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softRodClothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKIRGrass(on root: SCNNode) {
        if root.childNode(withName: "htKIRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIRGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softRodClothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKIRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKIRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIRButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softRodClothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKIRStone(on root: SCNNode) {
        if root.childNode(withName: "htKIRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIRStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softRodClothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKIRSoil(on root: SCNNode) {
        if root.childNode(withName: "htKIRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIRSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRodClothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKIRCloth(on root: SCNNode) {
        if root.childNode(withName: "htKIRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIRCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRodClothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKIRBase(on root: SCNNode) {
        if root.childNode(withName: "htKIRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIRBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRodClothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKIRShadow(on root: SCNNode) {
        if root.childNode(withName: "htKIRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIRShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRodClothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRodClothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
