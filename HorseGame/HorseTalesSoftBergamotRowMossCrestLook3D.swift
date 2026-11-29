import SceneKit
import UIKit

/// Soft HT SoftBergamotRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBergamotRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAGUBlooms(on: root)
        addAGUStems(on: root)
        addAGULeaves(on: root)
        addAGUBees(on: root)
        addAGUDew(on: root)
        addAGUGrass(on: root)
        addAGUButterfly(on: root)
        addAGUStone(on: root)
        addAGUSoil(on: root)
        addAGUCloth(on: root)
        addAGUBase(on: root)
        addAGUShadow(on: root)
        polishSoftBergamotRowMossCrestMaterials(on: root)
    }

    private static func addAGUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAGUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGUBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBergamotRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGUStems(on root: SCNNode) {
        if root.childNode(withName: "htAGUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGUStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBergamotRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAGULeaves(on root: SCNNode) {
        if root.childNode(withName: "htAGULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGULeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBergamotRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAGUBees(on root: SCNNode) {
        if root.childNode(withName: "htAGUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGUBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBergamotRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGUDew(on root: SCNNode) {
        if root.childNode(withName: "htAGUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGUDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBergamotRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAGUGrass(on root: SCNNode) {
        if root.childNode(withName: "htAGUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGUGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBergamotRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAGUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAGUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGUButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBergamotRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGUStone(on root: SCNNode) {
        if root.childNode(withName: "htAGUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGUStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBergamotRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAGUSoil(on root: SCNNode) {
        if root.childNode(withName: "htAGUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGUSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBergamotRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGUCloth(on root: SCNNode) {
        if root.childNode(withName: "htAGUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGUCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBergamotRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGUBase(on root: SCNNode) {
        if root.childNode(withName: "htAGUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGUBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBergamotRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGUShadow(on root: SCNNode) {
        if root.childNode(withName: "htAGUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGUShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBergamotRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBergamotRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
