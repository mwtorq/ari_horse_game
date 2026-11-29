import SceneKit
import UIKit

/// Soft HT SoftBlanketRoomMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlanketRoomMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBAPBlooms(on: root)
        addBAPStems(on: root)
        addBAPLeaves(on: root)
        addBAPBees(on: root)
        addBAPDew(on: root)
        addBAPGrass(on: root)
        addBAPButterfly(on: root)
        addBAPStone(on: root)
        addBAPSoil(on: root)
        addBAPCloth(on: root)
        addBAPBase(on: root)
        addBAPShadow(on: root)
        polishSoftBlanketRoomMossCrestMaterials(on: root)
    }

    private static func addBAPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBAPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAPBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlanketRoomMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBAPStems(on root: SCNNode) {
        if root.childNode(withName: "htBAPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAPStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlanketRoomMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBAPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBAPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAPLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlanketRoomMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBAPBees(on root: SCNNode) {
        if root.childNode(withName: "htBAPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAPBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlanketRoomMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBAPDew(on root: SCNNode) {
        if root.childNode(withName: "htBAPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAPDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlanketRoomMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBAPGrass(on root: SCNNode) {
        if root.childNode(withName: "htBAPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAPGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlanketRoomMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBAPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBAPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAPButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlanketRoomMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBAPStone(on root: SCNNode) {
        if root.childNode(withName: "htBAPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAPStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlanketRoomMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBAPSoil(on root: SCNNode) {
        if root.childNode(withName: "htBAPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAPSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBlanketRoomMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBAPCloth(on root: SCNNode) {
        if root.childNode(withName: "htBAPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAPCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBlanketRoomMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBAPBase(on root: SCNNode) {
        if root.childNode(withName: "htBAPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAPBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBlanketRoomMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBAPShadow(on root: SCNNode) {
        if root.childNode(withName: "htBAPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBAPShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBlanketRoomMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlanketRoomMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
