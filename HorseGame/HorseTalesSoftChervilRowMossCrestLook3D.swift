import SceneKit
import UIKit

/// Soft HT SoftChervilRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChervilRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAHJBlooms(on: root)
        addAHJStems(on: root)
        addAHJLeaves(on: root)
        addAHJBees(on: root)
        addAHJDew(on: root)
        addAHJGrass(on: root)
        addAHJButterfly(on: root)
        addAHJStone(on: root)
        addAHJSoil(on: root)
        addAHJCloth(on: root)
        addAHJBase(on: root)
        addAHJShadow(on: root)
        polishSoftChervilRowMossCrestMaterials(on: root)
    }

    private static func addAHJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAHJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHJBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softChervilRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHJStems(on root: SCNNode) {
        if root.childNode(withName: "htAHJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHJStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softChervilRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAHJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAHJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHJLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softChervilRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAHJBees(on root: SCNNode) {
        if root.childNode(withName: "htAHJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHJBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softChervilRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHJDew(on root: SCNNode) {
        if root.childNode(withName: "htAHJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHJDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softChervilRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAHJGrass(on root: SCNNode) {
        if root.childNode(withName: "htAHJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHJGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softChervilRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAHJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAHJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHJButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softChervilRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHJStone(on root: SCNNode) {
        if root.childNode(withName: "htAHJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHJStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softChervilRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAHJSoil(on root: SCNNode) {
        if root.childNode(withName: "htAHJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHJSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softChervilRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHJCloth(on root: SCNNode) {
        if root.childNode(withName: "htAHJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHJCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softChervilRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHJBase(on root: SCNNode) {
        if root.childNode(withName: "htAHJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHJBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softChervilRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHJShadow(on root: SCNNode) {
        if root.childNode(withName: "htAHJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHJShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softChervilRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChervilRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
