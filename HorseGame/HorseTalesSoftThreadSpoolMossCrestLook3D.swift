import SceneKit
import UIKit

/// Soft HT SoftThreadSpoolMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThreadSpoolMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJZJBlooms(on: root)
        addJZJStems(on: root)
        addJZJLeaves(on: root)
        addJZJBees(on: root)
        addJZJDew(on: root)
        addJZJGrass(on: root)
        addJZJButterfly(on: root)
        addJZJStone(on: root)
        addJZJSoil(on: root)
        addJZJCloth(on: root)
        addJZJBase(on: root)
        addJZJShadow(on: root)
        polishSoftThreadSpoolMossCrestMaterials(on: root)
    }

    private static func addJZJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJZJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZJBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softThreadSpoolMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZJStems(on root: SCNNode) {
        if root.childNode(withName: "htJZJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZJStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softThreadSpoolMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJZJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJZJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZJLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softThreadSpoolMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJZJBees(on root: SCNNode) {
        if root.childNode(withName: "htJZJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZJBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softThreadSpoolMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZJDew(on root: SCNNode) {
        if root.childNode(withName: "htJZJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZJDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softThreadSpoolMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJZJGrass(on root: SCNNode) {
        if root.childNode(withName: "htJZJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZJGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softThreadSpoolMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJZJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJZJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZJButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softThreadSpoolMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZJStone(on root: SCNNode) {
        if root.childNode(withName: "htJZJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZJStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softThreadSpoolMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJZJSoil(on root: SCNNode) {
        if root.childNode(withName: "htJZJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZJSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softThreadSpoolMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZJCloth(on root: SCNNode) {
        if root.childNode(withName: "htJZJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZJCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softThreadSpoolMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZJBase(on root: SCNNode) {
        if root.childNode(withName: "htJZJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZJBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softThreadSpoolMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZJShadow(on root: SCNNode) {
        if root.childNode(withName: "htJZJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZJShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softThreadSpoolMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThreadSpoolMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
