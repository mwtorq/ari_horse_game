import SceneKit
import UIKit

/// Soft HT SoftHawkweedLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHawkweedLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addHwkBlooms(on: root)
        addHwkStems(on: root)
        addHwkLeaves(on: root)
        addHwkBees(on: root)
        addHwkDew(on: root)
        addHwkGrass(on: root)
        addHwkButterfly(on: root)
        addHwkStone(on: root)
        addHwkSoil(on: root)
        addHwkCloth(on: root)
        addHwkBase(on: root)
        addHwkShadow(on: root)
        polishSoftHawkweedLeafMaterials(on: root)
    }

    private static func addHwkBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHwkBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHwkBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHawkweedLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.56 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHwkStems(on root: SCNNode) {
        if root.childNode(withName: "htHwkStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHwkStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHawkweedLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.56 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHwkLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHwkLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHwkLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHawkweedLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.51)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHwkBees(on root: SCNNode) {
        if root.childNode(withName: "htHwkBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHwkBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHawkweedLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.66)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHwkDew(on root: SCNNode) {
        if root.childNode(withName: "htHwkDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHwkDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHawkweedLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.61)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHwkGrass(on root: SCNNode) {
        if root.childNode(withName: "htHwkGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHwkGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHawkweedLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.46)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHwkButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHwkButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHwkButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHawkweedLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.71)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHwkStone(on root: SCNNode) {
        if root.childNode(withName: "htHwkStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHwkStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHawkweedLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.71)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHwkSoil(on root: SCNNode) {
        if root.childNode(withName: "htHwkSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHwkSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHawkweedLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.61)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHwkCloth(on root: SCNNode) {
        if root.childNode(withName: "htHwkCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHwkCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHawkweedLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.61)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHwkBase(on root: SCNNode) {
        if root.childNode(withName: "htHwkBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHwkBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHawkweedLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.61)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHwkShadow(on root: SCNNode) {
        if root.childNode(withName: "htHwkShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHwkShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHawkweedLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.61)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHawkweedLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
