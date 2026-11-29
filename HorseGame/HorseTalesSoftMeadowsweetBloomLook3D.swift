import SceneKit
import UIKit

/// Soft HT SoftMeadowsweetBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMeadowsweetBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addMsbBlooms(on: root)
        addMsbStems(on: root)
        addMsbLeaves(on: root)
        addMsbBees(on: root)
        addMsbDew(on: root)
        addMsbGrass(on: root)
        addMsbButterfly(on: root)
        addMsbStone(on: root)
        addMsbSoil(on: root)
        addMsbCloth(on: root)
        addMsbBase(on: root)
        addMsbShadow(on: root)
        polishSoftMeadowsweetBloomMaterials(on: root)
    }

    private static func addMsbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMsbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsbBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softMeadowsweetBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.59 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMsbStems(on root: SCNNode) {
        if root.childNode(withName: "htMsbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsbStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softMeadowsweetBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.59 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMsbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMsbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsbLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softMeadowsweetBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.54)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMsbBees(on root: SCNNode) {
        if root.childNode(withName: "htMsbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsbBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softMeadowsweetBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.69)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMsbDew(on root: SCNNode) {
        if root.childNode(withName: "htMsbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsbDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softMeadowsweetBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.64)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMsbGrass(on root: SCNNode) {
        if root.childNode(withName: "htMsbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsbGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softMeadowsweetBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.49)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMsbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMsbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsbButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softMeadowsweetBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.74)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMsbStone(on root: SCNNode) {
        if root.childNode(withName: "htMsbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsbStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softMeadowsweetBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.74)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMsbSoil(on root: SCNNode) {
        if root.childNode(withName: "htMsbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsbSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMeadowsweetBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMsbCloth(on root: SCNNode) {
        if root.childNode(withName: "htMsbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsbCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMeadowsweetBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMsbBase(on root: SCNNode) {
        if root.childNode(withName: "htMsbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsbBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMeadowsweetBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMsbShadow(on root: SCNNode) {
        if root.childNode(withName: "htMsbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMsbShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMeadowsweetBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMeadowsweetBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
