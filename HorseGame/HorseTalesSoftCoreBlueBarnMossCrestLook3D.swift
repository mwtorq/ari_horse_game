import SceneKit
import UIKit

/// Soft HT SoftCoreBlueBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoreBlueBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJXJBlooms(on: root)
        addJXJStems(on: root)
        addJXJLeaves(on: root)
        addJXJBees(on: root)
        addJXJDew(on: root)
        addJXJGrass(on: root)
        addJXJButterfly(on: root)
        addJXJStone(on: root)
        addJXJSoil(on: root)
        addJXJCloth(on: root)
        addJXJBase(on: root)
        addJXJShadow(on: root)
        polishSoftCoreBlueBarnMossCrestMaterials(on: root)
    }

    private static func addJXJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJXJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXJBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoreBlueBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXJStems(on root: SCNNode) {
        if root.childNode(withName: "htJXJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXJStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoreBlueBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJXJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJXJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXJLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoreBlueBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJXJBees(on root: SCNNode) {
        if root.childNode(withName: "htJXJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXJBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoreBlueBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXJDew(on root: SCNNode) {
        if root.childNode(withName: "htJXJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXJDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoreBlueBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJXJGrass(on root: SCNNode) {
        if root.childNode(withName: "htJXJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXJGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoreBlueBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJXJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJXJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXJButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoreBlueBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJXJStone(on root: SCNNode) {
        if root.childNode(withName: "htJXJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXJStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoreBlueBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJXJSoil(on root: SCNNode) {
        if root.childNode(withName: "htJXJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXJSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCoreBlueBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXJCloth(on root: SCNNode) {
        if root.childNode(withName: "htJXJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXJCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCoreBlueBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXJBase(on root: SCNNode) {
        if root.childNode(withName: "htJXJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXJBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCoreBlueBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJXJShadow(on root: SCNNode) {
        if root.childNode(withName: "htJXJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJXJShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCoreBlueBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoreBlueBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
