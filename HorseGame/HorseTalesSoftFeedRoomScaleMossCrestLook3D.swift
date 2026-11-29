import SceneKit
import UIKit

/// Soft HT SoftFeedRoomScaleMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFeedRoomScaleMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHGKBlooms(on: root)
        addHGKStems(on: root)
        addHGKLeaves(on: root)
        addHGKBees(on: root)
        addHGKDew(on: root)
        addHGKGrass(on: root)
        addHGKButterfly(on: root)
        addHGKStone(on: root)
        addHGKSoil(on: root)
        addHGKCloth(on: root)
        addHGKBase(on: root)
        addHGKShadow(on: root)
        polishSoftFeedRoomScaleMossCrestMaterials(on: root)
    }

    private static func addHGKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHGKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGKBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softFeedRoomScaleMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGKStems(on root: SCNNode) {
        if root.childNode(withName: "htHGKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGKStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softFeedRoomScaleMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHGKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHGKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGKLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softFeedRoomScaleMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHGKBees(on root: SCNNode) {
        if root.childNode(withName: "htHGKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGKBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softFeedRoomScaleMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGKDew(on root: SCNNode) {
        if root.childNode(withName: "htHGKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGKDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softFeedRoomScaleMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHGKGrass(on root: SCNNode) {
        if root.childNode(withName: "htHGKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGKGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softFeedRoomScaleMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHGKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHGKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGKButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softFeedRoomScaleMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGKStone(on root: SCNNode) {
        if root.childNode(withName: "htHGKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGKStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softFeedRoomScaleMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHGKSoil(on root: SCNNode) {
        if root.childNode(withName: "htHGKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGKSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFeedRoomScaleMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGKCloth(on root: SCNNode) {
        if root.childNode(withName: "htHGKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGKCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFeedRoomScaleMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGKBase(on root: SCNNode) {
        if root.childNode(withName: "htHGKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGKBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFeedRoomScaleMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGKShadow(on root: SCNNode) {
        if root.childNode(withName: "htHGKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGKShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFeedRoomScaleMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFeedRoomScaleMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
