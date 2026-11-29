import SceneKit
import UIKit

/// Soft HT SoftCapExtractorBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCapExtractorBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGEGBlooms(on: root)
        addGEGStems(on: root)
        addGEGLeaves(on: root)
        addGEGBees(on: root)
        addGEGDew(on: root)
        addGEGGrass(on: root)
        addGEGButterfly(on: root)
        addGEGStone(on: root)
        addGEGSoil(on: root)
        addGEGCloth(on: root)
        addGEGBase(on: root)
        addGEGShadow(on: root)
        polishSoftCapExtractorBarnMossCrestMaterials(on: root)
    }

    private static func addGEGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGEGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEGBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCapExtractorBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGEGStems(on root: SCNNode) {
        if root.childNode(withName: "htGEGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEGStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCapExtractorBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGEGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGEGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEGLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCapExtractorBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGEGBees(on root: SCNNode) {
        if root.childNode(withName: "htGEGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEGBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCapExtractorBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGEGDew(on root: SCNNode) {
        if root.childNode(withName: "htGEGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEGDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCapExtractorBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGEGGrass(on root: SCNNode) {
        if root.childNode(withName: "htGEGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEGGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCapExtractorBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGEGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGEGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEGButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCapExtractorBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGEGStone(on root: SCNNode) {
        if root.childNode(withName: "htGEGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEGStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCapExtractorBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGEGSoil(on root: SCNNode) {
        if root.childNode(withName: "htGEGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEGSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCapExtractorBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGEGCloth(on root: SCNNode) {
        if root.childNode(withName: "htGEGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEGCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCapExtractorBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGEGBase(on root: SCNNode) {
        if root.childNode(withName: "htGEGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEGBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCapExtractorBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGEGShadow(on root: SCNNode) {
        if root.childNode(withName: "htGEGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEGShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCapExtractorBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCapExtractorBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
