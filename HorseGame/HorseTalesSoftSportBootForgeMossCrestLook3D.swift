import SceneKit
import UIKit

/// Soft HT SoftSportBootForgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSportBootForgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFAJBlooms(on: root)
        addFAJStems(on: root)
        addFAJLeaves(on: root)
        addFAJBees(on: root)
        addFAJDew(on: root)
        addFAJGrass(on: root)
        addFAJButterfly(on: root)
        addFAJStone(on: root)
        addFAJSoil(on: root)
        addFAJCloth(on: root)
        addFAJBase(on: root)
        addFAJShadow(on: root)
        polishSoftSportBootForgeMossCrestMaterials(on: root)
    }

    private static func addFAJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFAJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAJBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softSportBootForgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFAJStems(on root: SCNNode) {
        if root.childNode(withName: "htFAJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAJStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softSportBootForgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFAJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFAJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAJLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softSportBootForgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFAJBees(on root: SCNNode) {
        if root.childNode(withName: "htFAJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAJBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softSportBootForgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFAJDew(on root: SCNNode) {
        if root.childNode(withName: "htFAJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAJDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softSportBootForgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFAJGrass(on root: SCNNode) {
        if root.childNode(withName: "htFAJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAJGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softSportBootForgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFAJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFAJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAJButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softSportBootForgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFAJStone(on root: SCNNode) {
        if root.childNode(withName: "htFAJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAJStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softSportBootForgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFAJSoil(on root: SCNNode) {
        if root.childNode(withName: "htFAJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAJSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSportBootForgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFAJCloth(on root: SCNNode) {
        if root.childNode(withName: "htFAJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAJCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSportBootForgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFAJBase(on root: SCNNode) {
        if root.childNode(withName: "htFAJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAJBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSportBootForgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFAJShadow(on root: SCNNode) {
        if root.childNode(withName: "htFAJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAJShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSportBootForgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSportBootForgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
