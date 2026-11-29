import SceneKit
import UIKit

/// Soft HT SoftTickseedCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTickseedCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTkxBlooms(on: root)
        addTkxStems(on: root)
        addTkxLeaves(on: root)
        addTkxBees(on: root)
        addTkxDew(on: root)
        addTkxGrass(on: root)
        addTkxButterfly(on: root)
        addTkxStone(on: root)
        addTkxSoil(on: root)
        addTkxCloth(on: root)
        addTkxBase(on: root)
        addTkxShadow(on: root)
        polishSoftTickseedCrestMaterials(on: root)
    }

    private static func addTkxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTkxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkxBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softTickseedCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTkxStems(on root: SCNNode) {
        if root.childNode(withName: "htTkxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkxStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softTickseedCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTkxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTkxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkxLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softTickseedCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTkxBees(on root: SCNNode) {
        if root.childNode(withName: "htTkxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkxBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softTickseedCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTkxDew(on root: SCNNode) {
        if root.childNode(withName: "htTkxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkxDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softTickseedCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTkxGrass(on root: SCNNode) {
        if root.childNode(withName: "htTkxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkxGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softTickseedCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTkxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTkxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkxButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softTickseedCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTkxStone(on root: SCNNode) {
        if root.childNode(withName: "htTkxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkxStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softTickseedCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTkxSoil(on root: SCNNode) {
        if root.childNode(withName: "htTkxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkxSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTickseedCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTkxCloth(on root: SCNNode) {
        if root.childNode(withName: "htTkxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkxCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTickseedCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTkxBase(on root: SCNNode) {
        if root.childNode(withName: "htTkxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkxBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTickseedCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTkxShadow(on root: SCNNode) {
        if root.childNode(withName: "htTkxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkxShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTickseedCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTickseedCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
