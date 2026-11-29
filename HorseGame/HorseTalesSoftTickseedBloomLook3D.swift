import SceneKit
import UIKit

/// Soft HT SoftTickseedBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTickseedBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addTkbBlooms(on: root)
        addTkbStems(on: root)
        addTkbLeaves(on: root)
        addTkbBees(on: root)
        addTkbDew(on: root)
        addTkbGrass(on: root)
        addTkbButterfly(on: root)
        addTkbStone(on: root)
        addTkbSoil(on: root)
        addTkbCloth(on: root)
        addTkbBase(on: root)
        addTkbShadow(on: root)
        polishSoftTickseedBloomMaterials(on: root)
    }

    private static func addTkbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTkbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkbBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softTickseedBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTkbStems(on root: SCNNode) {
        if root.childNode(withName: "htTkbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkbStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softTickseedBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTkbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTkbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkbLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softTickseedBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTkbBees(on root: SCNNode) {
        if root.childNode(withName: "htTkbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkbBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softTickseedBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTkbDew(on root: SCNNode) {
        if root.childNode(withName: "htTkbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkbDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softTickseedBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTkbGrass(on root: SCNNode) {
        if root.childNode(withName: "htTkbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkbGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softTickseedBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTkbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTkbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkbButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softTickseedBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTkbStone(on root: SCNNode) {
        if root.childNode(withName: "htTkbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkbStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softTickseedBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTkbSoil(on root: SCNNode) {
        if root.childNode(withName: "htTkbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkbSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTickseedBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTkbCloth(on root: SCNNode) {
        if root.childNode(withName: "htTkbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkbCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTickseedBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTkbBase(on root: SCNNode) {
        if root.childNode(withName: "htTkbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkbBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTickseedBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTkbShadow(on root: SCNNode) {
        if root.childNode(withName: "htTkbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTkbShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTickseedBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTickseedBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
