import SceneKit
import UIKit

/// Soft HT SoftBeeBalmLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBeeBalmLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addBblBlooms(on: root)
        addBblStems(on: root)
        addBblLeaves(on: root)
        addBblBees(on: root)
        addBblDew(on: root)
        addBblGrass(on: root)
        addBblButterfly(on: root)
        addBblStone(on: root)
        addBblSoil(on: root)
        addBblCloth(on: root)
        addBblBase(on: root)
        addBblShadow(on: root)
        polishSoftBeeBalmLeafMaterials(on: root)
    }

    private static func addBblBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBblBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBblBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBeeBalmLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBblStems(on root: SCNNode) {
        if root.childNode(withName: "htBblStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBblStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBeeBalmLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBblLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBblLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBblLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBeeBalmLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBblBees(on root: SCNNode) {
        if root.childNode(withName: "htBblBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBblBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBeeBalmLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBblDew(on root: SCNNode) {
        if root.childNode(withName: "htBblDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBblDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBeeBalmLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBblGrass(on root: SCNNode) {
        if root.childNode(withName: "htBblGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBblGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBeeBalmLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBblButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBblButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBblButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBeeBalmLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBblStone(on root: SCNNode) {
        if root.childNode(withName: "htBblStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBblStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBeeBalmLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBblSoil(on root: SCNNode) {
        if root.childNode(withName: "htBblSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBblSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBeeBalmLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBblCloth(on root: SCNNode) {
        if root.childNode(withName: "htBblCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBblCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBeeBalmLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBblBase(on root: SCNNode) {
        if root.childNode(withName: "htBblBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBblBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBeeBalmLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBblShadow(on root: SCNNode) {
        if root.childNode(withName: "htBblShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBblShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBeeBalmLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBeeBalmLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
