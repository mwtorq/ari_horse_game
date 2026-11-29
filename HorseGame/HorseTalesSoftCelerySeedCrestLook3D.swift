import SceneKit
import UIKit

/// Soft HT SoftCelerySeedCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCelerySeedCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCseBlooms(on: root)
        addCseStems(on: root)
        addCseLeaves(on: root)
        addCseBees(on: root)
        addCseDew(on: root)
        addCseGrass(on: root)
        addCseButterfly(on: root)
        addCseStone(on: root)
        addCseSoil(on: root)
        addCseCloth(on: root)
        addCseBase(on: root)
        addCseShadow(on: root)
        polishSoftCelerySeedCrestMaterials(on: root)
    }

    private static func addCseBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCseBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCseBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCelerySeedCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCseStems(on root: SCNNode) {
        if root.childNode(withName: "htCseStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCseStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCelerySeedCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCseLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCseLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCseLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCelerySeedCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCseBees(on root: SCNNode) {
        if root.childNode(withName: "htCseBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCseBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCelerySeedCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCseDew(on root: SCNNode) {
        if root.childNode(withName: "htCseDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCseDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCelerySeedCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCseGrass(on root: SCNNode) {
        if root.childNode(withName: "htCseGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCseGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCelerySeedCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCseButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCseButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCseButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCelerySeedCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCseStone(on root: SCNNode) {
        if root.childNode(withName: "htCseStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCseStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCelerySeedCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCseSoil(on root: SCNNode) {
        if root.childNode(withName: "htCseSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCseSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCelerySeedCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCseCloth(on root: SCNNode) {
        if root.childNode(withName: "htCseCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCseCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCelerySeedCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCseBase(on root: SCNNode) {
        if root.childNode(withName: "htCseBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCseBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCelerySeedCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCseShadow(on root: SCNNode) {
        if root.childNode(withName: "htCseShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCseShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCelerySeedCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCelerySeedCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
