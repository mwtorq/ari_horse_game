import SceneKit
import UIKit

/// Soft HT SoftMacheRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMacheRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAIGBlooms(on: root)
        addAIGStems(on: root)
        addAIGLeaves(on: root)
        addAIGBees(on: root)
        addAIGDew(on: root)
        addAIGGrass(on: root)
        addAIGButterfly(on: root)
        addAIGStone(on: root)
        addAIGSoil(on: root)
        addAIGCloth(on: root)
        addAIGBase(on: root)
        addAIGShadow(on: root)
        polishSoftMacheRowMossCrestMaterials(on: root)
    }

    private static func addAIGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAIGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIGBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softMacheRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAIGStems(on root: SCNNode) {
        if root.childNode(withName: "htAIGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIGStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softMacheRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAIGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAIGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIGLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softMacheRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAIGBees(on root: SCNNode) {
        if root.childNode(withName: "htAIGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIGBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softMacheRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAIGDew(on root: SCNNode) {
        if root.childNode(withName: "htAIGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIGDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softMacheRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAIGGrass(on root: SCNNode) {
        if root.childNode(withName: "htAIGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIGGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softMacheRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAIGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAIGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIGButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softMacheRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAIGStone(on root: SCNNode) {
        if root.childNode(withName: "htAIGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIGStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softMacheRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAIGSoil(on root: SCNNode) {
        if root.childNode(withName: "htAIGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIGSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMacheRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAIGCloth(on root: SCNNode) {
        if root.childNode(withName: "htAIGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIGCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMacheRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAIGBase(on root: SCNNode) {
        if root.childNode(withName: "htAIGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIGBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMacheRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAIGShadow(on root: SCNNode) {
        if root.childNode(withName: "htAIGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAIGShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softMacheRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMacheRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
