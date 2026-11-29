import SceneKit
import UIKit

/// Soft HT SoftBlackBeanMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlackBeanMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addABJBlooms(on: root)
        addABJStems(on: root)
        addABJLeaves(on: root)
        addABJBees(on: root)
        addABJDew(on: root)
        addABJGrass(on: root)
        addABJButterfly(on: root)
        addABJStone(on: root)
        addABJSoil(on: root)
        addABJCloth(on: root)
        addABJBase(on: root)
        addABJShadow(on: root)
        polishSoftBlackBeanMossCrestMaterials(on: root)
    }

    private static func addABJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htABJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABJBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlackBeanMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABJStems(on root: SCNNode) {
        if root.childNode(withName: "htABJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABJStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlackBeanMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addABJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htABJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABJLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlackBeanMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addABJBees(on root: SCNNode) {
        if root.childNode(withName: "htABJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABJBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlackBeanMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABJDew(on root: SCNNode) {
        if root.childNode(withName: "htABJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABJDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlackBeanMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addABJGrass(on root: SCNNode) {
        if root.childNode(withName: "htABJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABJGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlackBeanMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addABJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htABJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABJButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlackBeanMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addABJStone(on root: SCNNode) {
        if root.childNode(withName: "htABJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABJStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlackBeanMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addABJSoil(on root: SCNNode) {
        if root.childNode(withName: "htABJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABJSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBlackBeanMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABJCloth(on root: SCNNode) {
        if root.childNode(withName: "htABJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABJCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBlackBeanMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABJBase(on root: SCNNode) {
        if root.childNode(withName: "htABJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABJBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBlackBeanMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addABJShadow(on root: SCNNode) {
        if root.childNode(withName: "htABJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htABJShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBlackBeanMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlackBeanMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
