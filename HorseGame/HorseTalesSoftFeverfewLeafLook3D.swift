import SceneKit
import UIKit

/// Soft HT SoftFeverfewLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFeverfewLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addFflBlooms(on: root)
        addFflStems(on: root)
        addFflLeaves(on: root)
        addFflBees(on: root)
        addFflDew(on: root)
        addFflGrass(on: root)
        addFflButterfly(on: root)
        addFflStone(on: root)
        addFflSoil(on: root)
        addFflCloth(on: root)
        addFflBase(on: root)
        addFflShadow(on: root)
        polishSoftFeverfewLeafMaterials(on: root)
    }

    private static func addFflBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFflBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFflBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFeverfewLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.49 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFflStems(on root: SCNNode) {
        if root.childNode(withName: "htFflStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFflStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFeverfewLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.49 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFflLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFflLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFflLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFeverfewLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.44)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFflBees(on root: SCNNode) {
        if root.childNode(withName: "htFflBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFflBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFeverfewLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.59)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFflDew(on root: SCNNode) {
        if root.childNode(withName: "htFflDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFflDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFeverfewLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.54)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFflGrass(on root: SCNNode) {
        if root.childNode(withName: "htFflGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFflGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFeverfewLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.39)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFflButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFflButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFflButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFeverfewLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.64)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFflStone(on root: SCNNode) {
        if root.childNode(withName: "htFflStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFflStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFeverfewLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.64)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFflSoil(on root: SCNNode) {
        if root.childNode(withName: "htFflSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFflSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFeverfewLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.54)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFflCloth(on root: SCNNode) {
        if root.childNode(withName: "htFflCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFflCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFeverfewLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.54)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFflBase(on root: SCNNode) {
        if root.childNode(withName: "htFflBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFflBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFeverfewLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.54)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFflShadow(on root: SCNNode) {
        if root.childNode(withName: "htFflShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFflShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFeverfewLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.54)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFeverfewLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
