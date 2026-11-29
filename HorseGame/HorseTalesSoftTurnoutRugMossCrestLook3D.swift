import SceneKit
import UIKit

/// Soft HT SoftTurnoutRugMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTurnoutRugMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAUBBlooms(on: root)
        addAUBStems(on: root)
        addAUBLeaves(on: root)
        addAUBBees(on: root)
        addAUBDew(on: root)
        addAUBGrass(on: root)
        addAUBButterfly(on: root)
        addAUBStone(on: root)
        addAUBSoil(on: root)
        addAUBCloth(on: root)
        addAUBBase(on: root)
        addAUBShadow(on: root)
        polishSoftTurnoutRugMossCrestMaterials(on: root)
    }

    private static func addAUBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAUBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUBBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softTurnoutRugMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUBStems(on root: SCNNode) {
        if root.childNode(withName: "htAUBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUBStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softTurnoutRugMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAUBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAUBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUBLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softTurnoutRugMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAUBBees(on root: SCNNode) {
        if root.childNode(withName: "htAUBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUBBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softTurnoutRugMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUBDew(on root: SCNNode) {
        if root.childNode(withName: "htAUBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUBDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softTurnoutRugMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAUBGrass(on root: SCNNode) {
        if root.childNode(withName: "htAUBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUBGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softTurnoutRugMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAUBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAUBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUBButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softTurnoutRugMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUBStone(on root: SCNNode) {
        if root.childNode(withName: "htAUBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUBStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softTurnoutRugMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAUBSoil(on root: SCNNode) {
        if root.childNode(withName: "htAUBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUBSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTurnoutRugMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUBCloth(on root: SCNNode) {
        if root.childNode(withName: "htAUBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUBCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTurnoutRugMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUBBase(on root: SCNNode) {
        if root.childNode(withName: "htAUBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUBBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTurnoutRugMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUBShadow(on root: SCNNode) {
        if root.childNode(withName: "htAUBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUBShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTurnoutRugMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTurnoutRugMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
