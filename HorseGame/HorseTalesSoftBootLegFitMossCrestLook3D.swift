import SceneKit
import UIKit

/// Soft HT SoftBootLegFitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootLegFitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHTTBlooms(on: root)
        addHTTStems(on: root)
        addHTTLeaves(on: root)
        addHTTBees(on: root)
        addHTTDew(on: root)
        addHTTGrass(on: root)
        addHTTButterfly(on: root)
        addHTTStone(on: root)
        addHTTSoil(on: root)
        addHTTCloth(on: root)
        addHTTBase(on: root)
        addHTTShadow(on: root)
        polishSoftBootLegFitMossCrestMaterials(on: root)
    }

    private static func addHTTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHTTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTTBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootLegFitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTTStems(on root: SCNNode) {
        if root.childNode(withName: "htHTTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTTStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootLegFitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHTTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHTTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTTLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootLegFitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHTTBees(on root: SCNNode) {
        if root.childNode(withName: "htHTTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTTBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootLegFitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTTDew(on root: SCNNode) {
        if root.childNode(withName: "htHTTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTTDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootLegFitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHTTGrass(on root: SCNNode) {
        if root.childNode(withName: "htHTTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTTGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootLegFitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHTTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHTTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTTButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootLegFitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTTStone(on root: SCNNode) {
        if root.childNode(withName: "htHTTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTTStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootLegFitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHTTSoil(on root: SCNNode) {
        if root.childNode(withName: "htHTTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTTSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBootLegFitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTTCloth(on root: SCNNode) {
        if root.childNode(withName: "htHTTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTTCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBootLegFitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTTBase(on root: SCNNode) {
        if root.childNode(withName: "htHTTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTTBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBootLegFitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTTShadow(on root: SCNNode) {
        if root.childNode(withName: "htHTTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTTShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBootLegFitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootLegFitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
