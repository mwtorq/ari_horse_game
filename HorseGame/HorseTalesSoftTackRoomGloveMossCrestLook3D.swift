import SceneKit
import UIKit

/// Soft HT SoftTackRoomGloveMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackRoomGloveMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHIBBlooms(on: root)
        addHIBStems(on: root)
        addHIBLeaves(on: root)
        addHIBBees(on: root)
        addHIBDew(on: root)
        addHIBGrass(on: root)
        addHIBButterfly(on: root)
        addHIBStone(on: root)
        addHIBSoil(on: root)
        addHIBCloth(on: root)
        addHIBBase(on: root)
        addHIBShadow(on: root)
        polishSoftTackRoomGloveMossCrestMaterials(on: root)
    }

    private static func addHIBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHIBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIBBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackRoomGloveMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHIBStems(on root: SCNNode) {
        if root.childNode(withName: "htHIBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIBStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackRoomGloveMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHIBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHIBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIBLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackRoomGloveMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHIBBees(on root: SCNNode) {
        if root.childNode(withName: "htHIBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIBBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackRoomGloveMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHIBDew(on root: SCNNode) {
        if root.childNode(withName: "htHIBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIBDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackRoomGloveMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHIBGrass(on root: SCNNode) {
        if root.childNode(withName: "htHIBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIBGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackRoomGloveMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHIBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHIBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIBButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackRoomGloveMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHIBStone(on root: SCNNode) {
        if root.childNode(withName: "htHIBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIBStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackRoomGloveMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHIBSoil(on root: SCNNode) {
        if root.childNode(withName: "htHIBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIBSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTackRoomGloveMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHIBCloth(on root: SCNNode) {
        if root.childNode(withName: "htHIBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIBCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTackRoomGloveMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHIBBase(on root: SCNNode) {
        if root.childNode(withName: "htHIBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIBBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTackRoomGloveMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHIBShadow(on root: SCNNode) {
        if root.childNode(withName: "htHIBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIBShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTackRoomGloveMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackRoomGloveMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
