import SceneKit
import UIKit

/// Soft HT SoftSorrel accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSorrelLook3D {

    static func applyAll(on root: SCNNode) {
        addSsrBlooms(on: root)
        addSsrStems(on: root)
        addSsrLeaves(on: root)
        addSsrBees(on: root)
        addSsrDew(on: root)
        addSsrGrass(on: root)
        addSsrButterfly(on: root)
        addSsrStone(on: root)
        addSsrSoil(on: root)
        addSsrCloth(on: root)
        addSsrBase(on: root)
        addSsrShadow(on: root)
        polishSoftSorrelMaterials(on: root)
    }

    private static func addSsrBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSsrBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsrBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSorrelBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSsrStems(on root: SCNNode) {
        if root.childNode(withName: "htSsrStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsrStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSorrelStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSsrLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSsrLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsrLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSorrelLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSsrBees(on root: SCNNode) {
        if root.childNode(withName: "htSsrBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsrBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSorrelBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSsrDew(on root: SCNNode) {
        if root.childNode(withName: "htSsrDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsrDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSorrelDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSsrGrass(on root: SCNNode) {
        if root.childNode(withName: "htSsrGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsrGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSorrelGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSsrButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSsrButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsrButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSorrelButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSsrStone(on root: SCNNode) {
        if root.childNode(withName: "htSsrStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsrStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSorrelStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSsrSoil(on root: SCNNode) {
        if root.childNode(withName: "htSsrSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsrSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSorrelSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSsrCloth(on root: SCNNode) {
        if root.childNode(withName: "htSsrCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsrCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSorrelCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSsrBase(on root: SCNNode) {
        if root.childNode(withName: "htSsrBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsrBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSorrelBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSsrShadow(on root: SCNNode) {
        if root.childNode(withName: "htSsrShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSsrShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSorrelShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSorrelMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
