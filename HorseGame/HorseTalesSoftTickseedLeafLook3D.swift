import SceneKit
import UIKit

/// Soft HT SoftTickseedLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTickseedLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addTklBlooms(on: root)
        addTklStems(on: root)
        addTklLeaves(on: root)
        addTklBees(on: root)
        addTklDew(on: root)
        addTklGrass(on: root)
        addTklButterfly(on: root)
        addTklStone(on: root)
        addTklSoil(on: root)
        addTklCloth(on: root)
        addTklBase(on: root)
        addTklShadow(on: root)
        polishSoftTickseedLeafMaterials(on: root)
    }

    private static func addTklBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTklBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTklBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softTickseedLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.52 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTklStems(on root: SCNNode) {
        if root.childNode(withName: "htTklStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTklStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softTickseedLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.52 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTklLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTklLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTklLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softTickseedLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.47)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTklBees(on root: SCNNode) {
        if root.childNode(withName: "htTklBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTklBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softTickseedLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.62)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTklDew(on root: SCNNode) {
        if root.childNode(withName: "htTklDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTklDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softTickseedLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.57)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTklGrass(on root: SCNNode) {
        if root.childNode(withName: "htTklGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTklGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softTickseedLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.42)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTklButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTklButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTklButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softTickseedLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.67)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTklStone(on root: SCNNode) {
        if root.childNode(withName: "htTklStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTklStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softTickseedLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.67)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTklSoil(on root: SCNNode) {
        if root.childNode(withName: "htTklSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTklSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTickseedLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTklCloth(on root: SCNNode) {
        if root.childNode(withName: "htTklCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTklCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTickseedLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTklBase(on root: SCNNode) {
        if root.childNode(withName: "htTklBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTklBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTickseedLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTklShadow(on root: SCNNode) {
        if root.childNode(withName: "htTklShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTklShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTickseedLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTickseedLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
