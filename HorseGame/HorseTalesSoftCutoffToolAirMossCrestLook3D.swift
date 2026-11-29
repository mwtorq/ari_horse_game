import SceneKit
import UIKit

/// Soft HT SoftCutoffToolAirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCutoffToolAirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addELBBlooms(on: root)
        addELBStems(on: root)
        addELBLeaves(on: root)
        addELBBees(on: root)
        addELBDew(on: root)
        addELBGrass(on: root)
        addELBButterfly(on: root)
        addELBStone(on: root)
        addELBSoil(on: root)
        addELBCloth(on: root)
        addELBBase(on: root)
        addELBShadow(on: root)
        polishSoftCutoffToolAirMossCrestMaterials(on: root)
    }

    private static func addELBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htELBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELBBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCutoffToolAirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELBStems(on root: SCNNode) {
        if root.childNode(withName: "htELBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELBStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCutoffToolAirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addELBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htELBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELBLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCutoffToolAirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addELBBees(on root: SCNNode) {
        if root.childNode(withName: "htELBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELBBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCutoffToolAirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELBDew(on root: SCNNode) {
        if root.childNode(withName: "htELBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELBDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCutoffToolAirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addELBGrass(on root: SCNNode) {
        if root.childNode(withName: "htELBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELBGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCutoffToolAirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addELBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htELBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELBButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCutoffToolAirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELBStone(on root: SCNNode) {
        if root.childNode(withName: "htELBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELBStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCutoffToolAirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addELBSoil(on root: SCNNode) {
        if root.childNode(withName: "htELBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELBSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCutoffToolAirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELBCloth(on root: SCNNode) {
        if root.childNode(withName: "htELBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELBCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCutoffToolAirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELBBase(on root: SCNNode) {
        if root.childNode(withName: "htELBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELBBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCutoffToolAirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELBShadow(on root: SCNNode) {
        if root.childNode(withName: "htELBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELBShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCutoffToolAirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCutoffToolAirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
