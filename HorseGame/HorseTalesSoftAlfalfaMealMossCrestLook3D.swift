import SceneKit
import UIKit

/// Soft HT SoftAlfalfaMealMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAlfalfaMealMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDQTBlooms(on: root)
        addDQTStems(on: root)
        addDQTLeaves(on: root)
        addDQTBees(on: root)
        addDQTDew(on: root)
        addDQTGrass(on: root)
        addDQTButterfly(on: root)
        addDQTStone(on: root)
        addDQTSoil(on: root)
        addDQTCloth(on: root)
        addDQTBase(on: root)
        addDQTShadow(on: root)
        polishSoftAlfalfaMealMossCrestMaterials(on: root)
    }

    private static func addDQTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDQTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQTBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softAlfalfaMealMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQTStems(on root: SCNNode) {
        if root.childNode(withName: "htDQTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQTStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softAlfalfaMealMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDQTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDQTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQTLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softAlfalfaMealMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDQTBees(on root: SCNNode) {
        if root.childNode(withName: "htDQTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQTBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softAlfalfaMealMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQTDew(on root: SCNNode) {
        if root.childNode(withName: "htDQTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQTDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softAlfalfaMealMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDQTGrass(on root: SCNNode) {
        if root.childNode(withName: "htDQTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQTGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softAlfalfaMealMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDQTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDQTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQTButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softAlfalfaMealMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDQTStone(on root: SCNNode) {
        if root.childNode(withName: "htDQTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQTStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softAlfalfaMealMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDQTSoil(on root: SCNNode) {
        if root.childNode(withName: "htDQTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQTSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAlfalfaMealMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQTCloth(on root: SCNNode) {
        if root.childNode(withName: "htDQTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQTCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAlfalfaMealMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQTBase(on root: SCNNode) {
        if root.childNode(withName: "htDQTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQTBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAlfalfaMealMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDQTShadow(on root: SCNNode) {
        if root.childNode(withName: "htDQTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDQTShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAlfalfaMealMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAlfalfaMealMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
