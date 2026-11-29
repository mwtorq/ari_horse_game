import SceneKit
import UIKit

/// Soft HT SoftHayBagMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHayBagMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAUJBlooms(on: root)
        addAUJStems(on: root)
        addAUJLeaves(on: root)
        addAUJBees(on: root)
        addAUJDew(on: root)
        addAUJGrass(on: root)
        addAUJButterfly(on: root)
        addAUJStone(on: root)
        addAUJSoil(on: root)
        addAUJCloth(on: root)
        addAUJBase(on: root)
        addAUJShadow(on: root)
        polishSoftHayBagMossCrestMaterials(on: root)
    }

    private static func addAUJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAUJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUJBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softHayBagMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUJStems(on root: SCNNode) {
        if root.childNode(withName: "htAUJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUJStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softHayBagMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAUJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAUJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUJLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softHayBagMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAUJBees(on root: SCNNode) {
        if root.childNode(withName: "htAUJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUJBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softHayBagMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUJDew(on root: SCNNode) {
        if root.childNode(withName: "htAUJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUJDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softHayBagMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAUJGrass(on root: SCNNode) {
        if root.childNode(withName: "htAUJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUJGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softHayBagMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAUJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAUJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUJButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softHayBagMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUJStone(on root: SCNNode) {
        if root.childNode(withName: "htAUJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUJStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softHayBagMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAUJSoil(on root: SCNNode) {
        if root.childNode(withName: "htAUJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUJSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHayBagMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUJCloth(on root: SCNNode) {
        if root.childNode(withName: "htAUJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUJCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHayBagMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUJBase(on root: SCNNode) {
        if root.childNode(withName: "htAUJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUJBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHayBagMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUJShadow(on root: SCNNode) {
        if root.childNode(withName: "htAUJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUJShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softHayBagMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHayBagMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
