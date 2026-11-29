import SceneKit
import UIKit

/// Soft HT SoftBurdockBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBurdockBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addBrbBlooms(on: root)
        addBrbStems(on: root)
        addBrbLeaves(on: root)
        addBrbBees(on: root)
        addBrbDew(on: root)
        addBrbGrass(on: root)
        addBrbButterfly(on: root)
        addBrbStone(on: root)
        addBrbSoil(on: root)
        addBrbCloth(on: root)
        addBrbBase(on: root)
        addBrbShadow(on: root)
        polishSoftBurdockBloomMaterials(on: root)
    }

    private static func addBrbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBrbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrbBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBurdockBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.46 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBrbStems(on root: SCNNode) {
        if root.childNode(withName: "htBrbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrbStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBurdockBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.46 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBrbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBrbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrbLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBurdockBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.41)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBrbBees(on root: SCNNode) {
        if root.childNode(withName: "htBrbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrbBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBurdockBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.56)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBrbDew(on root: SCNNode) {
        if root.childNode(withName: "htBrbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrbDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBurdockBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.51)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBrbGrass(on root: SCNNode) {
        if root.childNode(withName: "htBrbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrbGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBurdockBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.36)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBrbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBrbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrbButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBurdockBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.61)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBrbStone(on root: SCNNode) {
        if root.childNode(withName: "htBrbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrbStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBurdockBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.61)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBrbSoil(on root: SCNNode) {
        if root.childNode(withName: "htBrbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrbSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBurdockBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.51)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBrbCloth(on root: SCNNode) {
        if root.childNode(withName: "htBrbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrbCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBurdockBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.51)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBrbBase(on root: SCNNode) {
        if root.childNode(withName: "htBrbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrbBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBurdockBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.51)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBrbShadow(on root: SCNNode) {
        if root.childNode(withName: "htBrbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBrbShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBurdockBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.51)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBurdockBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
