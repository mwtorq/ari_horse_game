import SceneKit
import UIKit

/// Soft HT SoftHorsemintLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHorsemintLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addHmlBlooms(on: root)
        addHmlStems(on: root)
        addHmlLeaves(on: root)
        addHmlBees(on: root)
        addHmlDew(on: root)
        addHmlGrass(on: root)
        addHmlButterfly(on: root)
        addHmlStone(on: root)
        addHmlSoil(on: root)
        addHmlCloth(on: root)
        addHmlBase(on: root)
        addHmlShadow(on: root)
        polishSoftHorsemintLeafMaterials(on: root)
    }

    private static func addHmlBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHmlBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmlBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softHorsemintLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.51 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHmlStems(on root: SCNNode) {
        if root.childNode(withName: "htHmlStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmlStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softHorsemintLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.51 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHmlLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHmlLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmlLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softHorsemintLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.46)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHmlBees(on root: SCNNode) {
        if root.childNode(withName: "htHmlBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmlBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softHorsemintLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.61)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHmlDew(on root: SCNNode) {
        if root.childNode(withName: "htHmlDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmlDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softHorsemintLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.56)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHmlGrass(on root: SCNNode) {
        if root.childNode(withName: "htHmlGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmlGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softHorsemintLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.41)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHmlButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHmlButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmlButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softHorsemintLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.66)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHmlStone(on root: SCNNode) {
        if root.childNode(withName: "htHmlStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmlStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softHorsemintLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.66)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHmlSoil(on root: SCNNode) {
        if root.childNode(withName: "htHmlSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmlSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHorsemintLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.56)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHmlCloth(on root: SCNNode) {
        if root.childNode(withName: "htHmlCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmlCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHorsemintLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.56)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHmlBase(on root: SCNNode) {
        if root.childNode(withName: "htHmlBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmlBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHorsemintLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.56)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHmlShadow(on root: SCNNode) {
        if root.childNode(withName: "htHmlShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHmlShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softHorsemintLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.56)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHorsemintLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
