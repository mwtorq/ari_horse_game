import SceneKit
import UIKit

/// Soft HT SoftGrapeRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGrapeRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAMABlooms(on: root)
        addAMAStems(on: root)
        addAMALeaves(on: root)
        addAMABees(on: root)
        addAMADew(on: root)
        addAMAGrass(on: root)
        addAMAButterfly(on: root)
        addAMAStone(on: root)
        addAMASoil(on: root)
        addAMACloth(on: root)
        addAMABase(on: root)
        addAMAShadow(on: root)
        polishSoftGrapeRowMossCrestMaterials(on: root)
    }

    private static func addAMABlooms(on root: SCNNode) {
        if root.childNode(withName: "htAMABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMABlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softGrapeRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMAStems(on root: SCNNode) {
        if root.childNode(withName: "htAMAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMAStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softGrapeRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAMALeaves(on root: SCNNode) {
        if root.childNode(withName: "htAMALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMALeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softGrapeRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAMABees(on root: SCNNode) {
        if root.childNode(withName: "htAMABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMABees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softGrapeRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMADew(on root: SCNNode) {
        if root.childNode(withName: "htAMADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMADew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softGrapeRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAMAGrass(on root: SCNNode) {
        if root.childNode(withName: "htAMAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMAGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softGrapeRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAMAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAMAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMAButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softGrapeRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMAStone(on root: SCNNode) {
        if root.childNode(withName: "htAMAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMAStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softGrapeRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAMASoil(on root: SCNNode) {
        if root.childNode(withName: "htAMASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMASoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGrapeRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMACloth(on root: SCNNode) {
        if root.childNode(withName: "htAMACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMACloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGrapeRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMABase(on root: SCNNode) {
        if root.childNode(withName: "htAMABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMABase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGrapeRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMAShadow(on root: SCNNode) {
        if root.childNode(withName: "htAMAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMAShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGrapeRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGrapeRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
