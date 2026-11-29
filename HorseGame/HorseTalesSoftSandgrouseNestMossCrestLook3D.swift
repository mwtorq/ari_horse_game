import SceneKit
import UIKit

/// Soft HT SoftSandgrouseNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSandgrouseNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBMUBlooms(on: root)
        addBMUStems(on: root)
        addBMULeaves(on: root)
        addBMUBees(on: root)
        addBMUDew(on: root)
        addBMUGrass(on: root)
        addBMUButterfly(on: root)
        addBMUStone(on: root)
        addBMUSoil(on: root)
        addBMUCloth(on: root)
        addBMUBase(on: root)
        addBMUShadow(on: root)
        polishSoftSandgrouseNestMossCrestMaterials(on: root)
    }

    private static func addBMUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBMUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMUBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softSandgrouseNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMUStems(on root: SCNNode) {
        if root.childNode(withName: "htBMUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMUStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softSandgrouseNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBMULeaves(on root: SCNNode) {
        if root.childNode(withName: "htBMULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMULeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softSandgrouseNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBMUBees(on root: SCNNode) {
        if root.childNode(withName: "htBMUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMUBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softSandgrouseNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMUDew(on root: SCNNode) {
        if root.childNode(withName: "htBMUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMUDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softSandgrouseNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBMUGrass(on root: SCNNode) {
        if root.childNode(withName: "htBMUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMUGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softSandgrouseNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBMUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBMUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMUButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softSandgrouseNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBMUStone(on root: SCNNode) {
        if root.childNode(withName: "htBMUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMUStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softSandgrouseNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBMUSoil(on root: SCNNode) {
        if root.childNode(withName: "htBMUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMUSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSandgrouseNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMUCloth(on root: SCNNode) {
        if root.childNode(withName: "htBMUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMUCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSandgrouseNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMUBase(on root: SCNNode) {
        if root.childNode(withName: "htBMUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMUBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSandgrouseNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBMUShadow(on root: SCNNode) {
        if root.childNode(withName: "htBMUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBMUShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSandgrouseNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSandgrouseNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
