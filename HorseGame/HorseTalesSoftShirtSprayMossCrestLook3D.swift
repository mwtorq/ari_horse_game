import SceneKit
import UIKit

/// Soft HT SoftShirtSprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShirtSprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIKJBlooms(on: root)
        addIKJStems(on: root)
        addIKJLeaves(on: root)
        addIKJBees(on: root)
        addIKJDew(on: root)
        addIKJGrass(on: root)
        addIKJButterfly(on: root)
        addIKJStone(on: root)
        addIKJSoil(on: root)
        addIKJCloth(on: root)
        addIKJBase(on: root)
        addIKJShadow(on: root)
        polishSoftShirtSprayMossCrestMaterials(on: root)
    }

    private static func addIKJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIKJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKJBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softShirtSprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKJStems(on root: SCNNode) {
        if root.childNode(withName: "htIKJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKJStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softShirtSprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIKJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIKJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKJLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softShirtSprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIKJBees(on root: SCNNode) {
        if root.childNode(withName: "htIKJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKJBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softShirtSprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKJDew(on root: SCNNode) {
        if root.childNode(withName: "htIKJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKJDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softShirtSprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIKJGrass(on root: SCNNode) {
        if root.childNode(withName: "htIKJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKJGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softShirtSprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIKJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIKJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKJButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softShirtSprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIKJStone(on root: SCNNode) {
        if root.childNode(withName: "htIKJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKJStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softShirtSprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIKJSoil(on root: SCNNode) {
        if root.childNode(withName: "htIKJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKJSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShirtSprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKJCloth(on root: SCNNode) {
        if root.childNode(withName: "htIKJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKJCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShirtSprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKJBase(on root: SCNNode) {
        if root.childNode(withName: "htIKJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKJBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShirtSprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIKJShadow(on root: SCNNode) {
        if root.childNode(withName: "htIKJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIKJShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShirtSprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShirtSprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
