import SceneKit
import UIKit

/// Soft HT SoftHeleniumLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHeleniumLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addHllBlooms(on: root)
        addHllStems(on: root)
        addHllLeaves(on: root)
        addHllBees(on: root)
        addHllDew(on: root)
        addHllGrass(on: root)
        addHllButterfly(on: root)
        addHllStone(on: root)
        addHllSoil(on: root)
        addHllCloth(on: root)
        addHllBase(on: root)
        addHllShadow(on: root)
        polishSoftHeleniumLeafMaterials(on: root)
    }

    private static func addHllBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHllBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHllBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softHeleniumLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.50 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHllStems(on root: SCNNode) {
        if root.childNode(withName: "htHllStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHllStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softHeleniumLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.50 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHllLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHllLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHllLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softHeleniumLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.45)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHllBees(on root: SCNNode) {
        if root.childNode(withName: "htHllBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHllBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softHeleniumLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.60)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHllDew(on root: SCNNode) {
        if root.childNode(withName: "htHllDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHllDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softHeleniumLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.55)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHllGrass(on root: SCNNode) {
        if root.childNode(withName: "htHllGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHllGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softHeleniumLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.40)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHllButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHllButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHllButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softHeleniumLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHllStone(on root: SCNNode) {
        if root.childNode(withName: "htHllStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHllStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softHeleniumLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.65)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHllSoil(on root: SCNNode) {
        if root.childNode(withName: "htHllSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHllSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHeleniumLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHllCloth(on root: SCNNode) {
        if root.childNode(withName: "htHllCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHllCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHeleniumLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHllBase(on root: SCNNode) {
        if root.childNode(withName: "htHllBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHllBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHeleniumLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHllShadow(on root: SCNNode) {
        if root.childNode(withName: "htHllShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHllShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHeleniumLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHeleniumLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
