import SceneKit
import UIKit

/// Soft HT SoftFeedRoomDollyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFeedRoomDollyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHGSBlooms(on: root)
        addHGSStems(on: root)
        addHGSLeaves(on: root)
        addHGSBees(on: root)
        addHGSDew(on: root)
        addHGSGrass(on: root)
        addHGSButterfly(on: root)
        addHGSStone(on: root)
        addHGSSoil(on: root)
        addHGSCloth(on: root)
        addHGSBase(on: root)
        addHGSShadow(on: root)
        polishSoftFeedRoomDollyMossCrestMaterials(on: root)
    }

    private static func addHGSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHGSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGSBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFeedRoomDollyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGSStems(on root: SCNNode) {
        if root.childNode(withName: "htHGSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGSStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFeedRoomDollyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHGSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHGSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGSLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFeedRoomDollyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHGSBees(on root: SCNNode) {
        if root.childNode(withName: "htHGSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGSBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFeedRoomDollyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGSDew(on root: SCNNode) {
        if root.childNode(withName: "htHGSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGSDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFeedRoomDollyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHGSGrass(on root: SCNNode) {
        if root.childNode(withName: "htHGSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGSGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFeedRoomDollyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHGSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHGSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGSButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFeedRoomDollyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGSStone(on root: SCNNode) {
        if root.childNode(withName: "htHGSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGSStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFeedRoomDollyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHGSSoil(on root: SCNNode) {
        if root.childNode(withName: "htHGSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGSSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFeedRoomDollyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGSCloth(on root: SCNNode) {
        if root.childNode(withName: "htHGSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGSCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFeedRoomDollyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGSBase(on root: SCNNode) {
        if root.childNode(withName: "htHGSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGSBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFeedRoomDollyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGSShadow(on root: SCNNode) {
        if root.childNode(withName: "htHGSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGSShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFeedRoomDollyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFeedRoomDollyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
