import SceneKit
import UIKit

/// Soft HT SoftSerbianTumblerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSerbianTumblerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBRBBlooms(on: root)
        addBRBStems(on: root)
        addBRBLeaves(on: root)
        addBRBBees(on: root)
        addBRBDew(on: root)
        addBRBGrass(on: root)
        addBRBButterfly(on: root)
        addBRBStone(on: root)
        addBRBSoil(on: root)
        addBRBCloth(on: root)
        addBRBBase(on: root)
        addBRBShadow(on: root)
        polishSoftSerbianTumblerMossCrestMaterials(on: root)
    }

    private static func addBRBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBRBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRBBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softSerbianTumblerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRBStems(on root: SCNNode) {
        if root.childNode(withName: "htBRBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRBStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softSerbianTumblerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBRBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBRBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRBLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softSerbianTumblerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBRBBees(on root: SCNNode) {
        if root.childNode(withName: "htBRBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRBBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softSerbianTumblerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRBDew(on root: SCNNode) {
        if root.childNode(withName: "htBRBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRBDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softSerbianTumblerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBRBGrass(on root: SCNNode) {
        if root.childNode(withName: "htBRBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRBGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softSerbianTumblerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBRBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBRBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRBButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softSerbianTumblerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRBStone(on root: SCNNode) {
        if root.childNode(withName: "htBRBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRBStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softSerbianTumblerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBRBSoil(on root: SCNNode) {
        if root.childNode(withName: "htBRBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRBSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSerbianTumblerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRBCloth(on root: SCNNode) {
        if root.childNode(withName: "htBRBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRBCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSerbianTumblerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRBBase(on root: SCNNode) {
        if root.childNode(withName: "htBRBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRBBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSerbianTumblerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRBShadow(on root: SCNNode) {
        if root.childNode(withName: "htBRBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRBShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softSerbianTumblerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSerbianTumblerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
