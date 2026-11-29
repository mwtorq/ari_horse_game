import SceneKit
import UIKit

/// Soft HT SoftFeedRoomSignMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFeedRoomSignMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHHABlooms(on: root)
        addHHAStems(on: root)
        addHHALeaves(on: root)
        addHHABees(on: root)
        addHHADew(on: root)
        addHHAGrass(on: root)
        addHHAButterfly(on: root)
        addHHAStone(on: root)
        addHHASoil(on: root)
        addHHACloth(on: root)
        addHHABase(on: root)
        addHHAShadow(on: root)
        polishSoftFeedRoomSignMossCrestMaterials(on: root)
    }

    private static func addHHABlooms(on root: SCNNode) {
        if root.childNode(withName: "htHHABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHABlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softFeedRoomSignMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHAStems(on root: SCNNode) {
        if root.childNode(withName: "htHHAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHAStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softFeedRoomSignMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHHALeaves(on root: SCNNode) {
        if root.childNode(withName: "htHHALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHALeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softFeedRoomSignMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHHABees(on root: SCNNode) {
        if root.childNode(withName: "htHHABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHABees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softFeedRoomSignMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHADew(on root: SCNNode) {
        if root.childNode(withName: "htHHADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHADew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softFeedRoomSignMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHHAGrass(on root: SCNNode) {
        if root.childNode(withName: "htHHAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHAGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softFeedRoomSignMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHHAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHHAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHAButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softFeedRoomSignMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHAStone(on root: SCNNode) {
        if root.childNode(withName: "htHHAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHAStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softFeedRoomSignMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHHASoil(on root: SCNNode) {
        if root.childNode(withName: "htHHASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHASoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFeedRoomSignMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHACloth(on root: SCNNode) {
        if root.childNode(withName: "htHHACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHACloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFeedRoomSignMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHABase(on root: SCNNode) {
        if root.childNode(withName: "htHHABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHABase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFeedRoomSignMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHAShadow(on root: SCNNode) {
        if root.childNode(withName: "htHHAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHAShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFeedRoomSignMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFeedRoomSignMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
