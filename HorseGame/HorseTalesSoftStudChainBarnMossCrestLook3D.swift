import SceneKit
import UIKit

/// Soft HT SoftStudChainBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStudChainBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFRJBlooms(on: root)
        addFRJStems(on: root)
        addFRJLeaves(on: root)
        addFRJBees(on: root)
        addFRJDew(on: root)
        addFRJGrass(on: root)
        addFRJButterfly(on: root)
        addFRJStone(on: root)
        addFRJSoil(on: root)
        addFRJCloth(on: root)
        addFRJBase(on: root)
        addFRJShadow(on: root)
        polishSoftStudChainBarnMossCrestMaterials(on: root)
    }

    private static func addFRJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFRJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRJBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softStudChainBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRJStems(on root: SCNNode) {
        if root.childNode(withName: "htFRJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRJStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softStudChainBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFRJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFRJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRJLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softStudChainBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFRJBees(on root: SCNNode) {
        if root.childNode(withName: "htFRJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRJBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softStudChainBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRJDew(on root: SCNNode) {
        if root.childNode(withName: "htFRJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRJDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softStudChainBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFRJGrass(on root: SCNNode) {
        if root.childNode(withName: "htFRJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRJGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softStudChainBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFRJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFRJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRJButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softStudChainBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRJStone(on root: SCNNode) {
        if root.childNode(withName: "htFRJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRJStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softStudChainBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFRJSoil(on root: SCNNode) {
        if root.childNode(withName: "htFRJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRJSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStudChainBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRJCloth(on root: SCNNode) {
        if root.childNode(withName: "htFRJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRJCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStudChainBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRJBase(on root: SCNNode) {
        if root.childNode(withName: "htFRJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRJBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStudChainBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRJShadow(on root: SCNNode) {
        if root.childNode(withName: "htFRJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRJShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStudChainBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStudChainBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
