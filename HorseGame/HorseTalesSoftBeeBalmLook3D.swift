import SceneKit
import UIKit

/// Soft HT SoftBeeBalm accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBeeBalmLook3D {

    static func applyAll(on root: SCNNode) {
        addBebBlooms(on: root)
        addBebStems(on: root)
        addBebLeaves(on: root)
        addBebBees(on: root)
        addBebDew(on: root)
        addBebGrass(on: root)
        addBebButterfly(on: root)
        addBebStone(on: root)
        addBebSoil(on: root)
        addBebCloth(on: root)
        addBebBase(on: root)
        addBebShadow(on: root)
        polishSoftBeeBalmMaterials(on: root)
    }

    private static func addBebBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBebBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBebBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBeeBalmBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBebStems(on root: SCNNode) {
        if root.childNode(withName: "htBebStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBebStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBeeBalmStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBebLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBebLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBebLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBeeBalmLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBebBees(on root: SCNNode) {
        if root.childNode(withName: "htBebBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBebBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBeeBalmBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBebDew(on root: SCNNode) {
        if root.childNode(withName: "htBebDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBebDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBeeBalmDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBebGrass(on root: SCNNode) {
        if root.childNode(withName: "htBebGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBebGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBeeBalmGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBebButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBebButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBebButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBeeBalmButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBebStone(on root: SCNNode) {
        if root.childNode(withName: "htBebStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBebStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBeeBalmStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBebSoil(on root: SCNNode) {
        if root.childNode(withName: "htBebSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBebSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBeeBalmSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBebCloth(on root: SCNNode) {
        if root.childNode(withName: "htBebCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBebCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBeeBalmCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBebBase(on root: SCNNode) {
        if root.childNode(withName: "htBebBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBebBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBeeBalmBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBebShadow(on root: SCNNode) {
        if root.childNode(withName: "htBebShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBebShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBeeBalmShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBeeBalmMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
