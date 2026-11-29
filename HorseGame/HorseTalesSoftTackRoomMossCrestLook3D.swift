import SceneKit
import UIKit

/// Soft HT SoftTackRoomMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackRoomMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addARPBlooms(on: root)
        addARPStems(on: root)
        addARPLeaves(on: root)
        addARPBees(on: root)
        addARPDew(on: root)
        addARPGrass(on: root)
        addARPButterfly(on: root)
        addARPStone(on: root)
        addARPSoil(on: root)
        addARPCloth(on: root)
        addARPBase(on: root)
        addARPShadow(on: root)
        polishSoftTackRoomMossCrestMaterials(on: root)
    }

    private static func addARPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htARPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARPBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackRoomMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARPStems(on root: SCNNode) {
        if root.childNode(withName: "htARPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARPStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackRoomMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addARPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htARPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARPLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackRoomMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addARPBees(on root: SCNNode) {
        if root.childNode(withName: "htARPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARPBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackRoomMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARPDew(on root: SCNNode) {
        if root.childNode(withName: "htARPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARPDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackRoomMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addARPGrass(on root: SCNNode) {
        if root.childNode(withName: "htARPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARPGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackRoomMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addARPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htARPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARPButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackRoomMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addARPStone(on root: SCNNode) {
        if root.childNode(withName: "htARPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARPStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackRoomMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addARPSoil(on root: SCNNode) {
        if root.childNode(withName: "htARPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARPSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTackRoomMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARPCloth(on root: SCNNode) {
        if root.childNode(withName: "htARPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARPCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTackRoomMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARPBase(on root: SCNNode) {
        if root.childNode(withName: "htARPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARPBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTackRoomMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addARPShadow(on root: SCNNode) {
        if root.childNode(withName: "htARPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htARPShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTackRoomMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackRoomMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
