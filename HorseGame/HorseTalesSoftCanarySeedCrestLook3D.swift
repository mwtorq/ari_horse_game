import SceneKit
import UIKit

/// Soft HT SoftCanarySeedCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCanarySeedCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOhhBlooms(on: root)
        addOhhStems(on: root)
        addOhhLeaves(on: root)
        addOhhBees(on: root)
        addOhhDew(on: root)
        addOhhGrass(on: root)
        addOhhButterfly(on: root)
        addOhhStone(on: root)
        addOhhSoil(on: root)
        addOhhCloth(on: root)
        addOhhBase(on: root)
        addOhhShadow(on: root)
        polishSoftCanarySeedCrestMaterials(on: root)
    }

    private static func addOhhBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOhhBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOhhBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCanarySeedCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOhhStems(on root: SCNNode) {
        if root.childNode(withName: "htOhhStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOhhStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCanarySeedCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOhhLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOhhLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOhhLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCanarySeedCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOhhBees(on root: SCNNode) {
        if root.childNode(withName: "htOhhBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOhhBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCanarySeedCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOhhDew(on root: SCNNode) {
        if root.childNode(withName: "htOhhDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOhhDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCanarySeedCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOhhGrass(on root: SCNNode) {
        if root.childNode(withName: "htOhhGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOhhGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCanarySeedCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOhhButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOhhButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOhhButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCanarySeedCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOhhStone(on root: SCNNode) {
        if root.childNode(withName: "htOhhStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOhhStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCanarySeedCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOhhSoil(on root: SCNNode) {
        if root.childNode(withName: "htOhhSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOhhSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCanarySeedCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOhhCloth(on root: SCNNode) {
        if root.childNode(withName: "htOhhCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOhhCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCanarySeedCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOhhBase(on root: SCNNode) {
        if root.childNode(withName: "htOhhBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOhhBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCanarySeedCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOhhShadow(on root: SCNNode) {
        if root.childNode(withName: "htOhhShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOhhShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCanarySeedCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCanarySeedCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
