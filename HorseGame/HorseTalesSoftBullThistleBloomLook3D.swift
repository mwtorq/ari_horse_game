import SceneKit
import UIKit

/// Soft HT SoftBullThistleBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBullThistleBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addBtbBlooms(on: root)
        addBtbStems(on: root)
        addBtbLeaves(on: root)
        addBtbBees(on: root)
        addBtbDew(on: root)
        addBtbGrass(on: root)
        addBtbButterfly(on: root)
        addBtbStone(on: root)
        addBtbSoil(on: root)
        addBtbCloth(on: root)
        addBtbBase(on: root)
        addBtbShadow(on: root)
        polishSoftBullThistleBloomMaterials(on: root)
    }

    private static func addBtbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBtbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtbBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBullThistleBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.50 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBtbStems(on root: SCNNode) {
        if root.childNode(withName: "htBtbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtbStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBullThistleBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.50 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBtbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBtbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtbLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBullThistleBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.45)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBtbBees(on root: SCNNode) {
        if root.childNode(withName: "htBtbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtbBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBullThistleBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.60)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBtbDew(on root: SCNNode) {
        if root.childNode(withName: "htBtbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtbDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBullThistleBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.55)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBtbGrass(on root: SCNNode) {
        if root.childNode(withName: "htBtbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtbGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBullThistleBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.40)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBtbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBtbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtbButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBullThistleBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBtbStone(on root: SCNNode) {
        if root.childNode(withName: "htBtbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtbStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBullThistleBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.65)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBtbSoil(on root: SCNNode) {
        if root.childNode(withName: "htBtbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtbSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBullThistleBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBtbCloth(on root: SCNNode) {
        if root.childNode(withName: "htBtbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtbCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBullThistleBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBtbBase(on root: SCNNode) {
        if root.childNode(withName: "htBtbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtbBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBullThistleBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBtbShadow(on root: SCNNode) {
        if root.childNode(withName: "htBtbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBtbShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBullThistleBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.55)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBullThistleBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
