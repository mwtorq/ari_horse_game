import SceneKit
import UIKit

/// Soft HT SoftFlatteningAgentMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlatteningAgentMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEQJBlooms(on: root)
        addEQJStems(on: root)
        addEQJLeaves(on: root)
        addEQJBees(on: root)
        addEQJDew(on: root)
        addEQJGrass(on: root)
        addEQJButterfly(on: root)
        addEQJStone(on: root)
        addEQJSoil(on: root)
        addEQJCloth(on: root)
        addEQJBase(on: root)
        addEQJShadow(on: root)
        polishSoftFlatteningAgentMossCrestMaterials(on: root)
    }

    private static func addEQJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEQJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQJBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlatteningAgentMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQJStems(on root: SCNNode) {
        if root.childNode(withName: "htEQJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQJStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlatteningAgentMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEQJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEQJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQJLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlatteningAgentMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEQJBees(on root: SCNNode) {
        if root.childNode(withName: "htEQJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQJBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlatteningAgentMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQJDew(on root: SCNNode) {
        if root.childNode(withName: "htEQJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQJDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlatteningAgentMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEQJGrass(on root: SCNNode) {
        if root.childNode(withName: "htEQJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQJGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlatteningAgentMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEQJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEQJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQJButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlatteningAgentMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQJStone(on root: SCNNode) {
        if root.childNode(withName: "htEQJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQJStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlatteningAgentMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEQJSoil(on root: SCNNode) {
        if root.childNode(withName: "htEQJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQJSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFlatteningAgentMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQJCloth(on root: SCNNode) {
        if root.childNode(withName: "htEQJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQJCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFlatteningAgentMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQJBase(on root: SCNNode) {
        if root.childNode(withName: "htEQJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQJBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFlatteningAgentMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQJShadow(on root: SCNNode) {
        if root.childNode(withName: "htEQJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQJShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFlatteningAgentMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlatteningAgentMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
