import SceneKit
import UIKit

/// Soft HT SoftPrairieSmokeBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPrairieSmokeBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addPsbBlooms(on: root)
        addPsbStems(on: root)
        addPsbLeaves(on: root)
        addPsbBees(on: root)
        addPsbDew(on: root)
        addPsbGrass(on: root)
        addPsbButterfly(on: root)
        addPsbStone(on: root)
        addPsbSoil(on: root)
        addPsbCloth(on: root)
        addPsbBase(on: root)
        addPsbShadow(on: root)
        polishSoftPrairieSmokeBloomMaterials(on: root)
    }

    private static func addPsbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPsbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsbBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPrairieSmokeBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.59 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPsbStems(on root: SCNNode) {
        if root.childNode(withName: "htPsbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsbStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPrairieSmokeBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.59 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPsbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPsbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsbLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPrairieSmokeBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.54)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPsbBees(on root: SCNNode) {
        if root.childNode(withName: "htPsbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsbBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPrairieSmokeBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.69)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPsbDew(on root: SCNNode) {
        if root.childNode(withName: "htPsbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsbDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPrairieSmokeBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.64)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPsbGrass(on root: SCNNode) {
        if root.childNode(withName: "htPsbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsbGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPrairieSmokeBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.49)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPsbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPsbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsbButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPrairieSmokeBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.74)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPsbStone(on root: SCNNode) {
        if root.childNode(withName: "htPsbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsbStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPrairieSmokeBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.74)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPsbSoil(on root: SCNNode) {
        if root.childNode(withName: "htPsbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsbSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPrairieSmokeBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPsbCloth(on root: SCNNode) {
        if root.childNode(withName: "htPsbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsbCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPrairieSmokeBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPsbBase(on root: SCNNode) {
        if root.childNode(withName: "htPsbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsbBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPrairieSmokeBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPsbShadow(on root: SCNNode) {
        if root.childNode(withName: "htPsbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPsbShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPrairieSmokeBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPrairieSmokeBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
