import SceneKit
import UIKit

/// Soft HT SoftEchinaceaBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEchinaceaBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addEcbBlooms(on: root)
        addEcbStems(on: root)
        addEcbLeaves(on: root)
        addEcbBees(on: root)
        addEcbDew(on: root)
        addEcbGrass(on: root)
        addEcbButterfly(on: root)
        addEcbStone(on: root)
        addEcbSoil(on: root)
        addEcbCloth(on: root)
        addEcbBase(on: root)
        addEcbShadow(on: root)
        polishSoftEchinaceaBloomMaterials(on: root)
    }

    private static func addEcbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEcbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEcbBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softEchinaceaBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.52 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEcbStems(on root: SCNNode) {
        if root.childNode(withName: "htEcbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEcbStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softEchinaceaBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.52 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEcbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEcbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEcbLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softEchinaceaBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.47)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEcbBees(on root: SCNNode) {
        if root.childNode(withName: "htEcbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEcbBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softEchinaceaBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.62)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEcbDew(on root: SCNNode) {
        if root.childNode(withName: "htEcbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEcbDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softEchinaceaBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.57)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEcbGrass(on root: SCNNode) {
        if root.childNode(withName: "htEcbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEcbGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softEchinaceaBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.42)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEcbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEcbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEcbButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softEchinaceaBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.67)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEcbStone(on root: SCNNode) {
        if root.childNode(withName: "htEcbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEcbStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softEchinaceaBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.67)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEcbSoil(on root: SCNNode) {
        if root.childNode(withName: "htEcbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEcbSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEchinaceaBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEcbCloth(on root: SCNNode) {
        if root.childNode(withName: "htEcbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEcbCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEchinaceaBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEcbBase(on root: SCNNode) {
        if root.childNode(withName: "htEcbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEcbBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEchinaceaBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEcbShadow(on root: SCNNode) {
        if root.childNode(withName: "htEcbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEcbShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEchinaceaBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.57)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEchinaceaBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
