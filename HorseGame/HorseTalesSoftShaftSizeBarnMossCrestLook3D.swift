import SceneKit
import UIKit

/// Soft HT SoftShaftSizeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShaftSizeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKGJBlooms(on: root)
        addKGJStems(on: root)
        addKGJLeaves(on: root)
        addKGJBees(on: root)
        addKGJDew(on: root)
        addKGJGrass(on: root)
        addKGJButterfly(on: root)
        addKGJStone(on: root)
        addKGJSoil(on: root)
        addKGJCloth(on: root)
        addKGJBase(on: root)
        addKGJShadow(on: root)
        polishSoftShaftSizeBarnMossCrestMaterials(on: root)
    }

    private static func addKGJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKGJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGJBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softShaftSizeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGJStems(on root: SCNNode) {
        if root.childNode(withName: "htKGJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGJStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softShaftSizeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKGJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKGJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGJLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softShaftSizeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKGJBees(on root: SCNNode) {
        if root.childNode(withName: "htKGJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGJBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softShaftSizeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGJDew(on root: SCNNode) {
        if root.childNode(withName: "htKGJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGJDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softShaftSizeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKGJGrass(on root: SCNNode) {
        if root.childNode(withName: "htKGJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGJGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softShaftSizeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKGJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKGJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGJButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softShaftSizeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGJStone(on root: SCNNode) {
        if root.childNode(withName: "htKGJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGJStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softShaftSizeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKGJSoil(on root: SCNNode) {
        if root.childNode(withName: "htKGJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGJSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShaftSizeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGJCloth(on root: SCNNode) {
        if root.childNode(withName: "htKGJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGJCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShaftSizeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGJBase(on root: SCNNode) {
        if root.childNode(withName: "htKGJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGJBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShaftSizeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGJShadow(on root: SCNNode) {
        if root.childNode(withName: "htKGJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGJShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softShaftSizeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShaftSizeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
