import SceneKit
import UIKit

/// Soft HT SoftTwistBitMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTwistBitMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDDUBlooms(on: root)
        addDDUStems(on: root)
        addDDULeaves(on: root)
        addDDUBees(on: root)
        addDDUDew(on: root)
        addDDUGrass(on: root)
        addDDUButterfly(on: root)
        addDDUStone(on: root)
        addDDUSoil(on: root)
        addDDUCloth(on: root)
        addDDUBase(on: root)
        addDDUShadow(on: root)
        polishSoftTwistBitMossCrestMaterials(on: root)
    }

    private static func addDDUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDDUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDUBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softTwistBitMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDUStems(on root: SCNNode) {
        if root.childNode(withName: "htDDUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDUStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softTwistBitMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDDULeaves(on root: SCNNode) {
        if root.childNode(withName: "htDDULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDULeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softTwistBitMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDDUBees(on root: SCNNode) {
        if root.childNode(withName: "htDDUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDUBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softTwistBitMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDUDew(on root: SCNNode) {
        if root.childNode(withName: "htDDUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDUDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softTwistBitMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDDUGrass(on root: SCNNode) {
        if root.childNode(withName: "htDDUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDUGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softTwistBitMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDDUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDDUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDUButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softTwistBitMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDDUStone(on root: SCNNode) {
        if root.childNode(withName: "htDDUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDUStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softTwistBitMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDDUSoil(on root: SCNNode) {
        if root.childNode(withName: "htDDUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDUSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTwistBitMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDUCloth(on root: SCNNode) {
        if root.childNode(withName: "htDDUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDUCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTwistBitMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDUBase(on root: SCNNode) {
        if root.childNode(withName: "htDDUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDUBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTwistBitMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDDUShadow(on root: SCNNode) {
        if root.childNode(withName: "htDDUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDDUShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTwistBitMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTwistBitMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
