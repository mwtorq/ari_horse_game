import SceneKit
import UIKit

/// Soft HT SoftSneezeweedBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSneezeweedBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addSzbBlooms(on: root)
        addSzbStems(on: root)
        addSzbLeaves(on: root)
        addSzbBees(on: root)
        addSzbDew(on: root)
        addSzbGrass(on: root)
        addSzbButterfly(on: root)
        addSzbStone(on: root)
        addSzbSoil(on: root)
        addSzbCloth(on: root)
        addSzbBase(on: root)
        addSzbShadow(on: root)
        polishSoftSneezeweedBloomMaterials(on: root)
    }

    private static func addSzbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSzbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSzbBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSneezeweedBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.46 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSzbStems(on root: SCNNode) {
        if root.childNode(withName: "htSzbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSzbStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSneezeweedBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.46 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSzbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSzbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSzbLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSneezeweedBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.41)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSzbBees(on root: SCNNode) {
        if root.childNode(withName: "htSzbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSzbBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSneezeweedBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.56)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSzbDew(on root: SCNNode) {
        if root.childNode(withName: "htSzbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSzbDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSneezeweedBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.51)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSzbGrass(on root: SCNNode) {
        if root.childNode(withName: "htSzbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSzbGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSneezeweedBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.36)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSzbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSzbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSzbButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSneezeweedBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.61)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSzbStone(on root: SCNNode) {
        if root.childNode(withName: "htSzbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSzbStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSneezeweedBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.61)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSzbSoil(on root: SCNNode) {
        if root.childNode(withName: "htSzbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSzbSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSneezeweedBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.51)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSzbCloth(on root: SCNNode) {
        if root.childNode(withName: "htSzbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSzbCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSneezeweedBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.51)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSzbBase(on root: SCNNode) {
        if root.childNode(withName: "htSzbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSzbBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSneezeweedBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.51)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSzbShadow(on root: SCNNode) {
        if root.childNode(withName: "htSzbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSzbShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSneezeweedBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.51)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSneezeweedBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
