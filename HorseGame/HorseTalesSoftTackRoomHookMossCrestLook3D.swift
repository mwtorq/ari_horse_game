import SceneKit
import UIKit

/// Soft HT SoftTackRoomHookMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackRoomHookMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHHPBlooms(on: root)
        addHHPStems(on: root)
        addHHPLeaves(on: root)
        addHHPBees(on: root)
        addHHPDew(on: root)
        addHHPGrass(on: root)
        addHHPButterfly(on: root)
        addHHPStone(on: root)
        addHHPSoil(on: root)
        addHHPCloth(on: root)
        addHHPBase(on: root)
        addHHPShadow(on: root)
        polishSoftTackRoomHookMossCrestMaterials(on: root)
    }

    private static func addHHPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHHPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHPBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackRoomHookMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHPStems(on root: SCNNode) {
        if root.childNode(withName: "htHHPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHPStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackRoomHookMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHHPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHHPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHPLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackRoomHookMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHHPBees(on root: SCNNode) {
        if root.childNode(withName: "htHHPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHPBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackRoomHookMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHPDew(on root: SCNNode) {
        if root.childNode(withName: "htHHPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHPDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackRoomHookMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHHPGrass(on root: SCNNode) {
        if root.childNode(withName: "htHHPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHPGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackRoomHookMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHHPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHHPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHPButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackRoomHookMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHPStone(on root: SCNNode) {
        if root.childNode(withName: "htHHPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHPStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackRoomHookMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHHPSoil(on root: SCNNode) {
        if root.childNode(withName: "htHHPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHPSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTackRoomHookMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHPCloth(on root: SCNNode) {
        if root.childNode(withName: "htHHPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHPCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTackRoomHookMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHPBase(on root: SCNNode) {
        if root.childNode(withName: "htHHPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHPBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTackRoomHookMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHPShadow(on root: SCNNode) {
        if root.childNode(withName: "htHHPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHPShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTackRoomHookMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackRoomHookMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
