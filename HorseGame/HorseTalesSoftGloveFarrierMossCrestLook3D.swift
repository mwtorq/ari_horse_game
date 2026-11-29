import SceneKit
import UIKit

/// Soft HT SoftGloveFarrierMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGloveFarrierMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEZJBlooms(on: root)
        addEZJStems(on: root)
        addEZJLeaves(on: root)
        addEZJBees(on: root)
        addEZJDew(on: root)
        addEZJGrass(on: root)
        addEZJButterfly(on: root)
        addEZJStone(on: root)
        addEZJSoil(on: root)
        addEZJCloth(on: root)
        addEZJBase(on: root)
        addEZJShadow(on: root)
        polishSoftGloveFarrierMossCrestMaterials(on: root)
    }

    private static func addEZJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEZJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZJBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softGloveFarrierMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZJStems(on root: SCNNode) {
        if root.childNode(withName: "htEZJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZJStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softGloveFarrierMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEZJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEZJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZJLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softGloveFarrierMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEZJBees(on root: SCNNode) {
        if root.childNode(withName: "htEZJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZJBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softGloveFarrierMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZJDew(on root: SCNNode) {
        if root.childNode(withName: "htEZJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZJDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softGloveFarrierMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEZJGrass(on root: SCNNode) {
        if root.childNode(withName: "htEZJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZJGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softGloveFarrierMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEZJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEZJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZJButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softGloveFarrierMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEZJStone(on root: SCNNode) {
        if root.childNode(withName: "htEZJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZJStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softGloveFarrierMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEZJSoil(on root: SCNNode) {
        if root.childNode(withName: "htEZJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZJSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGloveFarrierMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZJCloth(on root: SCNNode) {
        if root.childNode(withName: "htEZJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZJCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGloveFarrierMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZJBase(on root: SCNNode) {
        if root.childNode(withName: "htEZJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZJBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGloveFarrierMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEZJShadow(on root: SCNNode) {
        if root.childNode(withName: "htEZJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEZJShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softGloveFarrierMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGloveFarrierMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
