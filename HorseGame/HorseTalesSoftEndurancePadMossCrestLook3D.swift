import SceneKit
import UIKit

/// Soft HT SoftEndurancePadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEndurancePadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBCZBlooms(on: root)
        addBCZStems(on: root)
        addBCZLeaves(on: root)
        addBCZBees(on: root)
        addBCZDew(on: root)
        addBCZGrass(on: root)
        addBCZButterfly(on: root)
        addBCZStone(on: root)
        addBCZSoil(on: root)
        addBCZCloth(on: root)
        addBCZBase(on: root)
        addBCZShadow(on: root)
        polishSoftEndurancePadMossCrestMaterials(on: root)
    }

    private static func addBCZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBCZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCZBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softEndurancePadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCZStems(on root: SCNNode) {
        if root.childNode(withName: "htBCZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCZStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softEndurancePadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBCZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBCZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCZLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softEndurancePadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBCZBees(on root: SCNNode) {
        if root.childNode(withName: "htBCZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCZBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softEndurancePadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCZDew(on root: SCNNode) {
        if root.childNode(withName: "htBCZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCZDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softEndurancePadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBCZGrass(on root: SCNNode) {
        if root.childNode(withName: "htBCZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCZGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softEndurancePadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBCZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBCZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCZButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softEndurancePadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCZStone(on root: SCNNode) {
        if root.childNode(withName: "htBCZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCZStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softEndurancePadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBCZSoil(on root: SCNNode) {
        if root.childNode(withName: "htBCZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCZSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEndurancePadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCZCloth(on root: SCNNode) {
        if root.childNode(withName: "htBCZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCZCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEndurancePadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCZBase(on root: SCNNode) {
        if root.childNode(withName: "htBCZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCZBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEndurancePadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCZShadow(on root: SCNNode) {
        if root.childNode(withName: "htBCZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCZShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEndurancePadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEndurancePadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
