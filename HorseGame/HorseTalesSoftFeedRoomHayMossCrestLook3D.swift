import SceneKit
import UIKit

/// Soft HT SoftFeedRoomHayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFeedRoomHayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHHEBlooms(on: root)
        addHHEStems(on: root)
        addHHELeaves(on: root)
        addHHEBees(on: root)
        addHHEDew(on: root)
        addHHEGrass(on: root)
        addHHEButterfly(on: root)
        addHHEStone(on: root)
        addHHESoil(on: root)
        addHHECloth(on: root)
        addHHEBase(on: root)
        addHHEShadow(on: root)
        polishSoftFeedRoomHayMossCrestMaterials(on: root)
    }

    private static func addHHEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHHEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHEBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softFeedRoomHayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHEStems(on root: SCNNode) {
        if root.childNode(withName: "htHHEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHEStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softFeedRoomHayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHHELeaves(on root: SCNNode) {
        if root.childNode(withName: "htHHELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHELeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softFeedRoomHayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHHEBees(on root: SCNNode) {
        if root.childNode(withName: "htHHEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHEBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softFeedRoomHayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHEDew(on root: SCNNode) {
        if root.childNode(withName: "htHHEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHEDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softFeedRoomHayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHHEGrass(on root: SCNNode) {
        if root.childNode(withName: "htHHEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHEGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softFeedRoomHayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHHEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHHEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHEButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softFeedRoomHayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHEStone(on root: SCNNode) {
        if root.childNode(withName: "htHHEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHEStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softFeedRoomHayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHHESoil(on root: SCNNode) {
        if root.childNode(withName: "htHHESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHESoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFeedRoomHayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHECloth(on root: SCNNode) {
        if root.childNode(withName: "htHHECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHECloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFeedRoomHayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHEBase(on root: SCNNode) {
        if root.childNode(withName: "htHHEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHEBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFeedRoomHayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHEShadow(on root: SCNNode) {
        if root.childNode(withName: "htHHEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHEShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softFeedRoomHayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFeedRoomHayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
