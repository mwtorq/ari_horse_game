import SceneKit
import UIKit

/// Soft HT SoftFeedRoomBinMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFeedRoomBinMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHGIBlooms(on: root)
        addHGIStems(on: root)
        addHGILeaves(on: root)
        addHGIBees(on: root)
        addHGIDew(on: root)
        addHGIGrass(on: root)
        addHGIButterfly(on: root)
        addHGIStone(on: root)
        addHGISoil(on: root)
        addHGICloth(on: root)
        addHGIBase(on: root)
        addHGIShadow(on: root)
        polishSoftFeedRoomBinMossCrestMaterials(on: root)
    }

    private static func addHGIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHGIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGIBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFeedRoomBinMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGIStems(on root: SCNNode) {
        if root.childNode(withName: "htHGIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGIStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFeedRoomBinMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHGILeaves(on root: SCNNode) {
        if root.childNode(withName: "htHGILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGILeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFeedRoomBinMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHGIBees(on root: SCNNode) {
        if root.childNode(withName: "htHGIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGIBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFeedRoomBinMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGIDew(on root: SCNNode) {
        if root.childNode(withName: "htHGIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGIDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFeedRoomBinMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHGIGrass(on root: SCNNode) {
        if root.childNode(withName: "htHGIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGIGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFeedRoomBinMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHGIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHGIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGIButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFeedRoomBinMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGIStone(on root: SCNNode) {
        if root.childNode(withName: "htHGIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGIStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFeedRoomBinMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHGISoil(on root: SCNNode) {
        if root.childNode(withName: "htHGISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGISoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFeedRoomBinMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGICloth(on root: SCNNode) {
        if root.childNode(withName: "htHGICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGICloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFeedRoomBinMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGIBase(on root: SCNNode) {
        if root.childNode(withName: "htHGIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGIBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFeedRoomBinMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGIShadow(on root: SCNNode) {
        if root.childNode(withName: "htHGIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGIShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFeedRoomBinMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFeedRoomBinMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
