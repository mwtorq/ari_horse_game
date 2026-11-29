import SceneKit
import UIKit

/// Soft HT SoftTripodStandMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTripodStandMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCZUBlooms(on: root)
        addCZUStems(on: root)
        addCZULeaves(on: root)
        addCZUBees(on: root)
        addCZUDew(on: root)
        addCZUGrass(on: root)
        addCZUButterfly(on: root)
        addCZUStone(on: root)
        addCZUSoil(on: root)
        addCZUCloth(on: root)
        addCZUBase(on: root)
        addCZUShadow(on: root)
        polishSoftTripodStandMossCrestMaterials(on: root)
    }

    private static func addCZUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCZUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZUBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softTripodStandMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCZUStems(on root: SCNNode) {
        if root.childNode(withName: "htCZUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZUStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softTripodStandMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCZULeaves(on root: SCNNode) {
        if root.childNode(withName: "htCZULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZULeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softTripodStandMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCZUBees(on root: SCNNode) {
        if root.childNode(withName: "htCZUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZUBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softTripodStandMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCZUDew(on root: SCNNode) {
        if root.childNode(withName: "htCZUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZUDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softTripodStandMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCZUGrass(on root: SCNNode) {
        if root.childNode(withName: "htCZUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZUGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softTripodStandMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCZUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCZUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZUButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softTripodStandMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCZUStone(on root: SCNNode) {
        if root.childNode(withName: "htCZUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZUStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softTripodStandMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCZUSoil(on root: SCNNode) {
        if root.childNode(withName: "htCZUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZUSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTripodStandMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCZUCloth(on root: SCNNode) {
        if root.childNode(withName: "htCZUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZUCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTripodStandMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCZUBase(on root: SCNNode) {
        if root.childNode(withName: "htCZUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZUBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTripodStandMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCZUShadow(on root: SCNNode) {
        if root.childNode(withName: "htCZUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCZUShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softTripodStandMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTripodStandMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
