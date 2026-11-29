import SceneKit
import UIKit

/// Soft HT SoftThistleBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThistleBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addThbBlooms(on: root)
        addThbStems(on: root)
        addThbLeaves(on: root)
        addThbBees(on: root)
        addThbDew(on: root)
        addThbGrass(on: root)
        addThbButterfly(on: root)
        addThbStone(on: root)
        addThbSoil(on: root)
        addThbCloth(on: root)
        addThbBase(on: root)
        addThbShadow(on: root)
        polishSoftThistleBloomMaterials(on: root)
    }

    private static func addThbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htThbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThbBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softThistleBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addThbStems(on root: SCNNode) {
        if root.childNode(withName: "htThbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThbStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softThistleBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addThbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htThbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThbLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softThistleBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addThbBees(on root: SCNNode) {
        if root.childNode(withName: "htThbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThbBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softThistleBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addThbDew(on root: SCNNode) {
        if root.childNode(withName: "htThbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThbDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softThistleBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addThbGrass(on root: SCNNode) {
        if root.childNode(withName: "htThbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThbGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softThistleBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addThbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htThbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThbButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softThistleBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addThbStone(on root: SCNNode) {
        if root.childNode(withName: "htThbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThbStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softThistleBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addThbSoil(on root: SCNNode) {
        if root.childNode(withName: "htThbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThbSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softThistleBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addThbCloth(on root: SCNNode) {
        if root.childNode(withName: "htThbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThbCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softThistleBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addThbBase(on root: SCNNode) {
        if root.childNode(withName: "htThbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThbBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softThistleBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addThbShadow(on root: SCNNode) {
        if root.childNode(withName: "htThbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htThbShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softThistleBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThistleBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
