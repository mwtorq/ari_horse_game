import SceneKit
import UIKit

/// Soft HT SoftScaleInsectMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScaleInsectMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMhwBlooms(on: root)
        addMhwStems(on: root)
        addMhwLeaves(on: root)
        addMhwBees(on: root)
        addMhwDew(on: root)
        addMhwGrass(on: root)
        addMhwButterfly(on: root)
        addMhwStone(on: root)
        addMhwSoil(on: root)
        addMhwCloth(on: root)
        addMhwBase(on: root)
        addMhwShadow(on: root)
        polishSoftScaleInsectMossCrestMaterials(on: root)
    }

    private static func addMhwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMhwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhwBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softScaleInsectMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMhwStems(on root: SCNNode) {
        if root.childNode(withName: "htMhwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhwStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softScaleInsectMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMhwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMhwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhwLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softScaleInsectMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMhwBees(on root: SCNNode) {
        if root.childNode(withName: "htMhwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhwBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softScaleInsectMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMhwDew(on root: SCNNode) {
        if root.childNode(withName: "htMhwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhwDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softScaleInsectMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMhwGrass(on root: SCNNode) {
        if root.childNode(withName: "htMhwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhwGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softScaleInsectMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMhwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMhwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhwButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softScaleInsectMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMhwStone(on root: SCNNode) {
        if root.childNode(withName: "htMhwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhwStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softScaleInsectMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMhwSoil(on root: SCNNode) {
        if root.childNode(withName: "htMhwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhwSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softScaleInsectMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMhwCloth(on root: SCNNode) {
        if root.childNode(withName: "htMhwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhwCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softScaleInsectMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMhwBase(on root: SCNNode) {
        if root.childNode(withName: "htMhwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhwBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softScaleInsectMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMhwShadow(on root: SCNNode) {
        if root.childNode(withName: "htMhwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMhwShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softScaleInsectMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScaleInsectMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
