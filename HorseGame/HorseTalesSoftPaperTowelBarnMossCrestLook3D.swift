import SceneKit
import UIKit

/// Soft HT SoftPaperTowelBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPaperTowelBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGGBBlooms(on: root)
        addGGBStems(on: root)
        addGGBLeaves(on: root)
        addGGBBees(on: root)
        addGGBDew(on: root)
        addGGBGrass(on: root)
        addGGBButterfly(on: root)
        addGGBStone(on: root)
        addGGBSoil(on: root)
        addGGBCloth(on: root)
        addGGBBase(on: root)
        addGGBShadow(on: root)
        polishSoftPaperTowelBarnMossCrestMaterials(on: root)
    }

    private static func addGGBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGGBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGBBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPaperTowelBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGBStems(on root: SCNNode) {
        if root.childNode(withName: "htGGBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGBStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPaperTowelBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGGBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGGBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGBLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPaperTowelBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGGBBees(on root: SCNNode) {
        if root.childNode(withName: "htGGBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGBBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPaperTowelBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGBDew(on root: SCNNode) {
        if root.childNode(withName: "htGGBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGBDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPaperTowelBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGGBGrass(on root: SCNNode) {
        if root.childNode(withName: "htGGBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGBGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPaperTowelBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGGBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGGBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGBButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPaperTowelBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGBStone(on root: SCNNode) {
        if root.childNode(withName: "htGGBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGBStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPaperTowelBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGGBSoil(on root: SCNNode) {
        if root.childNode(withName: "htGGBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGBSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPaperTowelBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGBCloth(on root: SCNNode) {
        if root.childNode(withName: "htGGBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGBCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPaperTowelBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGBBase(on root: SCNNode) {
        if root.childNode(withName: "htGGBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGBBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPaperTowelBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGBShadow(on root: SCNNode) {
        if root.childNode(withName: "htGGBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGBShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPaperTowelBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPaperTowelBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
