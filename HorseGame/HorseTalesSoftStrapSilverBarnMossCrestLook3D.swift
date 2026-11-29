import SceneKit
import UIKit

/// Soft HT SoftStrapSilverBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStrapSilverBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKNHBlooms(on: root)
        addKNHStems(on: root)
        addKNHLeaves(on: root)
        addKNHBees(on: root)
        addKNHDew(on: root)
        addKNHGrass(on: root)
        addKNHButterfly(on: root)
        addKNHStone(on: root)
        addKNHSoil(on: root)
        addKNHCloth(on: root)
        addKNHBase(on: root)
        addKNHShadow(on: root)
        polishSoftStrapSilverBarnMossCrestMaterials(on: root)
    }

    private static func addKNHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKNHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStrapSilverBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNHStems(on root: SCNNode) {
        if root.childNode(withName: "htKNHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStrapSilverBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKNHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKNHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStrapSilverBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKNHBees(on root: SCNNode) {
        if root.childNode(withName: "htKNHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStrapSilverBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNHDew(on root: SCNNode) {
        if root.childNode(withName: "htKNHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStrapSilverBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKNHGrass(on root: SCNNode) {
        if root.childNode(withName: "htKNHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStrapSilverBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKNHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKNHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStrapSilverBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNHStone(on root: SCNNode) {
        if root.childNode(withName: "htKNHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStrapSilverBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKNHSoil(on root: SCNNode) {
        if root.childNode(withName: "htKNHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStrapSilverBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNHCloth(on root: SCNNode) {
        if root.childNode(withName: "htKNHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStrapSilverBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNHBase(on root: SCNNode) {
        if root.childNode(withName: "htKNHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStrapSilverBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNHShadow(on root: SCNNode) {
        if root.childNode(withName: "htKNHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStrapSilverBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStrapSilverBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
