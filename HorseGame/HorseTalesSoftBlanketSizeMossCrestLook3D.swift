import SceneKit
import UIKit

/// Soft HT SoftBlanketSizeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlanketSizeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBEBBlooms(on: root)
        addBEBStems(on: root)
        addBEBLeaves(on: root)
        addBEBBees(on: root)
        addBEBDew(on: root)
        addBEBGrass(on: root)
        addBEBButterfly(on: root)
        addBEBStone(on: root)
        addBEBSoil(on: root)
        addBEBCloth(on: root)
        addBEBBase(on: root)
        addBEBShadow(on: root)
        polishSoftBlanketSizeMossCrestMaterials(on: root)
    }

    private static func addBEBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBEBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEBBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlanketSizeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBEBStems(on root: SCNNode) {
        if root.childNode(withName: "htBEBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEBStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlanketSizeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBEBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBEBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEBLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlanketSizeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBEBBees(on root: SCNNode) {
        if root.childNode(withName: "htBEBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEBBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlanketSizeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBEBDew(on root: SCNNode) {
        if root.childNode(withName: "htBEBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEBDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlanketSizeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBEBGrass(on root: SCNNode) {
        if root.childNode(withName: "htBEBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEBGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlanketSizeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBEBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBEBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEBButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlanketSizeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBEBStone(on root: SCNNode) {
        if root.childNode(withName: "htBEBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEBStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlanketSizeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBEBSoil(on root: SCNNode) {
        if root.childNode(withName: "htBEBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEBSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBlanketSizeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBEBCloth(on root: SCNNode) {
        if root.childNode(withName: "htBEBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEBCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBlanketSizeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBEBBase(on root: SCNNode) {
        if root.childNode(withName: "htBEBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEBBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBlanketSizeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBEBShadow(on root: SCNNode) {
        if root.childNode(withName: "htBEBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBEBShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBlanketSizeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlanketSizeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
