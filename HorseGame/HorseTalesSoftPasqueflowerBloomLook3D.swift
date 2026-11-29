import SceneKit
import UIKit

/// Soft HT SoftPasqueflowerBloom accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPasqueflowerBloomLook3D {

    static func applyAll(on root: SCNNode) {
        addPqbBlooms(on: root)
        addPqbStems(on: root)
        addPqbLeaves(on: root)
        addPqbBees(on: root)
        addPqbDew(on: root)
        addPqbGrass(on: root)
        addPqbButterfly(on: root)
        addPqbStone(on: root)
        addPqbSoil(on: root)
        addPqbCloth(on: root)
        addPqbBase(on: root)
        addPqbShadow(on: root)
        polishSoftPasqueflowerBloomMaterials(on: root)
    }

    private static func addPqbBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPqbBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqbBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPasqueflowerBloomBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.47 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPqbStems(on root: SCNNode) {
        if root.childNode(withName: "htPqbStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqbStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPasqueflowerBloomStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.47 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPqbLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPqbLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqbLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPasqueflowerBloomLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.42)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPqbBees(on root: SCNNode) {
        if root.childNode(withName: "htPqbBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqbBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPasqueflowerBloomBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.57)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPqbDew(on root: SCNNode) {
        if root.childNode(withName: "htPqbDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqbDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPasqueflowerBloomDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.52)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPqbGrass(on root: SCNNode) {
        if root.childNode(withName: "htPqbGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqbGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPasqueflowerBloomGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.37)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPqbButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPqbButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqbButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPasqueflowerBloomButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.62)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPqbStone(on root: SCNNode) {
        if root.childNode(withName: "htPqbStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqbStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPasqueflowerBloomStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.62)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPqbSoil(on root: SCNNode) {
        if root.childNode(withName: "htPqbSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqbSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPasqueflowerBloomSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPqbCloth(on root: SCNNode) {
        if root.childNode(withName: "htPqbCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqbCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPasqueflowerBloomCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPqbBase(on root: SCNNode) {
        if root.childNode(withName: "htPqbBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqbBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPasqueflowerBloomBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPqbShadow(on root: SCNNode) {
        if root.childNode(withName: "htPqbShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPqbShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPasqueflowerBloomShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPasqueflowerBloomMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
