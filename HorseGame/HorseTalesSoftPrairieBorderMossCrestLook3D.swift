import SceneKit
import UIKit

/// Soft HT SoftPrairieBorderMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPrairieBorderMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAQTBlooms(on: root)
        addAQTStems(on: root)
        addAQTLeaves(on: root)
        addAQTBees(on: root)
        addAQTDew(on: root)
        addAQTGrass(on: root)
        addAQTButterfly(on: root)
        addAQTStone(on: root)
        addAQTSoil(on: root)
        addAQTCloth(on: root)
        addAQTBase(on: root)
        addAQTShadow(on: root)
        polishSoftPrairieBorderMossCrestMaterials(on: root)
    }

    private static func addAQTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAQTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQTBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPrairieBorderMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQTStems(on root: SCNNode) {
        if root.childNode(withName: "htAQTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQTStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPrairieBorderMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAQTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAQTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQTLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPrairieBorderMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAQTBees(on root: SCNNode) {
        if root.childNode(withName: "htAQTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQTBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPrairieBorderMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQTDew(on root: SCNNode) {
        if root.childNode(withName: "htAQTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQTDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPrairieBorderMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAQTGrass(on root: SCNNode) {
        if root.childNode(withName: "htAQTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQTGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPrairieBorderMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAQTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAQTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQTButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPrairieBorderMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAQTStone(on root: SCNNode) {
        if root.childNode(withName: "htAQTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQTStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPrairieBorderMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAQTSoil(on root: SCNNode) {
        if root.childNode(withName: "htAQTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQTSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPrairieBorderMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQTCloth(on root: SCNNode) {
        if root.childNode(withName: "htAQTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQTCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPrairieBorderMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQTBase(on root: SCNNode) {
        if root.childNode(withName: "htAQTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQTBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPrairieBorderMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAQTShadow(on root: SCNNode) {
        if root.childNode(withName: "htAQTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAQTShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPrairieBorderMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPrairieBorderMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
