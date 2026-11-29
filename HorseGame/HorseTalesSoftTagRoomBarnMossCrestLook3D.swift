import SceneKit
import UIKit

/// Soft HT SoftTagRoomBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTagRoomBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGKABlooms(on: root)
        addGKAStems(on: root)
        addGKALeaves(on: root)
        addGKABees(on: root)
        addGKADew(on: root)
        addGKAGrass(on: root)
        addGKAButterfly(on: root)
        addGKAStone(on: root)
        addGKASoil(on: root)
        addGKACloth(on: root)
        addGKABase(on: root)
        addGKAShadow(on: root)
        polishSoftTagRoomBarnMossCrestMaterials(on: root)
    }

    private static func addGKABlooms(on root: SCNNode) {
        if root.childNode(withName: "htGKABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKABlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softTagRoomBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKAStems(on root: SCNNode) {
        if root.childNode(withName: "htGKAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKAStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softTagRoomBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGKALeaves(on root: SCNNode) {
        if root.childNode(withName: "htGKALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKALeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softTagRoomBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGKABees(on root: SCNNode) {
        if root.childNode(withName: "htGKABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKABees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softTagRoomBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKADew(on root: SCNNode) {
        if root.childNode(withName: "htGKADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKADew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softTagRoomBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGKAGrass(on root: SCNNode) {
        if root.childNode(withName: "htGKAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKAGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softTagRoomBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGKAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGKAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKAButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softTagRoomBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGKAStone(on root: SCNNode) {
        if root.childNode(withName: "htGKAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKAStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softTagRoomBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGKASoil(on root: SCNNode) {
        if root.childNode(withName: "htGKASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKASoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTagRoomBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKACloth(on root: SCNNode) {
        if root.childNode(withName: "htGKACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKACloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTagRoomBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKABase(on root: SCNNode) {
        if root.childNode(withName: "htGKABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKABase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTagRoomBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGKAShadow(on root: SCNNode) {
        if root.childNode(withName: "htGKAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGKAShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softTagRoomBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTagRoomBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
