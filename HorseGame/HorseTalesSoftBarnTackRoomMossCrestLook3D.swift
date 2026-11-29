import SceneKit
import UIKit

/// Soft HT SoftBarnTackRoomMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnTackRoomMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGOYBlooms(on: root)
        addGOYStems(on: root)
        addGOYLeaves(on: root)
        addGOYBees(on: root)
        addGOYDew(on: root)
        addGOYGrass(on: root)
        addGOYButterfly(on: root)
        addGOYStone(on: root)
        addGOYSoil(on: root)
        addGOYCloth(on: root)
        addGOYBase(on: root)
        addGOYShadow(on: root)
        polishSoftBarnTackRoomMossCrestMaterials(on: root)
    }

    private static func addGOYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGOYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOYBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnTackRoomMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOYStems(on root: SCNNode) {
        if root.childNode(withName: "htGOYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOYStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnTackRoomMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGOYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGOYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOYLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnTackRoomMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGOYBees(on root: SCNNode) {
        if root.childNode(withName: "htGOYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOYBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnTackRoomMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOYDew(on root: SCNNode) {
        if root.childNode(withName: "htGOYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOYDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnTackRoomMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGOYGrass(on root: SCNNode) {
        if root.childNode(withName: "htGOYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOYGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnTackRoomMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGOYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGOYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOYButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnTackRoomMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGOYStone(on root: SCNNode) {
        if root.childNode(withName: "htGOYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOYStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnTackRoomMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGOYSoil(on root: SCNNode) {
        if root.childNode(withName: "htGOYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOYSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBarnTackRoomMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOYCloth(on root: SCNNode) {
        if root.childNode(withName: "htGOYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOYCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBarnTackRoomMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOYBase(on root: SCNNode) {
        if root.childNode(withName: "htGOYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOYBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBarnTackRoomMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGOYShadow(on root: SCNNode) {
        if root.childNode(withName: "htGOYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGOYShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBarnTackRoomMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnTackRoomMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
