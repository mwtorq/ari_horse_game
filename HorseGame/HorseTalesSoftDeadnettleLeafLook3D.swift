import SceneKit
import UIKit

/// Soft HT SoftDeadnettleLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDeadnettleLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addDnlBlooms(on: root)
        addDnlStems(on: root)
        addDnlLeaves(on: root)
        addDnlBees(on: root)
        addDnlDew(on: root)
        addDnlGrass(on: root)
        addDnlButterfly(on: root)
        addDnlStone(on: root)
        addDnlSoil(on: root)
        addDnlCloth(on: root)
        addDnlBase(on: root)
        addDnlShadow(on: root)
        polishSoftDeadnettleLeafMaterials(on: root)
    }

    private static func addDnlBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDnlBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDnlBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDeadnettleLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.49 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDnlStems(on root: SCNNode) {
        if root.childNode(withName: "htDnlStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDnlStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDeadnettleLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.49 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDnlLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDnlLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDnlLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDeadnettleLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.44)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDnlBees(on root: SCNNode) {
        if root.childNode(withName: "htDnlBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDnlBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDeadnettleLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.59)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDnlDew(on root: SCNNode) {
        if root.childNode(withName: "htDnlDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDnlDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDeadnettleLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.54)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDnlGrass(on root: SCNNode) {
        if root.childNode(withName: "htDnlGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDnlGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDeadnettleLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.39)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDnlButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDnlButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDnlButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDeadnettleLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.64)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDnlStone(on root: SCNNode) {
        if root.childNode(withName: "htDnlStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDnlStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDeadnettleLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.64)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDnlSoil(on root: SCNNode) {
        if root.childNode(withName: "htDnlSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDnlSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDeadnettleLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.54)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDnlCloth(on root: SCNNode) {
        if root.childNode(withName: "htDnlCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDnlCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDeadnettleLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.54)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDnlBase(on root: SCNNode) {
        if root.childNode(withName: "htDnlBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDnlBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDeadnettleLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.54)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDnlShadow(on root: SCNNode) {
        if root.childNode(withName: "htDnlShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDnlShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDeadnettleLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.54)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDeadnettleLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
