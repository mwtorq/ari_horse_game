import SceneKit
import UIKit

/// Soft HT SoftMassageMittBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMassageMittBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGAHBlooms(on: root)
        addGAHStems(on: root)
        addGAHLeaves(on: root)
        addGAHBees(on: root)
        addGAHDew(on: root)
        addGAHGrass(on: root)
        addGAHButterfly(on: root)
        addGAHStone(on: root)
        addGAHSoil(on: root)
        addGAHCloth(on: root)
        addGAHBase(on: root)
        addGAHShadow(on: root)
        polishSoftMassageMittBarnMossCrestMaterials(on: root)
    }

    private static func addGAHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGAHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMassageMittBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGAHStems(on root: SCNNode) {
        if root.childNode(withName: "htGAHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMassageMittBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGAHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGAHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMassageMittBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGAHBees(on root: SCNNode) {
        if root.childNode(withName: "htGAHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMassageMittBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGAHDew(on root: SCNNode) {
        if root.childNode(withName: "htGAHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMassageMittBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGAHGrass(on root: SCNNode) {
        if root.childNode(withName: "htGAHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMassageMittBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGAHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGAHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMassageMittBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGAHStone(on root: SCNNode) {
        if root.childNode(withName: "htGAHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMassageMittBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGAHSoil(on root: SCNNode) {
        if root.childNode(withName: "htGAHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMassageMittBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGAHCloth(on root: SCNNode) {
        if root.childNode(withName: "htGAHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMassageMittBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGAHBase(on root: SCNNode) {
        if root.childNode(withName: "htGAHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMassageMittBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGAHShadow(on root: SCNNode) {
        if root.childNode(withName: "htGAHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGAHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMassageMittBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMassageMittBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
