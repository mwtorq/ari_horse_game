import SceneKit
import UIKit

/// Soft HT SoftGlowStickPackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGlowStickPackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEBJBlooms(on: root)
        addEBJStems(on: root)
        addEBJLeaves(on: root)
        addEBJBees(on: root)
        addEBJDew(on: root)
        addEBJGrass(on: root)
        addEBJButterfly(on: root)
        addEBJStone(on: root)
        addEBJSoil(on: root)
        addEBJCloth(on: root)
        addEBJBase(on: root)
        addEBJShadow(on: root)
        polishSoftGlowStickPackMossCrestMaterials(on: root)
    }

    private static func addEBJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEBJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBJBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softGlowStickPackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBJStems(on root: SCNNode) {
        if root.childNode(withName: "htEBJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBJStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softGlowStickPackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEBJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEBJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBJLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softGlowStickPackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEBJBees(on root: SCNNode) {
        if root.childNode(withName: "htEBJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBJBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softGlowStickPackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBJDew(on root: SCNNode) {
        if root.childNode(withName: "htEBJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBJDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softGlowStickPackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEBJGrass(on root: SCNNode) {
        if root.childNode(withName: "htEBJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBJGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softGlowStickPackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEBJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEBJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBJButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softGlowStickPackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEBJStone(on root: SCNNode) {
        if root.childNode(withName: "htEBJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBJStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softGlowStickPackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEBJSoil(on root: SCNNode) {
        if root.childNode(withName: "htEBJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBJSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGlowStickPackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBJCloth(on root: SCNNode) {
        if root.childNode(withName: "htEBJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBJCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGlowStickPackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBJBase(on root: SCNNode) {
        if root.childNode(withName: "htEBJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBJBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGlowStickPackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEBJShadow(on root: SCNNode) {
        if root.childNode(withName: "htEBJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEBJShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softGlowStickPackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGlowStickPackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
