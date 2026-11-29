import SceneKit
import UIKit

/// Soft HT SoftShadeClothBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShadeClothBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFYHBlooms(on: root)
        addFYHStems(on: root)
        addFYHLeaves(on: root)
        addFYHBees(on: root)
        addFYHDew(on: root)
        addFYHGrass(on: root)
        addFYHButterfly(on: root)
        addFYHStone(on: root)
        addFYHSoil(on: root)
        addFYHCloth(on: root)
        addFYHBase(on: root)
        addFYHShadow(on: root)
        polishSoftShadeClothBarnMossCrestMaterials(on: root)
    }

    private static func addFYHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFYHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softShadeClothBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYHStems(on root: SCNNode) {
        if root.childNode(withName: "htFYHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softShadeClothBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFYHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFYHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softShadeClothBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFYHBees(on root: SCNNode) {
        if root.childNode(withName: "htFYHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softShadeClothBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYHDew(on root: SCNNode) {
        if root.childNode(withName: "htFYHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softShadeClothBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFYHGrass(on root: SCNNode) {
        if root.childNode(withName: "htFYHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softShadeClothBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFYHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFYHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softShadeClothBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYHStone(on root: SCNNode) {
        if root.childNode(withName: "htFYHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softShadeClothBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFYHSoil(on root: SCNNode) {
        if root.childNode(withName: "htFYHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShadeClothBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYHCloth(on root: SCNNode) {
        if root.childNode(withName: "htFYHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShadeClothBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYHBase(on root: SCNNode) {
        if root.childNode(withName: "htFYHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShadeClothBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYHShadow(on root: SCNNode) {
        if root.childNode(withName: "htFYHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShadeClothBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShadeClothBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
