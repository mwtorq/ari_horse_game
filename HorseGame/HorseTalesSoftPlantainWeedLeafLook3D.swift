import SceneKit
import UIKit

/// Soft HT SoftPlantainWeedLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlantainWeedLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addPwlBlooms(on: root)
        addPwlStems(on: root)
        addPwlLeaves(on: root)
        addPwlBees(on: root)
        addPwlDew(on: root)
        addPwlGrass(on: root)
        addPwlButterfly(on: root)
        addPwlStone(on: root)
        addPwlSoil(on: root)
        addPwlCloth(on: root)
        addPwlBase(on: root)
        addPwlShadow(on: root)
        polishSoftPlantainWeedLeafMaterials(on: root)
    }

    private static func addPwlBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPwlBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwlBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlantainWeedLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.61 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPwlStems(on root: SCNNode) {
        if root.childNode(withName: "htPwlStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwlStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlantainWeedLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.61 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPwlLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPwlLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwlLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlantainWeedLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.56)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPwlBees(on root: SCNNode) {
        if root.childNode(withName: "htPwlBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwlBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlantainWeedLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.71)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPwlDew(on root: SCNNode) {
        if root.childNode(withName: "htPwlDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwlDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlantainWeedLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.66)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPwlGrass(on root: SCNNode) {
        if root.childNode(withName: "htPwlGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwlGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlantainWeedLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.51)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPwlButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPwlButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwlButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlantainWeedLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.76)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPwlStone(on root: SCNNode) {
        if root.childNode(withName: "htPwlStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwlStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlantainWeedLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.76)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPwlSoil(on root: SCNNode) {
        if root.childNode(withName: "htPwlSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwlSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPlantainWeedLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPwlCloth(on root: SCNNode) {
        if root.childNode(withName: "htPwlCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwlCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPlantainWeedLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPwlBase(on root: SCNNode) {
        if root.childNode(withName: "htPwlBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwlBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPlantainWeedLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPwlShadow(on root: SCNNode) {
        if root.childNode(withName: "htPwlShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPwlShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softPlantainWeedLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlantainWeedLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
