import SceneKit
import UIKit

/// Soft HT Turtlehead accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesTurtleheadLook3D {

    static func applyAll(on root: SCNNode) {
        addTthBlooms(on: root)
        addTthStems(on: root)
        addTthLeaves(on: root)
        addTthBees(on: root)
        addTthDew(on: root)
        addTthGrass(on: root)
        addTthButterfly(on: root)
        addTthStone(on: root)
        addTthSoil(on: root)
        addTthCloth(on: root)
        addTthBase(on: root)
        addTthShadow(on: root)
        polishTurtleheadMaterials(on: root)
    }

    private static func addTthBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTthBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTthBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.turtleheadBloom(index: i)
            b.position = SCNVector3(p.x + 0.65 + Float(i % 4) * 0.12, 0.16, p.z + -0.35 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTthStems(on root: SCNNode) {
        if root.childNode(withName: "htTthStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTthStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.turtleheadStem(index: i)
            st.position = SCNVector3(p.x + 0.65 + Float(i % 4) * 0.12, 0.08, p.z + -0.35 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTthLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTthLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTthLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.turtleheadLeaf(index: i)
            l.position = SCNVector3(p.x + 0.6 + Float(i) * 0.12, 0.19, p.z + -0.4)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTthBees(on root: SCNNode) {
        if root.childNode(withName: "htTthBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTthBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.turtleheadBee(index: i)
            b.position = SCNVector3(p.x + 0.75 + Float(i) * 0.12, 0.26, p.z + -0.25)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTthDew(on root: SCNNode) {
        if root.childNode(withName: "htTthDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTthDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.turtleheadDew(index: i)
            d.position = SCNVector3(p.x + 0.7 + Float(i) * 0.08, 0.09, p.z + -0.3)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTthGrass(on root: SCNNode) {
        if root.childNode(withName: "htTthGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTthGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.turtleheadGrass(index: i)
            g.position = SCNVector3(p.x + 0.55 + Float(i) * 0.1, 0.18, p.z + -0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTthButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTthButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTthButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.turtleheadButterfly(index: i)
            b.position = SCNVector3(p.x + 0.8 + Float(i) * 0.2, 0.32, p.z + -0.2)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTthStone(on root: SCNNode) {
        if root.childNode(withName: "htTthStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTthStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.turtleheadStone(index: i)
            st.position = SCNVector3(p.x + 0.5 + Float(i) * 0.18, 0.05, p.z + -0.2)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTthSoil(on root: SCNNode) {
        if root.childNode(withName: "htTthSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTthSoil"
        let p = WorldCoords3D.place(.beach)
        let so = GeometryKit3D.turtleheadSoil()
        so.position = SCNVector3(p.x + 0.8, 0.03, p.z + -0.3)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addTthCloth(on root: SCNNode) {
        if root.childNode(withName: "htTthCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTthCloth"
        let p = WorldCoords3D.place(.beach)
        let c = GeometryKit3D.turtleheadCloth()
        c.position = SCNVector3(p.x + 0.8, 0.04, p.z + -0.3)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addTthBase(on root: SCNNode) {
        if root.childNode(withName: "htTthBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTthBase"
        let p = WorldCoords3D.place(.beach)
        let b = GeometryKit3D.turtleheadBase()
        b.position = SCNVector3(p.x + 0.8, 0.01, p.z + -0.3)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addTthShadow(on root: SCNNode) {
        if root.childNode(withName: "htTthShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTthShadow"
        let p = WorldCoords3D.place(.beach)
        let sh = GeometryKit3D.turtleheadShadow()
        sh.position = SCNVector3(p.x + 0.8, 0.005, p.z + -0.3)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishTurtleheadMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
