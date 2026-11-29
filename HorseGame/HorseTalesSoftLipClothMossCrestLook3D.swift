import SceneKit
import UIKit

/// Soft HT SoftLipClothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLipClothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKLDBlooms(on: root)
        addKLDStems(on: root)
        addKLDLeaves(on: root)
        addKLDBees(on: root)
        addKLDDew(on: root)
        addKLDGrass(on: root)
        addKLDButterfly(on: root)
        addKLDStone(on: root)
        addKLDSoil(on: root)
        addKLDCloth(on: root)
        addKLDBase(on: root)
        addKLDShadow(on: root)
        polishSoftLipClothMossCrestMaterials(on: root)
    }

    private static func addKLDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKLDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLDBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softLipClothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLDStems(on root: SCNNode) {
        if root.childNode(withName: "htKLDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLDStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softLipClothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKLDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKLDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLDLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softLipClothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKLDBees(on root: SCNNode) {
        if root.childNode(withName: "htKLDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLDBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softLipClothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLDDew(on root: SCNNode) {
        if root.childNode(withName: "htKLDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLDDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softLipClothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKLDGrass(on root: SCNNode) {
        if root.childNode(withName: "htKLDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLDGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softLipClothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKLDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKLDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLDButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softLipClothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLDStone(on root: SCNNode) {
        if root.childNode(withName: "htKLDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLDStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softLipClothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKLDSoil(on root: SCNNode) {
        if root.childNode(withName: "htKLDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLDSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLipClothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLDCloth(on root: SCNNode) {
        if root.childNode(withName: "htKLDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLDCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLipClothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLDBase(on root: SCNNode) {
        if root.childNode(withName: "htKLDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLDBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLipClothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLDShadow(on root: SCNNode) {
        if root.childNode(withName: "htKLDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLDShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLipClothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLipClothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
