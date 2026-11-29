import SceneKit
import UIKit

/// Soft HT SoftJackfruitRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJackfruitRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAMUBlooms(on: root)
        addAMUStems(on: root)
        addAMULeaves(on: root)
        addAMUBees(on: root)
        addAMUDew(on: root)
        addAMUGrass(on: root)
        addAMUButterfly(on: root)
        addAMUStone(on: root)
        addAMUSoil(on: root)
        addAMUCloth(on: root)
        addAMUBase(on: root)
        addAMUShadow(on: root)
        polishSoftJackfruitRowMossCrestMaterials(on: root)
    }

    private static func addAMUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAMUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMUBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softJackfruitRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMUStems(on root: SCNNode) {
        if root.childNode(withName: "htAMUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMUStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softJackfruitRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAMULeaves(on root: SCNNode) {
        if root.childNode(withName: "htAMULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMULeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softJackfruitRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAMUBees(on root: SCNNode) {
        if root.childNode(withName: "htAMUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMUBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softJackfruitRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMUDew(on root: SCNNode) {
        if root.childNode(withName: "htAMUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMUDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softJackfruitRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAMUGrass(on root: SCNNode) {
        if root.childNode(withName: "htAMUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMUGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softJackfruitRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAMUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAMUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMUButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softJackfruitRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAMUStone(on root: SCNNode) {
        if root.childNode(withName: "htAMUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMUStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softJackfruitRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAMUSoil(on root: SCNNode) {
        if root.childNode(withName: "htAMUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMUSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJackfruitRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMUCloth(on root: SCNNode) {
        if root.childNode(withName: "htAMUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMUCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJackfruitRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMUBase(on root: SCNNode) {
        if root.childNode(withName: "htAMUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMUBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJackfruitRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAMUShadow(on root: SCNNode) {
        if root.childNode(withName: "htAMUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAMUShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJackfruitRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJackfruitRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
