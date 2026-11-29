import SceneKit
import UIKit

/// Soft HT SoftDropseedCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDropseedCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDptBlooms(on: root)
        addDptStems(on: root)
        addDptLeaves(on: root)
        addDptBees(on: root)
        addDptDew(on: root)
        addDptGrass(on: root)
        addDptButterfly(on: root)
        addDptStone(on: root)
        addDptSoil(on: root)
        addDptCloth(on: root)
        addDptBase(on: root)
        addDptShadow(on: root)
        polishSoftDropseedCrestMaterials(on: root)
    }

    private static func addDptBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDptBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDptBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softDropseedCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDptStems(on root: SCNNode) {
        if root.childNode(withName: "htDptStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDptStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softDropseedCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDptLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDptLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDptLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softDropseedCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDptBees(on root: SCNNode) {
        if root.childNode(withName: "htDptBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDptBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softDropseedCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDptDew(on root: SCNNode) {
        if root.childNode(withName: "htDptDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDptDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softDropseedCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDptGrass(on root: SCNNode) {
        if root.childNode(withName: "htDptGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDptGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softDropseedCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDptButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDptButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDptButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softDropseedCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDptStone(on root: SCNNode) {
        if root.childNode(withName: "htDptStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDptStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softDropseedCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDptSoil(on root: SCNNode) {
        if root.childNode(withName: "htDptSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDptSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDropseedCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDptCloth(on root: SCNNode) {
        if root.childNode(withName: "htDptCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDptCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDropseedCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDptBase(on root: SCNNode) {
        if root.childNode(withName: "htDptBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDptBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDropseedCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDptShadow(on root: SCNNode) {
        if root.childNode(withName: "htDptShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDptShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softDropseedCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDropseedCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
