import SceneKit
import UIKit

/// Soft HT SoftFeedRoomMouseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFeedRoomMouseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHGYBlooms(on: root)
        addHGYStems(on: root)
        addHGYLeaves(on: root)
        addHGYBees(on: root)
        addHGYDew(on: root)
        addHGYGrass(on: root)
        addHGYButterfly(on: root)
        addHGYStone(on: root)
        addHGYSoil(on: root)
        addHGYCloth(on: root)
        addHGYBase(on: root)
        addHGYShadow(on: root)
        polishSoftFeedRoomMouseMossCrestMaterials(on: root)
    }

    private static func addHGYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHGYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGYBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFeedRoomMouseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGYStems(on root: SCNNode) {
        if root.childNode(withName: "htHGYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGYStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFeedRoomMouseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHGYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHGYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGYLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFeedRoomMouseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHGYBees(on root: SCNNode) {
        if root.childNode(withName: "htHGYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGYBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFeedRoomMouseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGYDew(on root: SCNNode) {
        if root.childNode(withName: "htHGYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGYDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFeedRoomMouseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHGYGrass(on root: SCNNode) {
        if root.childNode(withName: "htHGYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGYGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFeedRoomMouseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHGYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHGYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGYButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFeedRoomMouseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGYStone(on root: SCNNode) {
        if root.childNode(withName: "htHGYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGYStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFeedRoomMouseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHGYSoil(on root: SCNNode) {
        if root.childNode(withName: "htHGYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGYSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFeedRoomMouseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGYCloth(on root: SCNNode) {
        if root.childNode(withName: "htHGYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGYCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFeedRoomMouseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGYBase(on root: SCNNode) {
        if root.childNode(withName: "htHGYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGYBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFeedRoomMouseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGYShadow(on root: SCNNode) {
        if root.childNode(withName: "htHGYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGYShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFeedRoomMouseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFeedRoomMouseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
