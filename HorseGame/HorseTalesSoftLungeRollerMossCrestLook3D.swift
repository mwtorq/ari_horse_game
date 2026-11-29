import SceneKit
import UIKit

/// Soft HT SoftLungeRollerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLungeRollerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBWYBlooms(on: root)
        addBWYStems(on: root)
        addBWYLeaves(on: root)
        addBWYBees(on: root)
        addBWYDew(on: root)
        addBWYGrass(on: root)
        addBWYButterfly(on: root)
        addBWYStone(on: root)
        addBWYSoil(on: root)
        addBWYCloth(on: root)
        addBWYBase(on: root)
        addBWYShadow(on: root)
        polishSoftLungeRollerMossCrestMaterials(on: root)
    }

    private static func addBWYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBWYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWYBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLungeRollerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWYStems(on root: SCNNode) {
        if root.childNode(withName: "htBWYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWYStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLungeRollerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBWYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBWYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWYLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLungeRollerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBWYBees(on root: SCNNode) {
        if root.childNode(withName: "htBWYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWYBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLungeRollerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWYDew(on root: SCNNode) {
        if root.childNode(withName: "htBWYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWYDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLungeRollerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBWYGrass(on root: SCNNode) {
        if root.childNode(withName: "htBWYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWYGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLungeRollerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBWYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBWYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWYButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLungeRollerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWYStone(on root: SCNNode) {
        if root.childNode(withName: "htBWYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWYStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLungeRollerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBWYSoil(on root: SCNNode) {
        if root.childNode(withName: "htBWYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWYSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLungeRollerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWYCloth(on root: SCNNode) {
        if root.childNode(withName: "htBWYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWYCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLungeRollerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWYBase(on root: SCNNode) {
        if root.childNode(withName: "htBWYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWYBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLungeRollerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWYShadow(on root: SCNNode) {
        if root.childNode(withName: "htBWYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWYShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLungeRollerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLungeRollerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
