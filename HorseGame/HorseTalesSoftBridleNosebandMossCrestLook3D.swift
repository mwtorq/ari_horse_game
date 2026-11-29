import SceneKit
import UIKit

/// Soft HT SoftBridleNosebandMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBridleNosebandMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHNWBlooms(on: root)
        addHNWStems(on: root)
        addHNWLeaves(on: root)
        addHNWBees(on: root)
        addHNWDew(on: root)
        addHNWGrass(on: root)
        addHNWButterfly(on: root)
        addHNWStone(on: root)
        addHNWSoil(on: root)
        addHNWCloth(on: root)
        addHNWBase(on: root)
        addHNWShadow(on: root)
        polishSoftBridleNosebandMossCrestMaterials(on: root)
    }

    private static func addHNWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHNWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNWBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBridleNosebandMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNWStems(on root: SCNNode) {
        if root.childNode(withName: "htHNWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNWStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBridleNosebandMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHNWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHNWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNWLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBridleNosebandMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHNWBees(on root: SCNNode) {
        if root.childNode(withName: "htHNWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNWBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBridleNosebandMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNWDew(on root: SCNNode) {
        if root.childNode(withName: "htHNWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNWDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBridleNosebandMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHNWGrass(on root: SCNNode) {
        if root.childNode(withName: "htHNWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNWGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBridleNosebandMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHNWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHNWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNWButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBridleNosebandMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNWStone(on root: SCNNode) {
        if root.childNode(withName: "htHNWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNWStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBridleNosebandMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHNWSoil(on root: SCNNode) {
        if root.childNode(withName: "htHNWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNWSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBridleNosebandMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNWCloth(on root: SCNNode) {
        if root.childNode(withName: "htHNWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNWCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBridleNosebandMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNWBase(on root: SCNNode) {
        if root.childNode(withName: "htHNWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNWBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBridleNosebandMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNWShadow(on root: SCNNode) {
        if root.childNode(withName: "htHNWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNWShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBridleNosebandMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBridleNosebandMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
