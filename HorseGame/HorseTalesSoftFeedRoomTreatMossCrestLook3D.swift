import SceneKit
import UIKit

/// Soft HT SoftFeedRoomTreatMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFeedRoomTreatMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHHMBlooms(on: root)
        addHHMStems(on: root)
        addHHMLeaves(on: root)
        addHHMBees(on: root)
        addHHMDew(on: root)
        addHHMGrass(on: root)
        addHHMButterfly(on: root)
        addHHMStone(on: root)
        addHHMSoil(on: root)
        addHHMCloth(on: root)
        addHHMBase(on: root)
        addHHMShadow(on: root)
        polishSoftFeedRoomTreatMossCrestMaterials(on: root)
    }

    private static func addHHMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHHMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHMBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFeedRoomTreatMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHMStems(on root: SCNNode) {
        if root.childNode(withName: "htHHMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHMStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFeedRoomTreatMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHHMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHHMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHMLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFeedRoomTreatMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHHMBees(on root: SCNNode) {
        if root.childNode(withName: "htHHMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHMBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFeedRoomTreatMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHMDew(on root: SCNNode) {
        if root.childNode(withName: "htHHMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHMDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFeedRoomTreatMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHHMGrass(on root: SCNNode) {
        if root.childNode(withName: "htHHMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHMGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFeedRoomTreatMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHHMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHHMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHMButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFeedRoomTreatMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHMStone(on root: SCNNode) {
        if root.childNode(withName: "htHHMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHMStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFeedRoomTreatMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHHMSoil(on root: SCNNode) {
        if root.childNode(withName: "htHHMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHMSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFeedRoomTreatMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHMCloth(on root: SCNNode) {
        if root.childNode(withName: "htHHMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHMCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFeedRoomTreatMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHMBase(on root: SCNNode) {
        if root.childNode(withName: "htHHMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHMBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFeedRoomTreatMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHMShadow(on root: SCNNode) {
        if root.childNode(withName: "htHHMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHMShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFeedRoomTreatMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFeedRoomTreatMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
