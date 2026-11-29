import SceneKit
import UIKit

/// Soft HT SoftColdSawMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftColdSawMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEWJBlooms(on: root)
        addEWJStems(on: root)
        addEWJLeaves(on: root)
        addEWJBees(on: root)
        addEWJDew(on: root)
        addEWJGrass(on: root)
        addEWJButterfly(on: root)
        addEWJStone(on: root)
        addEWJSoil(on: root)
        addEWJCloth(on: root)
        addEWJBase(on: root)
        addEWJShadow(on: root)
        polishSoftColdSawMossCrestMaterials(on: root)
    }

    private static func addEWJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEWJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWJBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softColdSawMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWJStems(on root: SCNNode) {
        if root.childNode(withName: "htEWJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWJStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softColdSawMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEWJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEWJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWJLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softColdSawMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEWJBees(on root: SCNNode) {
        if root.childNode(withName: "htEWJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWJBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softColdSawMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWJDew(on root: SCNNode) {
        if root.childNode(withName: "htEWJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWJDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softColdSawMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEWJGrass(on root: SCNNode) {
        if root.childNode(withName: "htEWJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWJGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softColdSawMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEWJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEWJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWJButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softColdSawMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWJStone(on root: SCNNode) {
        if root.childNode(withName: "htEWJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWJStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softColdSawMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEWJSoil(on root: SCNNode) {
        if root.childNode(withName: "htEWJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWJSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softColdSawMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWJCloth(on root: SCNNode) {
        if root.childNode(withName: "htEWJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWJCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softColdSawMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWJBase(on root: SCNNode) {
        if root.childNode(withName: "htEWJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWJBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softColdSawMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWJShadow(on root: SCNNode) {
        if root.childNode(withName: "htEWJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWJShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softColdSawMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftColdSawMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
