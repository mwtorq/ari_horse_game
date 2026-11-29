import SceneKit
import UIKit

/// Soft HT SoftDenseBlazingLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDenseBlazingLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addDblBlooms(on: root)
        addDblStems(on: root)
        addDblLeaves(on: root)
        addDblBees(on: root)
        addDblDew(on: root)
        addDblGrass(on: root)
        addDblButterfly(on: root)
        addDblStone(on: root)
        addDblSoil(on: root)
        addDblCloth(on: root)
        addDblBase(on: root)
        addDblShadow(on: root)
        polishSoftDenseBlazingLeafMaterials(on: root)
    }

    private static func addDblBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDblBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDblBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softDenseBlazingLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.58 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDblStems(on root: SCNNode) {
        if root.childNode(withName: "htDblStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDblStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softDenseBlazingLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.58 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDblLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDblLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDblLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softDenseBlazingLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.53)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDblBees(on root: SCNNode) {
        if root.childNode(withName: "htDblBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDblBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softDenseBlazingLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.68)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDblDew(on root: SCNNode) {
        if root.childNode(withName: "htDblDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDblDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softDenseBlazingLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.63)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDblGrass(on root: SCNNode) {
        if root.childNode(withName: "htDblGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDblGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softDenseBlazingLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.48)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDblButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDblButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDblButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softDenseBlazingLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.73)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDblStone(on root: SCNNode) {
        if root.childNode(withName: "htDblStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDblStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softDenseBlazingLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.73)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDblSoil(on root: SCNNode) {
        if root.childNode(withName: "htDblSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDblSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDenseBlazingLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDblCloth(on root: SCNNode) {
        if root.childNode(withName: "htDblCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDblCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDenseBlazingLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDblBase(on root: SCNNode) {
        if root.childNode(withName: "htDblBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDblBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDenseBlazingLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDblShadow(on root: SCNNode) {
        if root.childNode(withName: "htDblShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDblShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDenseBlazingLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.63)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDenseBlazingLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
