import SceneKit
import UIKit

/// Soft HT SoftAviationSnipLMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAviationSnipLMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEVJBlooms(on: root)
        addEVJStems(on: root)
        addEVJLeaves(on: root)
        addEVJBees(on: root)
        addEVJDew(on: root)
        addEVJGrass(on: root)
        addEVJButterfly(on: root)
        addEVJStone(on: root)
        addEVJSoil(on: root)
        addEVJCloth(on: root)
        addEVJBase(on: root)
        addEVJShadow(on: root)
        polishSoftAviationSnipLMossCrestMaterials(on: root)
    }

    private static func addEVJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEVJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVJBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softAviationSnipLMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVJStems(on root: SCNNode) {
        if root.childNode(withName: "htEVJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVJStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softAviationSnipLMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEVJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEVJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVJLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softAviationSnipLMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEVJBees(on root: SCNNode) {
        if root.childNode(withName: "htEVJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVJBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softAviationSnipLMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVJDew(on root: SCNNode) {
        if root.childNode(withName: "htEVJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVJDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softAviationSnipLMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEVJGrass(on root: SCNNode) {
        if root.childNode(withName: "htEVJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVJGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softAviationSnipLMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEVJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEVJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVJButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softAviationSnipLMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVJStone(on root: SCNNode) {
        if root.childNode(withName: "htEVJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVJStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softAviationSnipLMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEVJSoil(on root: SCNNode) {
        if root.childNode(withName: "htEVJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVJSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softAviationSnipLMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVJCloth(on root: SCNNode) {
        if root.childNode(withName: "htEVJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVJCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softAviationSnipLMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVJBase(on root: SCNNode) {
        if root.childNode(withName: "htEVJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVJBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softAviationSnipLMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVJShadow(on root: SCNNode) {
        if root.childNode(withName: "htEVJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVJShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softAviationSnipLMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAviationSnipLMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
