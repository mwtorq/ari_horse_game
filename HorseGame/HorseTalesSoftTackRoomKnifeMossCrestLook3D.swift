import SceneKit
import UIKit

/// Soft HT SoftTackRoomKnifeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackRoomKnifeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHIOBlooms(on: root)
        addHIOStems(on: root)
        addHIOLeaves(on: root)
        addHIOBees(on: root)
        addHIODew(on: root)
        addHIOGrass(on: root)
        addHIOButterfly(on: root)
        addHIOStone(on: root)
        addHIOSoil(on: root)
        addHIOCloth(on: root)
        addHIOBase(on: root)
        addHIOShadow(on: root)
        polishSoftTackRoomKnifeMossCrestMaterials(on: root)
    }

    private static func addHIOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHIOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIOBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackRoomKnifeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHIOStems(on root: SCNNode) {
        if root.childNode(withName: "htHIOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIOStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackRoomKnifeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHIOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHIOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIOLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackRoomKnifeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHIOBees(on root: SCNNode) {
        if root.childNode(withName: "htHIOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIOBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackRoomKnifeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHIODew(on root: SCNNode) {
        if root.childNode(withName: "htHIODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIODew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackRoomKnifeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHIOGrass(on root: SCNNode) {
        if root.childNode(withName: "htHIOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIOGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackRoomKnifeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHIOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHIOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIOButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackRoomKnifeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHIOStone(on root: SCNNode) {
        if root.childNode(withName: "htHIOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIOStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackRoomKnifeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHIOSoil(on root: SCNNode) {
        if root.childNode(withName: "htHIOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIOSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTackRoomKnifeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHIOCloth(on root: SCNNode) {
        if root.childNode(withName: "htHIOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIOCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTackRoomKnifeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHIOBase(on root: SCNNode) {
        if root.childNode(withName: "htHIOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIOBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTackRoomKnifeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHIOShadow(on root: SCNNode) {
        if root.childNode(withName: "htHIOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHIOShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTackRoomKnifeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackRoomKnifeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
