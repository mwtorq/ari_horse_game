import SceneKit
import UIKit

/// Soft HT SoftCatnipLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCatnipLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addCnlBlooms(on: root)
        addCnlStems(on: root)
        addCnlLeaves(on: root)
        addCnlBees(on: root)
        addCnlDew(on: root)
        addCnlGrass(on: root)
        addCnlButterfly(on: root)
        addCnlStone(on: root)
        addCnlSoil(on: root)
        addCnlCloth(on: root)
        addCnlBase(on: root)
        addCnlShadow(on: root)
        polishSoftCatnipLeafMaterials(on: root)
    }

    private static func addCnlBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCnlBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnlBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softCatnipLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCnlStems(on root: SCNNode) {
        if root.childNode(withName: "htCnlStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnlStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softCatnipLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCnlLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCnlLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnlLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softCatnipLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCnlBees(on root: SCNNode) {
        if root.childNode(withName: "htCnlBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnlBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softCatnipLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCnlDew(on root: SCNNode) {
        if root.childNode(withName: "htCnlDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnlDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softCatnipLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCnlGrass(on root: SCNNode) {
        if root.childNode(withName: "htCnlGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnlGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softCatnipLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCnlButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCnlButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnlButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softCatnipLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCnlStone(on root: SCNNode) {
        if root.childNode(withName: "htCnlStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnlStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softCatnipLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCnlSoil(on root: SCNNode) {
        if root.childNode(withName: "htCnlSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnlSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCatnipLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCnlCloth(on root: SCNNode) {
        if root.childNode(withName: "htCnlCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnlCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCatnipLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCnlBase(on root: SCNNode) {
        if root.childNode(withName: "htCnlBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnlBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCatnipLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCnlShadow(on root: SCNNode) {
        if root.childNode(withName: "htCnlShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCnlShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softCatnipLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCatnipLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
