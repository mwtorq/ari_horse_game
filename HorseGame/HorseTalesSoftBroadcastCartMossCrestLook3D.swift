import SceneKit
import UIKit

/// Soft HT SoftBroadcastCartMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBroadcastCartMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDMRBlooms(on: root)
        addDMRStems(on: root)
        addDMRLeaves(on: root)
        addDMRBees(on: root)
        addDMRDew(on: root)
        addDMRGrass(on: root)
        addDMRButterfly(on: root)
        addDMRStone(on: root)
        addDMRSoil(on: root)
        addDMRCloth(on: root)
        addDMRBase(on: root)
        addDMRShadow(on: root)
        polishSoftBroadcastCartMossCrestMaterials(on: root)
    }

    private static func addDMRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDMRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMRBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBroadcastCartMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMRStems(on root: SCNNode) {
        if root.childNode(withName: "htDMRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMRStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBroadcastCartMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDMRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDMRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMRLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBroadcastCartMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDMRBees(on root: SCNNode) {
        if root.childNode(withName: "htDMRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMRBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBroadcastCartMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMRDew(on root: SCNNode) {
        if root.childNode(withName: "htDMRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMRDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBroadcastCartMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDMRGrass(on root: SCNNode) {
        if root.childNode(withName: "htDMRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMRGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBroadcastCartMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDMRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDMRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMRButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBroadcastCartMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMRStone(on root: SCNNode) {
        if root.childNode(withName: "htDMRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMRStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBroadcastCartMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDMRSoil(on root: SCNNode) {
        if root.childNode(withName: "htDMRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMRSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBroadcastCartMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMRCloth(on root: SCNNode) {
        if root.childNode(withName: "htDMRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMRCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBroadcastCartMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMRBase(on root: SCNNode) {
        if root.childNode(withName: "htDMRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMRBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBroadcastCartMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMRShadow(on root: SCNNode) {
        if root.childNode(withName: "htDMRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMRShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBroadcastCartMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBroadcastCartMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
