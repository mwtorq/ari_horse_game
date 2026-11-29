import SceneKit
import UIKit

/// Soft HT SoftFalseIndigoLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFalseIndigoLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addFnlBlooms(on: root)
        addFnlStems(on: root)
        addFnlLeaves(on: root)
        addFnlBees(on: root)
        addFnlDew(on: root)
        addFnlGrass(on: root)
        addFnlButterfly(on: root)
        addFnlStone(on: root)
        addFnlSoil(on: root)
        addFnlCloth(on: root)
        addFnlBase(on: root)
        addFnlShadow(on: root)
        polishSoftFalseIndigoLeafMaterials(on: root)
    }

    private static func addFnlBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFnlBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFnlBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFalseIndigoLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.58 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFnlStems(on root: SCNNode) {
        if root.childNode(withName: "htFnlStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFnlStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFalseIndigoLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.58 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFnlLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFnlLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFnlLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFalseIndigoLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.53)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFnlBees(on root: SCNNode) {
        if root.childNode(withName: "htFnlBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFnlBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFalseIndigoLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.68)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFnlDew(on root: SCNNode) {
        if root.childNode(withName: "htFnlDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFnlDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFalseIndigoLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.63)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFnlGrass(on root: SCNNode) {
        if root.childNode(withName: "htFnlGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFnlGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFalseIndigoLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.48)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFnlButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFnlButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFnlButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFalseIndigoLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.73)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFnlStone(on root: SCNNode) {
        if root.childNode(withName: "htFnlStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFnlStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFalseIndigoLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.73)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFnlSoil(on root: SCNNode) {
        if root.childNode(withName: "htFnlSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFnlSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFalseIndigoLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFnlCloth(on root: SCNNode) {
        if root.childNode(withName: "htFnlCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFnlCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFalseIndigoLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFnlBase(on root: SCNNode) {
        if root.childNode(withName: "htFnlBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFnlBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFalseIndigoLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFnlShadow(on root: SCNNode) {
        if root.childNode(withName: "htFnlShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFnlShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFalseIndigoLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFalseIndigoLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
