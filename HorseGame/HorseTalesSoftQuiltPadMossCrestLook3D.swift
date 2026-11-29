import SceneKit
import UIKit

/// Soft HT SoftQuiltPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftQuiltPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBDKBlooms(on: root)
        addBDKStems(on: root)
        addBDKLeaves(on: root)
        addBDKBees(on: root)
        addBDKDew(on: root)
        addBDKGrass(on: root)
        addBDKButterfly(on: root)
        addBDKStone(on: root)
        addBDKSoil(on: root)
        addBDKCloth(on: root)
        addBDKBase(on: root)
        addBDKShadow(on: root)
        polishSoftQuiltPadMossCrestMaterials(on: root)
    }

    private static func addBDKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBDKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDKBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softQuiltPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDKStems(on root: SCNNode) {
        if root.childNode(withName: "htBDKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDKStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softQuiltPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBDKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBDKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDKLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softQuiltPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBDKBees(on root: SCNNode) {
        if root.childNode(withName: "htBDKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDKBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softQuiltPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDKDew(on root: SCNNode) {
        if root.childNode(withName: "htBDKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDKDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softQuiltPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBDKGrass(on root: SCNNode) {
        if root.childNode(withName: "htBDKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDKGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softQuiltPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBDKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBDKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDKButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softQuiltPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDKStone(on root: SCNNode) {
        if root.childNode(withName: "htBDKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDKStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softQuiltPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBDKSoil(on root: SCNNode) {
        if root.childNode(withName: "htBDKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDKSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softQuiltPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDKCloth(on root: SCNNode) {
        if root.childNode(withName: "htBDKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDKCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softQuiltPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDKBase(on root: SCNNode) {
        if root.childNode(withName: "htBDKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDKBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softQuiltPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDKShadow(on root: SCNNode) {
        if root.childNode(withName: "htBDKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDKShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softQuiltPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftQuiltPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
