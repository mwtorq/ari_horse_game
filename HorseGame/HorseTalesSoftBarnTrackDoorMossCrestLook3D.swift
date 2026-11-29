import SceneKit
import UIKit

/// Soft HT SoftBarnTrackDoorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnTrackDoorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGONBlooms(on: root)
        addGONStems(on: root)
        addGONLeaves(on: root)
        addGONBees(on: root)
        addGONDew(on: root)
        addGONGrass(on: root)
        addGONButterfly(on: root)
        addGONStone(on: root)
        addGONSoil(on: root)
        addGONCloth(on: root)
        addGONBase(on: root)
        addGONShadow(on: root)
        polishSoftBarnTrackDoorMossCrestMaterials(on: root)
    }

    private static func addGONBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGONBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGONBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnTrackDoorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGONStems(on root: SCNNode) {
        if root.childNode(withName: "htGONStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGONStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnTrackDoorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGONLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGONLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGONLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnTrackDoorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGONBees(on root: SCNNode) {
        if root.childNode(withName: "htGONBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGONBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnTrackDoorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGONDew(on root: SCNNode) {
        if root.childNode(withName: "htGONDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGONDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnTrackDoorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGONGrass(on root: SCNNode) {
        if root.childNode(withName: "htGONGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGONGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnTrackDoorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGONButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGONButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGONButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnTrackDoorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGONStone(on root: SCNNode) {
        if root.childNode(withName: "htGONStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGONStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnTrackDoorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGONSoil(on root: SCNNode) {
        if root.childNode(withName: "htGONSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGONSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBarnTrackDoorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGONCloth(on root: SCNNode) {
        if root.childNode(withName: "htGONCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGONCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBarnTrackDoorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGONBase(on root: SCNNode) {
        if root.childNode(withName: "htGONBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGONBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBarnTrackDoorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGONShadow(on root: SCNNode) {
        if root.childNode(withName: "htGONShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGONShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBarnTrackDoorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnTrackDoorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
