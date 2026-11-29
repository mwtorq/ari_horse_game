import SceneKit
import UIKit

/// Soft HT SoftBurdockSeedBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBurdockSeedBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addBsbBlooms(on: root)
        addBsbStems(on: root)
        addBsbLeaves(on: root)
        addBsbBees(on: root)
        addBsbDew(on: root)
        addBsbGrass(on: root)
        addBsbButterfly(on: root)
        addBsbStone(on: root)
        addBsbSoil(on: root)
        addBsbCloth(on: root)
        addBsbBase(on: root)
        addBsbShadow(on: root)
        polishSoftBurdockSeedBloomMaterials(on: root)
    }

    private static func addBsbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBsbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsbBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBurdockSeedBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.61 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBsbStems(on root: SCNNode) {
        if root.childNode(withName: "htBsbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsbStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBurdockSeedBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.61 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBsbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBsbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsbLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBurdockSeedBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.56)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBsbBees(on root: SCNNode) {
        if root.childNode(withName: "htBsbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsbBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBurdockSeedBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.71)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBsbDew(on root: SCNNode) {
        if root.childNode(withName: "htBsbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsbDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBurdockSeedBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.66)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBsbGrass(on root: SCNNode) {
        if root.childNode(withName: "htBsbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsbGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBurdockSeedBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.51)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBsbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBsbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsbButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBurdockSeedBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.76)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBsbStone(on root: SCNNode) {
        if root.childNode(withName: "htBsbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsbStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBurdockSeedBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.76)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBsbSoil(on root: SCNNode) {
        if root.childNode(withName: "htBsbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsbSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBurdockSeedBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBsbCloth(on root: SCNNode) {
        if root.childNode(withName: "htBsbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsbCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBurdockSeedBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBsbBase(on root: SCNNode) {
        if root.childNode(withName: "htBsbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsbBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBurdockSeedBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBsbShadow(on root: SCNNode) {
        if root.childNode(withName: "htBsbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBsbShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBurdockSeedBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.66)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBurdockSeedBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
