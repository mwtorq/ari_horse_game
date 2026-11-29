import SceneKit
import UIKit

/// Soft HT SoftGroundselLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGroundselLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addGslBlooms(on: root)
        addGslStems(on: root)
        addGslLeaves(on: root)
        addGslBees(on: root)
        addGslDew(on: root)
        addGslGrass(on: root)
        addGslButterfly(on: root)
        addGslStone(on: root)
        addGslSoil(on: root)
        addGslCloth(on: root)
        addGslBase(on: root)
        addGslShadow(on: root)
        polishSoftGroundselLeafMaterials(on: root)
    }

    private static func addGslBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGslBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGslBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGroundselLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.46 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGslStems(on root: SCNNode) {
        if root.childNode(withName: "htGslStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGslStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGroundselLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.46 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGslLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGslLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGslLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGroundselLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.41)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGslBees(on root: SCNNode) {
        if root.childNode(withName: "htGslBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGslBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGroundselLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.56)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGslDew(on root: SCNNode) {
        if root.childNode(withName: "htGslDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGslDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGroundselLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.51)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGslGrass(on root: SCNNode) {
        if root.childNode(withName: "htGslGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGslGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGroundselLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.36)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGslButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGslButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGslButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGroundselLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.61)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGslStone(on root: SCNNode) {
        if root.childNode(withName: "htGslStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGslStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGroundselLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.61)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGslSoil(on root: SCNNode) {
        if root.childNode(withName: "htGslSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGslSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGroundselLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.51)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGslCloth(on root: SCNNode) {
        if root.childNode(withName: "htGslCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGslCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGroundselLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.51)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGslBase(on root: SCNNode) {
        if root.childNode(withName: "htGslBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGslBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGroundselLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.51)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGslShadow(on root: SCNNode) {
        if root.childNode(withName: "htGslShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGslShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softGroundselLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.51)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGroundselLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
