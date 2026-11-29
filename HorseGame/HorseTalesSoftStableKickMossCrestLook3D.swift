import SceneKit
import UIKit

/// Soft HT SoftStableKickMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableKickMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGRABlooms(on: root)
        addGRAStems(on: root)
        addGRALeaves(on: root)
        addGRABees(on: root)
        addGRADew(on: root)
        addGRAGrass(on: root)
        addGRAButterfly(on: root)
        addGRAStone(on: root)
        addGRASoil(on: root)
        addGRACloth(on: root)
        addGRABase(on: root)
        addGRAShadow(on: root)
        polishSoftStableKickMossCrestMaterials(on: root)
    }

    private static func addGRABlooms(on root: SCNNode) {
        if root.childNode(withName: "htGRABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRABlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableKickMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRAStems(on root: SCNNode) {
        if root.childNode(withName: "htGRAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRAStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableKickMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGRALeaves(on root: SCNNode) {
        if root.childNode(withName: "htGRALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRALeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableKickMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGRABees(on root: SCNNode) {
        if root.childNode(withName: "htGRABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRABees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableKickMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRADew(on root: SCNNode) {
        if root.childNode(withName: "htGRADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRADew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableKickMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGRAGrass(on root: SCNNode) {
        if root.childNode(withName: "htGRAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRAGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableKickMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGRAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGRAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRAButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableKickMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGRAStone(on root: SCNNode) {
        if root.childNode(withName: "htGRAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRAStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableKickMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGRASoil(on root: SCNNode) {
        if root.childNode(withName: "htGRASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRASoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStableKickMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRACloth(on root: SCNNode) {
        if root.childNode(withName: "htGRACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRACloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStableKickMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRABase(on root: SCNNode) {
        if root.childNode(withName: "htGRABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRABase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStableKickMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGRAShadow(on root: SCNNode) {
        if root.childNode(withName: "htGRAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGRAShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStableKickMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableKickMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
