import SceneKit
import UIKit

/// Soft HT SoftHandSanitizerBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHandSanitizerBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGGABlooms(on: root)
        addGGAStems(on: root)
        addGGALeaves(on: root)
        addGGABees(on: root)
        addGGADew(on: root)
        addGGAGrass(on: root)
        addGGAButterfly(on: root)
        addGGAStone(on: root)
        addGGASoil(on: root)
        addGGACloth(on: root)
        addGGABase(on: root)
        addGGAShadow(on: root)
        polishSoftHandSanitizerBarnMossCrestMaterials(on: root)
    }

    private static func addGGABlooms(on root: SCNNode) {
        if root.childNode(withName: "htGGABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGABlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHandSanitizerBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGAStems(on root: SCNNode) {
        if root.childNode(withName: "htGGAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGAStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHandSanitizerBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGGALeaves(on root: SCNNode) {
        if root.childNode(withName: "htGGALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGALeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHandSanitizerBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGGABees(on root: SCNNode) {
        if root.childNode(withName: "htGGABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGABees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHandSanitizerBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGADew(on root: SCNNode) {
        if root.childNode(withName: "htGGADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGADew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHandSanitizerBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGGAGrass(on root: SCNNode) {
        if root.childNode(withName: "htGGAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGAGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHandSanitizerBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGGAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGGAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGAButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHandSanitizerBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGAStone(on root: SCNNode) {
        if root.childNode(withName: "htGGAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGAStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHandSanitizerBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGGASoil(on root: SCNNode) {
        if root.childNode(withName: "htGGASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGASoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHandSanitizerBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGACloth(on root: SCNNode) {
        if root.childNode(withName: "htGGACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGACloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHandSanitizerBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGABase(on root: SCNNode) {
        if root.childNode(withName: "htGGABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGABase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHandSanitizerBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGAShadow(on root: SCNNode) {
        if root.childNode(withName: "htGGAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGAShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHandSanitizerBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHandSanitizerBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
