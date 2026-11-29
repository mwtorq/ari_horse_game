import SceneKit
import UIKit

/// Soft HT SoftLemonVerbenaLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLemonVerbenaLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addLvlBlooms(on: root)
        addLvlStems(on: root)
        addLvlLeaves(on: root)
        addLvlBees(on: root)
        addLvlDew(on: root)
        addLvlGrass(on: root)
        addLvlButterfly(on: root)
        addLvlStone(on: root)
        addLvlSoil(on: root)
        addLvlCloth(on: root)
        addLvlBase(on: root)
        addLvlShadow(on: root)
        polishSoftLemonVerbenaLeafMaterials(on: root)
    }

    private static func addLvlBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLvlBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLvlBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softLemonVerbenaLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.58 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLvlStems(on root: SCNNode) {
        if root.childNode(withName: "htLvlStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLvlStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softLemonVerbenaLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.58 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLvlLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLvlLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLvlLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softLemonVerbenaLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.53)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLvlBees(on root: SCNNode) {
        if root.childNode(withName: "htLvlBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLvlBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softLemonVerbenaLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.68)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLvlDew(on root: SCNNode) {
        if root.childNode(withName: "htLvlDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLvlDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softLemonVerbenaLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.63)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLvlGrass(on root: SCNNode) {
        if root.childNode(withName: "htLvlGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLvlGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softLemonVerbenaLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.48)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLvlButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLvlButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLvlButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softLemonVerbenaLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.73)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLvlStone(on root: SCNNode) {
        if root.childNode(withName: "htLvlStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLvlStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softLemonVerbenaLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.73)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLvlSoil(on root: SCNNode) {
        if root.childNode(withName: "htLvlSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLvlSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLemonVerbenaLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLvlCloth(on root: SCNNode) {
        if root.childNode(withName: "htLvlCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLvlCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLemonVerbenaLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLvlBase(on root: SCNNode) {
        if root.childNode(withName: "htLvlBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLvlBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLemonVerbenaLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLvlShadow(on root: SCNNode) {
        if root.childNode(withName: "htLvlShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLvlShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softLemonVerbenaLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLemonVerbenaLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
