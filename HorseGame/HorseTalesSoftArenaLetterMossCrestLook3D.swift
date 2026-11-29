import SceneKit
import UIKit

/// Soft HT SoftArenaLetterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftArenaLetterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAZUBlooms(on: root)
        addAZUStems(on: root)
        addAZULeaves(on: root)
        addAZUBees(on: root)
        addAZUDew(on: root)
        addAZUGrass(on: root)
        addAZUButterfly(on: root)
        addAZUStone(on: root)
        addAZUSoil(on: root)
        addAZUCloth(on: root)
        addAZUBase(on: root)
        addAZUShadow(on: root)
        polishSoftArenaLetterMossCrestMaterials(on: root)
    }

    private static func addAZUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAZUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZUBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softArenaLetterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZUStems(on root: SCNNode) {
        if root.childNode(withName: "htAZUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZUStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softArenaLetterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAZULeaves(on root: SCNNode) {
        if root.childNode(withName: "htAZULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZULeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softArenaLetterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAZUBees(on root: SCNNode) {
        if root.childNode(withName: "htAZUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZUBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softArenaLetterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZUDew(on root: SCNNode) {
        if root.childNode(withName: "htAZUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZUDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softArenaLetterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAZUGrass(on root: SCNNode) {
        if root.childNode(withName: "htAZUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZUGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softArenaLetterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAZUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAZUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZUButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softArenaLetterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZUStone(on root: SCNNode) {
        if root.childNode(withName: "htAZUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZUStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softArenaLetterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAZUSoil(on root: SCNNode) {
        if root.childNode(withName: "htAZUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZUSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softArenaLetterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZUCloth(on root: SCNNode) {
        if root.childNode(withName: "htAZUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZUCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softArenaLetterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZUBase(on root: SCNNode) {
        if root.childNode(withName: "htAZUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZUBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softArenaLetterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZUShadow(on root: SCNNode) {
        if root.childNode(withName: "htAZUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZUShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softArenaLetterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftArenaLetterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
