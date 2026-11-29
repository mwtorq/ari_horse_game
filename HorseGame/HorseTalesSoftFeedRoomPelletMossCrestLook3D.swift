import SceneKit
import UIKit

/// Soft HT SoftFeedRoomPelletMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFeedRoomPelletMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHHGBlooms(on: root)
        addHHGStems(on: root)
        addHHGLeaves(on: root)
        addHHGBees(on: root)
        addHHGDew(on: root)
        addHHGGrass(on: root)
        addHHGButterfly(on: root)
        addHHGStone(on: root)
        addHHGSoil(on: root)
        addHHGCloth(on: root)
        addHHGBase(on: root)
        addHHGShadow(on: root)
        polishSoftFeedRoomPelletMossCrestMaterials(on: root)
    }

    private static func addHHGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHHGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHGBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softFeedRoomPelletMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHGStems(on root: SCNNode) {
        if root.childNode(withName: "htHHGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHGStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softFeedRoomPelletMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHHGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHHGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHGLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softFeedRoomPelletMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHHGBees(on root: SCNNode) {
        if root.childNode(withName: "htHHGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHGBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softFeedRoomPelletMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHGDew(on root: SCNNode) {
        if root.childNode(withName: "htHHGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHGDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softFeedRoomPelletMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHHGGrass(on root: SCNNode) {
        if root.childNode(withName: "htHHGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHGGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softFeedRoomPelletMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHHGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHHGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHGButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softFeedRoomPelletMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHGStone(on root: SCNNode) {
        if root.childNode(withName: "htHHGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHGStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softFeedRoomPelletMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHHGSoil(on root: SCNNode) {
        if root.childNode(withName: "htHHGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHGSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFeedRoomPelletMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHGCloth(on root: SCNNode) {
        if root.childNode(withName: "htHHGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHGCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFeedRoomPelletMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHGBase(on root: SCNNode) {
        if root.childNode(withName: "htHHGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHGBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFeedRoomPelletMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHGShadow(on root: SCNNode) {
        if root.childNode(withName: "htHHGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHGShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softFeedRoomPelletMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFeedRoomPelletMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
