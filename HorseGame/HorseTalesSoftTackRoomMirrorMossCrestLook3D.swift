import SceneKit
import UIKit

/// Soft HT SoftTackRoomMirrorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackRoomMirrorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHHUBlooms(on: root)
        addHHUStems(on: root)
        addHHULeaves(on: root)
        addHHUBees(on: root)
        addHHUDew(on: root)
        addHHUGrass(on: root)
        addHHUButterfly(on: root)
        addHHUStone(on: root)
        addHHUSoil(on: root)
        addHHUCloth(on: root)
        addHHUBase(on: root)
        addHHUShadow(on: root)
        polishSoftTackRoomMirrorMossCrestMaterials(on: root)
    }

    private static func addHHUBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHHUBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHUBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackRoomMirrorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHUStems(on root: SCNNode) {
        if root.childNode(withName: "htHHUStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHUStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackRoomMirrorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHHULeaves(on root: SCNNode) {
        if root.childNode(withName: "htHHULeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHULeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackRoomMirrorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHHUBees(on root: SCNNode) {
        if root.childNode(withName: "htHHUBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHUBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackRoomMirrorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHUDew(on root: SCNNode) {
        if root.childNode(withName: "htHHUDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHUDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackRoomMirrorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHHUGrass(on root: SCNNode) {
        if root.childNode(withName: "htHHUGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHUGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackRoomMirrorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHHUButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHHUButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHUButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackRoomMirrorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHUStone(on root: SCNNode) {
        if root.childNode(withName: "htHHUStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHUStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackRoomMirrorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHHUSoil(on root: SCNNode) {
        if root.childNode(withName: "htHHUSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHUSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTackRoomMirrorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHUCloth(on root: SCNNode) {
        if root.childNode(withName: "htHHUCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHUCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTackRoomMirrorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHUBase(on root: SCNNode) {
        if root.childNode(withName: "htHHUBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHUBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTackRoomMirrorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHUShadow(on root: SCNNode) {
        if root.childNode(withName: "htHHUShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHUShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTackRoomMirrorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackRoomMirrorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
