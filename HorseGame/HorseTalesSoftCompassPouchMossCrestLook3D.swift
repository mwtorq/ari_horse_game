import SceneKit
import UIKit

/// Soft HT SoftCompassPouchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCompassPouchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDTBBlooms(on: root)
        addDTBStems(on: root)
        addDTBLeaves(on: root)
        addDTBBees(on: root)
        addDTBDew(on: root)
        addDTBGrass(on: root)
        addDTBButterfly(on: root)
        addDTBStone(on: root)
        addDTBSoil(on: root)
        addDTBCloth(on: root)
        addDTBBase(on: root)
        addDTBShadow(on: root)
        polishSoftCompassPouchMossCrestMaterials(on: root)
    }

    private static func addDTBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDTBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTBBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softCompassPouchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTBStems(on root: SCNNode) {
        if root.childNode(withName: "htDTBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTBStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softCompassPouchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDTBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDTBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTBLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softCompassPouchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDTBBees(on root: SCNNode) {
        if root.childNode(withName: "htDTBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTBBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softCompassPouchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTBDew(on root: SCNNode) {
        if root.childNode(withName: "htDTBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTBDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softCompassPouchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDTBGrass(on root: SCNNode) {
        if root.childNode(withName: "htDTBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTBGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softCompassPouchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDTBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDTBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTBButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softCompassPouchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTBStone(on root: SCNNode) {
        if root.childNode(withName: "htDTBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTBStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softCompassPouchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDTBSoil(on root: SCNNode) {
        if root.childNode(withName: "htDTBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTBSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCompassPouchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTBCloth(on root: SCNNode) {
        if root.childNode(withName: "htDTBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTBCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCompassPouchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTBBase(on root: SCNNode) {
        if root.childNode(withName: "htDTBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTBBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCompassPouchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTBShadow(on root: SCNNode) {
        if root.childNode(withName: "htDTBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTBShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCompassPouchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCompassPouchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
