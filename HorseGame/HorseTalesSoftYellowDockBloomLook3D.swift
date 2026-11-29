import SceneKit
import UIKit

/// Soft HT SoftYellowDockBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftYellowDockBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addYdbBlooms(on: root)
        addYdbStems(on: root)
        addYdbLeaves(on: root)
        addYdbBees(on: root)
        addYdbDew(on: root)
        addYdbGrass(on: root)
        addYdbButterfly(on: root)
        addYdbStone(on: root)
        addYdbSoil(on: root)
        addYdbCloth(on: root)
        addYdbBase(on: root)
        addYdbShadow(on: root)
        polishSoftYellowDockBloomMaterials(on: root)
    }

    private static func addYdbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYdbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYdbBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softYellowDockBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYdbStems(on root: SCNNode) {
        if root.childNode(withName: "htYdbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYdbStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softYellowDockBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYdbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYdbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYdbLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softYellowDockBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYdbBees(on root: SCNNode) {
        if root.childNode(withName: "htYdbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYdbBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softYellowDockBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYdbDew(on root: SCNNode) {
        if root.childNode(withName: "htYdbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYdbDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softYellowDockBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYdbGrass(on root: SCNNode) {
        if root.childNode(withName: "htYdbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYdbGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softYellowDockBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYdbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYdbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYdbButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softYellowDockBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYdbStone(on root: SCNNode) {
        if root.childNode(withName: "htYdbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYdbStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softYellowDockBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYdbSoil(on root: SCNNode) {
        if root.childNode(withName: "htYdbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYdbSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softYellowDockBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYdbCloth(on root: SCNNode) {
        if root.childNode(withName: "htYdbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYdbCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softYellowDockBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYdbBase(on root: SCNNode) {
        if root.childNode(withName: "htYdbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYdbBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softYellowDockBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYdbShadow(on root: SCNNode) {
        if root.childNode(withName: "htYdbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYdbShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softYellowDockBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftYellowDockBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
