import SceneKit
import UIKit

/// Soft HT SoftNeckCoverMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNeckCoverMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBTUBlooms(on: root)
        addBTUStems(on: root)
        addBTULeaves(on: root)
        addBTUBees(on: root)
        addBTUDew(on: root)
        addBTUGrass(on: root)
        addBTUButterfly(on: root)
        addBTUStone(on: root)
        addBTUSoil(on: root)
        addBTUCloth(on: root)
        addBTUBase(on: root)
        addBTUShadow(on: root)
        polishSoftNeckCoverMossCrestMaterials(on: root)
    }

    private static func addBTUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBTUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTUBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softNeckCoverMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTUStems(on root: SCNNode) {
        if root.childNode(withName: "htBTUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTUStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softNeckCoverMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBTULeaves(on root: SCNNode) {
        if root.childNode(withName: "htBTULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTULeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softNeckCoverMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBTUBees(on root: SCNNode) {
        if root.childNode(withName: "htBTUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTUBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softNeckCoverMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTUDew(on root: SCNNode) {
        if root.childNode(withName: "htBTUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTUDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softNeckCoverMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBTUGrass(on root: SCNNode) {
        if root.childNode(withName: "htBTUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTUGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softNeckCoverMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBTUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBTUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTUButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softNeckCoverMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTUStone(on root: SCNNode) {
        if root.childNode(withName: "htBTUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTUStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softNeckCoverMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBTUSoil(on root: SCNNode) {
        if root.childNode(withName: "htBTUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTUSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNeckCoverMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTUCloth(on root: SCNNode) {
        if root.childNode(withName: "htBTUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTUCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNeckCoverMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTUBase(on root: SCNNode) {
        if root.childNode(withName: "htBTUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTUBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNeckCoverMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTUShadow(on root: SCNNode) {
        if root.childNode(withName: "htBTUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTUShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softNeckCoverMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNeckCoverMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
