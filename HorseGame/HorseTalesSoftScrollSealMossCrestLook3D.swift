import SceneKit
import UIKit

/// Soft HT SoftScrollSealMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScrollSealMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJJJBlooms(on: root)
        addJJJStems(on: root)
        addJJJLeaves(on: root)
        addJJJBees(on: root)
        addJJJDew(on: root)
        addJJJGrass(on: root)
        addJJJButterfly(on: root)
        addJJJStone(on: root)
        addJJJSoil(on: root)
        addJJJCloth(on: root)
        addJJJBase(on: root)
        addJJJShadow(on: root)
        polishSoftScrollSealMossCrestMaterials(on: root)
    }

    private static func addJJJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJJJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJJBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softScrollSealMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJJStems(on root: SCNNode) {
        if root.childNode(withName: "htJJJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJJStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softScrollSealMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJJJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJJJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJJLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softScrollSealMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJJJBees(on root: SCNNode) {
        if root.childNode(withName: "htJJJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJJBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softScrollSealMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJJDew(on root: SCNNode) {
        if root.childNode(withName: "htJJJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJJDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softScrollSealMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJJJGrass(on root: SCNNode) {
        if root.childNode(withName: "htJJJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJJGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softScrollSealMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJJJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJJJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJJButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softScrollSealMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJJStone(on root: SCNNode) {
        if root.childNode(withName: "htJJJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJJStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softScrollSealMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJJJSoil(on root: SCNNode) {
        if root.childNode(withName: "htJJJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJJSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softScrollSealMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJJCloth(on root: SCNNode) {
        if root.childNode(withName: "htJJJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJJCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softScrollSealMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJJBase(on root: SCNNode) {
        if root.childNode(withName: "htJJJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJJBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softScrollSealMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJJShadow(on root: SCNNode) {
        if root.childNode(withName: "htJJJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJJShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softScrollSealMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScrollSealMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
