import SceneKit
import UIKit

/// Soft HT SoftCorianderSeedCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCorianderSeedCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCrsBlooms(on: root)
        addCrsStems(on: root)
        addCrsLeaves(on: root)
        addCrsBees(on: root)
        addCrsDew(on: root)
        addCrsGrass(on: root)
        addCrsButterfly(on: root)
        addCrsStone(on: root)
        addCrsSoil(on: root)
        addCrsCloth(on: root)
        addCrsBase(on: root)
        addCrsShadow(on: root)
        polishSoftCorianderSeedCrestMaterials(on: root)
    }

    private static func addCrsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCrsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrsBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softCorianderSeedCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCrsStems(on root: SCNNode) {
        if root.childNode(withName: "htCrsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrsStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softCorianderSeedCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCrsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCrsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrsLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softCorianderSeedCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCrsBees(on root: SCNNode) {
        if root.childNode(withName: "htCrsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrsBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softCorianderSeedCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCrsDew(on root: SCNNode) {
        if root.childNode(withName: "htCrsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrsDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softCorianderSeedCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCrsGrass(on root: SCNNode) {
        if root.childNode(withName: "htCrsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrsGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softCorianderSeedCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCrsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCrsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrsButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softCorianderSeedCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCrsStone(on root: SCNNode) {
        if root.childNode(withName: "htCrsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrsStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softCorianderSeedCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCrsSoil(on root: SCNNode) {
        if root.childNode(withName: "htCrsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrsSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCorianderSeedCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCrsCloth(on root: SCNNode) {
        if root.childNode(withName: "htCrsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrsCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCorianderSeedCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCrsBase(on root: SCNNode) {
        if root.childNode(withName: "htCrsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrsBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCorianderSeedCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCrsShadow(on root: SCNNode) {
        if root.childNode(withName: "htCrsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrsShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softCorianderSeedCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCorianderSeedCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
