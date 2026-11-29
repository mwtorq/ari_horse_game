import SceneKit
import UIKit

/// Soft HT SoftPeppermintLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPeppermintLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addPmlBlooms(on: root)
        addPmlStems(on: root)
        addPmlLeaves(on: root)
        addPmlBees(on: root)
        addPmlDew(on: root)
        addPmlGrass(on: root)
        addPmlButterfly(on: root)
        addPmlStone(on: root)
        addPmlSoil(on: root)
        addPmlCloth(on: root)
        addPmlBase(on: root)
        addPmlShadow(on: root)
        polishSoftPeppermintLeafMaterials(on: root)
    }

    private static func addPmlBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPmlBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPmlBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPeppermintLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.54 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPmlStems(on root: SCNNode) {
        if root.childNode(withName: "htPmlStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPmlStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPeppermintLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.54 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPmlLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPmlLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPmlLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPeppermintLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.49)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPmlBees(on root: SCNNode) {
        if root.childNode(withName: "htPmlBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPmlBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPeppermintLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.64)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPmlDew(on root: SCNNode) {
        if root.childNode(withName: "htPmlDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPmlDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPeppermintLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.59)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPmlGrass(on root: SCNNode) {
        if root.childNode(withName: "htPmlGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPmlGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPeppermintLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.44)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPmlButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPmlButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPmlButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPeppermintLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.69)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPmlStone(on root: SCNNode) {
        if root.childNode(withName: "htPmlStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPmlStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPeppermintLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.69)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPmlSoil(on root: SCNNode) {
        if root.childNode(withName: "htPmlSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPmlSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPeppermintLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPmlCloth(on root: SCNNode) {
        if root.childNode(withName: "htPmlCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPmlCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPeppermintLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPmlBase(on root: SCNNode) {
        if root.childNode(withName: "htPmlBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPmlBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPeppermintLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPmlShadow(on root: SCNNode) {
        if root.childNode(withName: "htPmlShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPmlShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPeppermintLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.59)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPeppermintLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
