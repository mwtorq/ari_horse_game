import SceneKit
import UIKit

/// Soft HT SoftChokecherryRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChokecherryRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAKJBlooms(on: root)
        addAKJStems(on: root)
        addAKJLeaves(on: root)
        addAKJBees(on: root)
        addAKJDew(on: root)
        addAKJGrass(on: root)
        addAKJButterfly(on: root)
        addAKJStone(on: root)
        addAKJSoil(on: root)
        addAKJCloth(on: root)
        addAKJBase(on: root)
        addAKJShadow(on: root)
        polishSoftChokecherryRowMossCrestMaterials(on: root)
    }

    private static func addAKJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAKJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKJBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softChokecherryRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKJStems(on root: SCNNode) {
        if root.childNode(withName: "htAKJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKJStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softChokecherryRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAKJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAKJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKJLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softChokecherryRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAKJBees(on root: SCNNode) {
        if root.childNode(withName: "htAKJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKJBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softChokecherryRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKJDew(on root: SCNNode) {
        if root.childNode(withName: "htAKJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKJDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softChokecherryRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAKJGrass(on root: SCNNode) {
        if root.childNode(withName: "htAKJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKJGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softChokecherryRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAKJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAKJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKJButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softChokecherryRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAKJStone(on root: SCNNode) {
        if root.childNode(withName: "htAKJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKJStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softChokecherryRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAKJSoil(on root: SCNNode) {
        if root.childNode(withName: "htAKJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKJSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChokecherryRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKJCloth(on root: SCNNode) {
        if root.childNode(withName: "htAKJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKJCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChokecherryRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKJBase(on root: SCNNode) {
        if root.childNode(withName: "htAKJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKJBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChokecherryRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAKJShadow(on root: SCNNode) {
        if root.childNode(withName: "htAKJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAKJShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softChokecherryRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChokecherryRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
