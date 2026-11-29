import SceneKit
import UIKit

/// Soft HT SoftBroadcastSeederMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBroadcastSeederMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCANBlooms(on: root)
        addCANStems(on: root)
        addCANLeaves(on: root)
        addCANBees(on: root)
        addCANDew(on: root)
        addCANGrass(on: root)
        addCANButterfly(on: root)
        addCANStone(on: root)
        addCANSoil(on: root)
        addCANCloth(on: root)
        addCANBase(on: root)
        addCANShadow(on: root)
        polishSoftBroadcastSeederMossCrestMaterials(on: root)
    }

    private static func addCANBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCANBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCANBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBroadcastSeederMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCANStems(on root: SCNNode) {
        if root.childNode(withName: "htCANStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCANStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBroadcastSeederMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCANLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCANLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCANLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBroadcastSeederMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCANBees(on root: SCNNode) {
        if root.childNode(withName: "htCANBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCANBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBroadcastSeederMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCANDew(on root: SCNNode) {
        if root.childNode(withName: "htCANDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCANDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBroadcastSeederMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCANGrass(on root: SCNNode) {
        if root.childNode(withName: "htCANGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCANGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBroadcastSeederMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCANButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCANButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCANButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBroadcastSeederMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCANStone(on root: SCNNode) {
        if root.childNode(withName: "htCANStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCANStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBroadcastSeederMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCANSoil(on root: SCNNode) {
        if root.childNode(withName: "htCANSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCANSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBroadcastSeederMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCANCloth(on root: SCNNode) {
        if root.childNode(withName: "htCANCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCANCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBroadcastSeederMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCANBase(on root: SCNNode) {
        if root.childNode(withName: "htCANBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCANBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBroadcastSeederMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCANShadow(on root: SCNNode) {
        if root.childNode(withName: "htCANShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCANShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBroadcastSeederMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBroadcastSeederMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
