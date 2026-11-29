import SceneKit
import UIKit

/// Soft HT SoftNarrowleafLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNarrowleafLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addNllBlooms(on: root)
        addNllStems(on: root)
        addNllLeaves(on: root)
        addNllBees(on: root)
        addNllDew(on: root)
        addNllGrass(on: root)
        addNllButterfly(on: root)
        addNllStone(on: root)
        addNllSoil(on: root)
        addNllCloth(on: root)
        addNllBase(on: root)
        addNllShadow(on: root)
        polishSoftNarrowleafLeafMaterials(on: root)
    }

    private static func addNllBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNllBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNllBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softNarrowleafLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.47 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNllStems(on root: SCNNode) {
        if root.childNode(withName: "htNllStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNllStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softNarrowleafLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.47 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNllLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNllLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNllLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softNarrowleafLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.42)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNllBees(on root: SCNNode) {
        if root.childNode(withName: "htNllBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNllBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softNarrowleafLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.57)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNllDew(on root: SCNNode) {
        if root.childNode(withName: "htNllDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNllDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softNarrowleafLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.52)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNllGrass(on root: SCNNode) {
        if root.childNode(withName: "htNllGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNllGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softNarrowleafLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.37)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNllButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNllButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNllButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softNarrowleafLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.62)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNllStone(on root: SCNNode) {
        if root.childNode(withName: "htNllStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNllStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softNarrowleafLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.62)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNllSoil(on root: SCNNode) {
        if root.childNode(withName: "htNllSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNllSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNarrowleafLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNllCloth(on root: SCNNode) {
        if root.childNode(withName: "htNllCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNllCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNarrowleafLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNllBase(on root: SCNNode) {
        if root.childNode(withName: "htNllBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNllBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNarrowleafLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNllShadow(on root: SCNNode) {
        if root.childNode(withName: "htNllShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNllShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNarrowleafLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNarrowleafLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
