import SceneKit
import UIKit

/// Soft HT SoftClotheslineReelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftClotheslineReelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDTRBlooms(on: root)
        addDTRStems(on: root)
        addDTRLeaves(on: root)
        addDTRBees(on: root)
        addDTRDew(on: root)
        addDTRGrass(on: root)
        addDTRButterfly(on: root)
        addDTRStone(on: root)
        addDTRSoil(on: root)
        addDTRCloth(on: root)
        addDTRBase(on: root)
        addDTRShadow(on: root)
        polishSoftClotheslineReelMossCrestMaterials(on: root)
    }

    private static func addDTRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDTRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTRBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softClotheslineReelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTRStems(on root: SCNNode) {
        if root.childNode(withName: "htDTRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTRStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softClotheslineReelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDTRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDTRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTRLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softClotheslineReelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDTRBees(on root: SCNNode) {
        if root.childNode(withName: "htDTRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTRBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softClotheslineReelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTRDew(on root: SCNNode) {
        if root.childNode(withName: "htDTRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTRDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softClotheslineReelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDTRGrass(on root: SCNNode) {
        if root.childNode(withName: "htDTRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTRGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softClotheslineReelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDTRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDTRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTRButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softClotheslineReelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTRStone(on root: SCNNode) {
        if root.childNode(withName: "htDTRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTRStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softClotheslineReelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDTRSoil(on root: SCNNode) {
        if root.childNode(withName: "htDTRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTRSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softClotheslineReelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTRCloth(on root: SCNNode) {
        if root.childNode(withName: "htDTRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTRCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softClotheslineReelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTRBase(on root: SCNNode) {
        if root.childNode(withName: "htDTRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTRBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softClotheslineReelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTRShadow(on root: SCNNode) {
        if root.childNode(withName: "htDTRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTRShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softClotheslineReelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftClotheslineReelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
