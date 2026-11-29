import SceneKit
import UIKit

/// Soft HT SoftFeedRoomCupMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFeedRoomCupMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHHCBlooms(on: root)
        addHHCStems(on: root)
        addHHCLeaves(on: root)
        addHHCBees(on: root)
        addHHCDew(on: root)
        addHHCGrass(on: root)
        addHHCButterfly(on: root)
        addHHCStone(on: root)
        addHHCSoil(on: root)
        addHHCCloth(on: root)
        addHHCBase(on: root)
        addHHCShadow(on: root)
        polishSoftFeedRoomCupMossCrestMaterials(on: root)
    }

    private static func addHHCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHHCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHCBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFeedRoomCupMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHCStems(on root: SCNNode) {
        if root.childNode(withName: "htHHCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHCStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFeedRoomCupMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHHCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHHCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHCLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFeedRoomCupMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHHCBees(on root: SCNNode) {
        if root.childNode(withName: "htHHCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHCBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFeedRoomCupMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHCDew(on root: SCNNode) {
        if root.childNode(withName: "htHHCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHCDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFeedRoomCupMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHHCGrass(on root: SCNNode) {
        if root.childNode(withName: "htHHCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHCGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFeedRoomCupMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHHCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHHCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHCButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFeedRoomCupMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHCStone(on root: SCNNode) {
        if root.childNode(withName: "htHHCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHCStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFeedRoomCupMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHHCSoil(on root: SCNNode) {
        if root.childNode(withName: "htHHCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHCSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFeedRoomCupMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHCCloth(on root: SCNNode) {
        if root.childNode(withName: "htHHCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHCCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFeedRoomCupMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHCBase(on root: SCNNode) {
        if root.childNode(withName: "htHHCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHCBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFeedRoomCupMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHCShadow(on root: SCNNode) {
        if root.childNode(withName: "htHHCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHCShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFeedRoomCupMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFeedRoomCupMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
