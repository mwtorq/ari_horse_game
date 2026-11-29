import SceneKit
import UIKit

/// Soft HT SoftFreekeh accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFreekehLook3D {

    static func applyAll(on root: SCNNode) {
        addFrkBlooms(on: root)
        addFrkStems(on: root)
        addFrkLeaves(on: root)
        addFrkBees(on: root)
        addFrkDew(on: root)
        addFrkGrass(on: root)
        addFrkButterfly(on: root)
        addFrkStone(on: root)
        addFrkSoil(on: root)
        addFrkCloth(on: root)
        addFrkBase(on: root)
        addFrkShadow(on: root)
        polishSoftFreekehMaterials(on: root)
    }

    private static func addFrkBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFrkBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFrkBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFreekehBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFrkStems(on root: SCNNode) {
        if root.childNode(withName: "htFrkStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFrkStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFreekehStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFrkLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFrkLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFrkLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFreekehLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFrkBees(on root: SCNNode) {
        if root.childNode(withName: "htFrkBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFrkBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFreekehBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFrkDew(on root: SCNNode) {
        if root.childNode(withName: "htFrkDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFrkDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFreekehDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFrkGrass(on root: SCNNode) {
        if root.childNode(withName: "htFrkGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFrkGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFreekehGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFrkButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFrkButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFrkButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFreekehButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFrkStone(on root: SCNNode) {
        if root.childNode(withName: "htFrkStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFrkStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFreekehStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFrkSoil(on root: SCNNode) {
        if root.childNode(withName: "htFrkSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFrkSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFreekehSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFrkCloth(on root: SCNNode) {
        if root.childNode(withName: "htFrkCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFrkCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFreekehCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFrkBase(on root: SCNNode) {
        if root.childNode(withName: "htFrkBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFrkBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFreekehBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFrkShadow(on root: SCNNode) {
        if root.childNode(withName: "htFrkShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFrkShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFreekehShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFreekehMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
