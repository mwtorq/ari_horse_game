import SceneKit
import UIKit

/// Soft HT SoftNeckCoverFlyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNeckCoverFlyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFGNBlooms(on: root)
        addFGNStems(on: root)
        addFGNLeaves(on: root)
        addFGNBees(on: root)
        addFGNDew(on: root)
        addFGNGrass(on: root)
        addFGNButterfly(on: root)
        addFGNStone(on: root)
        addFGNSoil(on: root)
        addFGNCloth(on: root)
        addFGNBase(on: root)
        addFGNShadow(on: root)
        polishSoftNeckCoverFlyMossCrestMaterials(on: root)
    }

    private static func addFGNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFGNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGNBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softNeckCoverFlyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGNStems(on root: SCNNode) {
        if root.childNode(withName: "htFGNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGNStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softNeckCoverFlyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFGNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFGNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGNLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softNeckCoverFlyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFGNBees(on root: SCNNode) {
        if root.childNode(withName: "htFGNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGNBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softNeckCoverFlyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGNDew(on root: SCNNode) {
        if root.childNode(withName: "htFGNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGNDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softNeckCoverFlyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFGNGrass(on root: SCNNode) {
        if root.childNode(withName: "htFGNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGNGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softNeckCoverFlyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFGNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFGNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGNButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softNeckCoverFlyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGNStone(on root: SCNNode) {
        if root.childNode(withName: "htFGNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGNStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softNeckCoverFlyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFGNSoil(on root: SCNNode) {
        if root.childNode(withName: "htFGNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGNSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softNeckCoverFlyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGNCloth(on root: SCNNode) {
        if root.childNode(withName: "htFGNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGNCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softNeckCoverFlyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGNBase(on root: SCNNode) {
        if root.childNode(withName: "htFGNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGNBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softNeckCoverFlyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGNShadow(on root: SCNNode) {
        if root.childNode(withName: "htFGNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGNShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softNeckCoverFlyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNeckCoverFlyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
