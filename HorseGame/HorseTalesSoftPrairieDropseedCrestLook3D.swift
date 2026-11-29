import SceneKit
import UIKit

/// Soft HT SoftPrairieDropseedCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPrairieDropseedCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPdtBlooms(on: root)
        addPdtStems(on: root)
        addPdtLeaves(on: root)
        addPdtBees(on: root)
        addPdtDew(on: root)
        addPdtGrass(on: root)
        addPdtButterfly(on: root)
        addPdtStone(on: root)
        addPdtSoil(on: root)
        addPdtCloth(on: root)
        addPdtBase(on: root)
        addPdtShadow(on: root)
        polishSoftPrairieDropseedCrestMaterials(on: root)
    }

    private static func addPdtBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPdtBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdtBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softPrairieDropseedCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPdtStems(on root: SCNNode) {
        if root.childNode(withName: "htPdtStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdtStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softPrairieDropseedCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPdtLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPdtLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdtLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softPrairieDropseedCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPdtBees(on root: SCNNode) {
        if root.childNode(withName: "htPdtBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdtBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softPrairieDropseedCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPdtDew(on root: SCNNode) {
        if root.childNode(withName: "htPdtDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdtDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softPrairieDropseedCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPdtGrass(on root: SCNNode) {
        if root.childNode(withName: "htPdtGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdtGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softPrairieDropseedCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPdtButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPdtButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdtButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softPrairieDropseedCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPdtStone(on root: SCNNode) {
        if root.childNode(withName: "htPdtStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdtStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softPrairieDropseedCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPdtSoil(on root: SCNNode) {
        if root.childNode(withName: "htPdtSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdtSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPrairieDropseedCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPdtCloth(on root: SCNNode) {
        if root.childNode(withName: "htPdtCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdtCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPrairieDropseedCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPdtBase(on root: SCNNode) {
        if root.childNode(withName: "htPdtBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdtBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPrairieDropseedCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPdtShadow(on root: SCNNode) {
        if root.childNode(withName: "htPdtShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPdtShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPrairieDropseedCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPrairieDropseedCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
