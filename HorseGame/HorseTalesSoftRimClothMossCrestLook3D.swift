import SceneKit
import UIKit

/// Soft HT SoftRimClothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRimClothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKHLBlooms(on: root)
        addKHLStems(on: root)
        addKHLLeaves(on: root)
        addKHLBees(on: root)
        addKHLDew(on: root)
        addKHLGrass(on: root)
        addKHLButterfly(on: root)
        addKHLStone(on: root)
        addKHLSoil(on: root)
        addKHLCloth(on: root)
        addKHLBase(on: root)
        addKHLShadow(on: root)
        polishSoftRimClothMossCrestMaterials(on: root)
    }

    private static func addKHLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKHLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHLBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softRimClothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHLStems(on root: SCNNode) {
        if root.childNode(withName: "htKHLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHLStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softRimClothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKHLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKHLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHLLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softRimClothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKHLBees(on root: SCNNode) {
        if root.childNode(withName: "htKHLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHLBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softRimClothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHLDew(on root: SCNNode) {
        if root.childNode(withName: "htKHLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHLDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softRimClothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKHLGrass(on root: SCNNode) {
        if root.childNode(withName: "htKHLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHLGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softRimClothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKHLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKHLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHLButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softRimClothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKHLStone(on root: SCNNode) {
        if root.childNode(withName: "htKHLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHLStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softRimClothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKHLSoil(on root: SCNNode) {
        if root.childNode(withName: "htKHLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHLSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRimClothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHLCloth(on root: SCNNode) {
        if root.childNode(withName: "htKHLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHLCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRimClothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHLBase(on root: SCNNode) {
        if root.childNode(withName: "htKHLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHLBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRimClothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKHLShadow(on root: SCNNode) {
        if root.childNode(withName: "htKHLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKHLShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softRimClothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRimClothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
