import SceneKit
import UIKit

/// Soft HT SoftFennelSeedCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFennelSeedCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFntBlooms(on: root)
        addFntStems(on: root)
        addFntLeaves(on: root)
        addFntBees(on: root)
        addFntDew(on: root)
        addFntGrass(on: root)
        addFntButterfly(on: root)
        addFntStone(on: root)
        addFntSoil(on: root)
        addFntCloth(on: root)
        addFntBase(on: root)
        addFntShadow(on: root)
        polishSoftFennelSeedCrestMaterials(on: root)
    }

    private static func addFntBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFntBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFntBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softFennelSeedCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFntStems(on root: SCNNode) {
        if root.childNode(withName: "htFntStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFntStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softFennelSeedCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFntLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFntLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFntLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softFennelSeedCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFntBees(on root: SCNNode) {
        if root.childNode(withName: "htFntBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFntBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softFennelSeedCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFntDew(on root: SCNNode) {
        if root.childNode(withName: "htFntDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFntDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softFennelSeedCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFntGrass(on root: SCNNode) {
        if root.childNode(withName: "htFntGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFntGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softFennelSeedCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFntButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFntButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFntButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softFennelSeedCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFntStone(on root: SCNNode) {
        if root.childNode(withName: "htFntStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFntStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softFennelSeedCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFntSoil(on root: SCNNode) {
        if root.childNode(withName: "htFntSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFntSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFennelSeedCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFntCloth(on root: SCNNode) {
        if root.childNode(withName: "htFntCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFntCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFennelSeedCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFntBase(on root: SCNNode) {
        if root.childNode(withName: "htFntBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFntBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFennelSeedCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFntShadow(on root: SCNNode) {
        if root.childNode(withName: "htFntShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFntShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softFennelSeedCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFennelSeedCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
