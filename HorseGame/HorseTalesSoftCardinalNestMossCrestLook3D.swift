import SceneKit
import UIKit

/// Soft HT SoftCardinalNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCardinalNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBIPBlooms(on: root)
        addBIPStems(on: root)
        addBIPLeaves(on: root)
        addBIPBees(on: root)
        addBIPDew(on: root)
        addBIPGrass(on: root)
        addBIPButterfly(on: root)
        addBIPStone(on: root)
        addBIPSoil(on: root)
        addBIPCloth(on: root)
        addBIPBase(on: root)
        addBIPShadow(on: root)
        polishSoftCardinalNestMossCrestMaterials(on: root)
    }

    private static func addBIPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBIPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCardinalNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBIPStems(on root: SCNNode) {
        if root.childNode(withName: "htBIPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCardinalNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBIPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBIPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCardinalNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBIPBees(on root: SCNNode) {
        if root.childNode(withName: "htBIPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCardinalNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBIPDew(on root: SCNNode) {
        if root.childNode(withName: "htBIPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCardinalNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBIPGrass(on root: SCNNode) {
        if root.childNode(withName: "htBIPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCardinalNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBIPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBIPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCardinalNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBIPStone(on root: SCNNode) {
        if root.childNode(withName: "htBIPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCardinalNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBIPSoil(on root: SCNNode) {
        if root.childNode(withName: "htBIPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCardinalNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBIPCloth(on root: SCNNode) {
        if root.childNode(withName: "htBIPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCardinalNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBIPBase(on root: SCNNode) {
        if root.childNode(withName: "htBIPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCardinalNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBIPShadow(on root: SCNNode) {
        if root.childNode(withName: "htBIPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBIPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCardinalNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCardinalNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
