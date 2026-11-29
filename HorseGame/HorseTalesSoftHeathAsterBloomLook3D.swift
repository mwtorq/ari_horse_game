import SceneKit
import UIKit

/// Soft HT SoftHeathAsterBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHeathAsterBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addHxbBlooms(on: root)
        addHxbStems(on: root)
        addHxbLeaves(on: root)
        addHxbBees(on: root)
        addHxbDew(on: root)
        addHxbGrass(on: root)
        addHxbButterfly(on: root)
        addHxbStone(on: root)
        addHxbSoil(on: root)
        addHxbCloth(on: root)
        addHxbBase(on: root)
        addHxbShadow(on: root)
        polishSoftHeathAsterBloomMaterials(on: root)
    }

    private static func addHxbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHxbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHxbBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softHeathAsterBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.52 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHxbStems(on root: SCNNode) {
        if root.childNode(withName: "htHxbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHxbStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softHeathAsterBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.52 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHxbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHxbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHxbLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softHeathAsterBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.47)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHxbBees(on root: SCNNode) {
        if root.childNode(withName: "htHxbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHxbBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softHeathAsterBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.62)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHxbDew(on root: SCNNode) {
        if root.childNode(withName: "htHxbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHxbDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softHeathAsterBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.57)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHxbGrass(on root: SCNNode) {
        if root.childNode(withName: "htHxbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHxbGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softHeathAsterBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.42)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHxbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHxbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHxbButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softHeathAsterBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.67)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHxbStone(on root: SCNNode) {
        if root.childNode(withName: "htHxbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHxbStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softHeathAsterBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.67)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHxbSoil(on root: SCNNode) {
        if root.childNode(withName: "htHxbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHxbSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHeathAsterBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHxbCloth(on root: SCNNode) {
        if root.childNode(withName: "htHxbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHxbCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHeathAsterBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHxbBase(on root: SCNNode) {
        if root.childNode(withName: "htHxbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHxbBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHeathAsterBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHxbShadow(on root: SCNNode) {
        if root.childNode(withName: "htHxbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHxbShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHeathAsterBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHeathAsterBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
