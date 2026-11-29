import SceneKit
import UIKit

/// Soft HT SoftKingbirdPerchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKingbirdPerchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBKYBlooms(on: root)
        addBKYStems(on: root)
        addBKYLeaves(on: root)
        addBKYBees(on: root)
        addBKYDew(on: root)
        addBKYGrass(on: root)
        addBKYButterfly(on: root)
        addBKYStone(on: root)
        addBKYSoil(on: root)
        addBKYCloth(on: root)
        addBKYBase(on: root)
        addBKYShadow(on: root)
        polishSoftKingbirdPerchMossCrestMaterials(on: root)
    }

    private static func addBKYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBKYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKYBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softKingbirdPerchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKYStems(on root: SCNNode) {
        if root.childNode(withName: "htBKYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKYStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softKingbirdPerchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBKYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBKYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKYLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softKingbirdPerchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBKYBees(on root: SCNNode) {
        if root.childNode(withName: "htBKYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKYBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softKingbirdPerchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKYDew(on root: SCNNode) {
        if root.childNode(withName: "htBKYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKYDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softKingbirdPerchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBKYGrass(on root: SCNNode) {
        if root.childNode(withName: "htBKYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKYGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softKingbirdPerchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBKYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBKYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKYButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softKingbirdPerchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBKYStone(on root: SCNNode) {
        if root.childNode(withName: "htBKYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKYStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softKingbirdPerchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBKYSoil(on root: SCNNode) {
        if root.childNode(withName: "htBKYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKYSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softKingbirdPerchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKYCloth(on root: SCNNode) {
        if root.childNode(withName: "htBKYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKYCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softKingbirdPerchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKYBase(on root: SCNNode) {
        if root.childNode(withName: "htBKYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKYBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softKingbirdPerchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBKYShadow(on root: SCNNode) {
        if root.childNode(withName: "htBKYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBKYShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softKingbirdPerchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKingbirdPerchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
