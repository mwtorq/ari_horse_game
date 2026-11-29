import SceneKit
import UIKit

/// Soft HT SoftSlagPickMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSlagPickMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEKJBlooms(on: root)
        addEKJStems(on: root)
        addEKJLeaves(on: root)
        addEKJBees(on: root)
        addEKJDew(on: root)
        addEKJGrass(on: root)
        addEKJButterfly(on: root)
        addEKJStone(on: root)
        addEKJSoil(on: root)
        addEKJCloth(on: root)
        addEKJBase(on: root)
        addEKJShadow(on: root)
        polishSoftSlagPickMossCrestMaterials(on: root)
    }

    private static func addEKJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEKJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKJBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softSlagPickMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKJStems(on root: SCNNode) {
        if root.childNode(withName: "htEKJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKJStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softSlagPickMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEKJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEKJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKJLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softSlagPickMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEKJBees(on root: SCNNode) {
        if root.childNode(withName: "htEKJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKJBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softSlagPickMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKJDew(on root: SCNNode) {
        if root.childNode(withName: "htEKJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKJDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softSlagPickMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEKJGrass(on root: SCNNode) {
        if root.childNode(withName: "htEKJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKJGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softSlagPickMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEKJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEKJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKJButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softSlagPickMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKJStone(on root: SCNNode) {
        if root.childNode(withName: "htEKJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKJStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softSlagPickMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEKJSoil(on root: SCNNode) {
        if root.childNode(withName: "htEKJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKJSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSlagPickMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKJCloth(on root: SCNNode) {
        if root.childNode(withName: "htEKJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKJCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSlagPickMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKJBase(on root: SCNNode) {
        if root.childNode(withName: "htEKJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKJBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSlagPickMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKJShadow(on root: SCNNode) {
        if root.childNode(withName: "htEKJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKJShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSlagPickMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSlagPickMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
