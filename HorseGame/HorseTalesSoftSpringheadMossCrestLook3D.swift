import SceneKit
import UIKit

/// Soft HT SoftSpringheadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpringheadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLjmBlooms(on: root)
        addLjmStems(on: root)
        addLjmLeaves(on: root)
        addLjmBees(on: root)
        addLjmDew(on: root)
        addLjmGrass(on: root)
        addLjmButterfly(on: root)
        addLjmStone(on: root)
        addLjmSoil(on: root)
        addLjmCloth(on: root)
        addLjmBase(on: root)
        addLjmShadow(on: root)
        polishSoftSpringheadMossCrestMaterials(on: root)
    }

    private static func addLjmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLjmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLjmBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpringheadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLjmStems(on root: SCNNode) {
        if root.childNode(withName: "htLjmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLjmStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpringheadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLjmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLjmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLjmLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpringheadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLjmBees(on root: SCNNode) {
        if root.childNode(withName: "htLjmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLjmBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpringheadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLjmDew(on root: SCNNode) {
        if root.childNode(withName: "htLjmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLjmDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpringheadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLjmGrass(on root: SCNNode) {
        if root.childNode(withName: "htLjmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLjmGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpringheadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLjmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLjmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLjmButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpringheadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLjmStone(on root: SCNNode) {
        if root.childNode(withName: "htLjmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLjmStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpringheadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLjmSoil(on root: SCNNode) {
        if root.childNode(withName: "htLjmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLjmSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSpringheadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLjmCloth(on root: SCNNode) {
        if root.childNode(withName: "htLjmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLjmCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSpringheadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLjmBase(on root: SCNNode) {
        if root.childNode(withName: "htLjmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLjmBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSpringheadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLjmShadow(on root: SCNNode) {
        if root.childNode(withName: "htLjmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLjmShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSpringheadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpringheadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
