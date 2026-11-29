import SceneKit
import UIKit

/// Soft HT SoftLeadRopeCottonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLeadRopeCottonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFRGBlooms(on: root)
        addFRGStems(on: root)
        addFRGLeaves(on: root)
        addFRGBees(on: root)
        addFRGDew(on: root)
        addFRGGrass(on: root)
        addFRGButterfly(on: root)
        addFRGStone(on: root)
        addFRGSoil(on: root)
        addFRGCloth(on: root)
        addFRGBase(on: root)
        addFRGShadow(on: root)
        polishSoftLeadRopeCottonMossCrestMaterials(on: root)
    }

    private static func addFRGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFRGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRGBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLeadRopeCottonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRGStems(on root: SCNNode) {
        if root.childNode(withName: "htFRGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRGStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLeadRopeCottonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFRGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFRGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRGLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLeadRopeCottonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFRGBees(on root: SCNNode) {
        if root.childNode(withName: "htFRGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRGBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLeadRopeCottonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRGDew(on root: SCNNode) {
        if root.childNode(withName: "htFRGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRGDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLeadRopeCottonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFRGGrass(on root: SCNNode) {
        if root.childNode(withName: "htFRGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRGGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLeadRopeCottonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFRGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFRGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRGButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLeadRopeCottonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRGStone(on root: SCNNode) {
        if root.childNode(withName: "htFRGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRGStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLeadRopeCottonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFRGSoil(on root: SCNNode) {
        if root.childNode(withName: "htFRGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRGSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLeadRopeCottonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRGCloth(on root: SCNNode) {
        if root.childNode(withName: "htFRGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRGCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLeadRopeCottonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRGBase(on root: SCNNode) {
        if root.childNode(withName: "htFRGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRGBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLeadRopeCottonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRGShadow(on root: SCNNode) {
        if root.childNode(withName: "htFRGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRGShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLeadRopeCottonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLeadRopeCottonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
