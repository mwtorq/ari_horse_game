import SceneKit
import UIKit

/// Soft HT SoftBlazingStarBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlazingStarBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addBzbBlooms(on: root)
        addBzbStems(on: root)
        addBzbLeaves(on: root)
        addBzbBees(on: root)
        addBzbDew(on: root)
        addBzbGrass(on: root)
        addBzbButterfly(on: root)
        addBzbStone(on: root)
        addBzbSoil(on: root)
        addBzbCloth(on: root)
        addBzbBase(on: root)
        addBzbShadow(on: root)
        polishSoftBlazingStarBloomMaterials(on: root)
    }

    private static func addBzbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBzbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBzbBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlazingStarBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.53 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBzbStems(on root: SCNNode) {
        if root.childNode(withName: "htBzbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBzbStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlazingStarBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.53 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBzbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBzbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBzbLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlazingStarBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.48)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBzbBees(on root: SCNNode) {
        if root.childNode(withName: "htBzbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBzbBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlazingStarBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.63)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBzbDew(on root: SCNNode) {
        if root.childNode(withName: "htBzbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBzbDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlazingStarBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.58)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBzbGrass(on root: SCNNode) {
        if root.childNode(withName: "htBzbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBzbGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlazingStarBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.43)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBzbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBzbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBzbButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlazingStarBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.68)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBzbStone(on root: SCNNode) {
        if root.childNode(withName: "htBzbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBzbStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlazingStarBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.68)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBzbSoil(on root: SCNNode) {
        if root.childNode(withName: "htBzbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBzbSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBlazingStarBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.58)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBzbCloth(on root: SCNNode) {
        if root.childNode(withName: "htBzbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBzbCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBlazingStarBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.58)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBzbBase(on root: SCNNode) {
        if root.childNode(withName: "htBzbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBzbBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBlazingStarBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.58)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBzbShadow(on root: SCNNode) {
        if root.childNode(withName: "htBzbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBzbShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBlazingStarBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.58)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlazingStarBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
