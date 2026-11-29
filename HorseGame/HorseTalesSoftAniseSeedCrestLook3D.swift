import SceneKit
import UIKit

/// Soft HT SoftAniseSeedCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAniseSeedCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAsdBlooms(on: root)
        addAsdStems(on: root)
        addAsdLeaves(on: root)
        addAsdBees(on: root)
        addAsdDew(on: root)
        addAsdGrass(on: root)
        addAsdButterfly(on: root)
        addAsdStone(on: root)
        addAsdSoil(on: root)
        addAsdCloth(on: root)
        addAsdBase(on: root)
        addAsdShadow(on: root)
        polishSoftAniseSeedCrestMaterials(on: root)
    }

    private static func addAsdBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAsdBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsdBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softAniseSeedCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAsdStems(on root: SCNNode) {
        if root.childNode(withName: "htAsdStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsdStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softAniseSeedCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAsdLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAsdLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsdLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softAniseSeedCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAsdBees(on root: SCNNode) {
        if root.childNode(withName: "htAsdBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsdBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softAniseSeedCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAsdDew(on root: SCNNode) {
        if root.childNode(withName: "htAsdDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsdDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softAniseSeedCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAsdGrass(on root: SCNNode) {
        if root.childNode(withName: "htAsdGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsdGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softAniseSeedCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAsdButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAsdButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsdButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softAniseSeedCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAsdStone(on root: SCNNode) {
        if root.childNode(withName: "htAsdStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsdStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softAniseSeedCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAsdSoil(on root: SCNNode) {
        if root.childNode(withName: "htAsdSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsdSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAniseSeedCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAsdCloth(on root: SCNNode) {
        if root.childNode(withName: "htAsdCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsdCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAniseSeedCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAsdBase(on root: SCNNode) {
        if root.childNode(withName: "htAsdBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsdBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAniseSeedCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAsdShadow(on root: SCNNode) {
        if root.childNode(withName: "htAsdShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAsdShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAniseSeedCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAniseSeedCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
