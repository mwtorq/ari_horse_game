import SceneKit
import UIKit

/// Soft HT SoftFeedRoomBranMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFeedRoomBranMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHHIBlooms(on: root)
        addHHIStems(on: root)
        addHHILeaves(on: root)
        addHHIBees(on: root)
        addHHIDew(on: root)
        addHHIGrass(on: root)
        addHHIButterfly(on: root)
        addHHIStone(on: root)
        addHHISoil(on: root)
        addHHICloth(on: root)
        addHHIBase(on: root)
        addHHIShadow(on: root)
        polishSoftFeedRoomBranMossCrestMaterials(on: root)
    }

    private static func addHHIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHHIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHIBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFeedRoomBranMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHIStems(on root: SCNNode) {
        if root.childNode(withName: "htHHIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHIStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFeedRoomBranMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHHILeaves(on root: SCNNode) {
        if root.childNode(withName: "htHHILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHILeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFeedRoomBranMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHHIBees(on root: SCNNode) {
        if root.childNode(withName: "htHHIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHIBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFeedRoomBranMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHIDew(on root: SCNNode) {
        if root.childNode(withName: "htHHIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHIDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFeedRoomBranMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHHIGrass(on root: SCNNode) {
        if root.childNode(withName: "htHHIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHIGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFeedRoomBranMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHHIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHHIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHIButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFeedRoomBranMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHHIStone(on root: SCNNode) {
        if root.childNode(withName: "htHHIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHIStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFeedRoomBranMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHHISoil(on root: SCNNode) {
        if root.childNode(withName: "htHHISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHISoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFeedRoomBranMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHICloth(on root: SCNNode) {
        if root.childNode(withName: "htHHICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHICloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFeedRoomBranMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHIBase(on root: SCNNode) {
        if root.childNode(withName: "htHHIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHIBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFeedRoomBranMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHHIShadow(on root: SCNNode) {
        if root.childNode(withName: "htHHIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHHIShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFeedRoomBranMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFeedRoomBranMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
