import SceneKit
import UIKit

/// Soft HT SoftWaterBackflowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWaterBackflowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGXMBlooms(on: root)
        addGXMStems(on: root)
        addGXMLeaves(on: root)
        addGXMBees(on: root)
        addGXMDew(on: root)
        addGXMGrass(on: root)
        addGXMButterfly(on: root)
        addGXMStone(on: root)
        addGXMSoil(on: root)
        addGXMCloth(on: root)
        addGXMBase(on: root)
        addGXMShadow(on: root)
        polishSoftWaterBackflowMossCrestMaterials(on: root)
    }

    private static func addGXMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGXMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXMBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWaterBackflowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXMStems(on root: SCNNode) {
        if root.childNode(withName: "htGXMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXMStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWaterBackflowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGXMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGXMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXMLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWaterBackflowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGXMBees(on root: SCNNode) {
        if root.childNode(withName: "htGXMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXMBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWaterBackflowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXMDew(on root: SCNNode) {
        if root.childNode(withName: "htGXMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXMDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWaterBackflowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGXMGrass(on root: SCNNode) {
        if root.childNode(withName: "htGXMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXMGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWaterBackflowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGXMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGXMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXMButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWaterBackflowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGXMStone(on root: SCNNode) {
        if root.childNode(withName: "htGXMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXMStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWaterBackflowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGXMSoil(on root: SCNNode) {
        if root.childNode(withName: "htGXMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXMSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWaterBackflowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXMCloth(on root: SCNNode) {
        if root.childNode(withName: "htGXMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXMCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWaterBackflowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXMBase(on root: SCNNode) {
        if root.childNode(withName: "htGXMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXMBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWaterBackflowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGXMShadow(on root: SCNNode) {
        if root.childNode(withName: "htGXMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGXMShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWaterBackflowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWaterBackflowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
