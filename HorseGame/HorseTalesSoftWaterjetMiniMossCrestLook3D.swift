import SceneKit
import UIKit

/// Soft HT SoftWaterjetMiniMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWaterjetMiniMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEWRBlooms(on: root)
        addEWRStems(on: root)
        addEWRLeaves(on: root)
        addEWRBees(on: root)
        addEWRDew(on: root)
        addEWRGrass(on: root)
        addEWRButterfly(on: root)
        addEWRStone(on: root)
        addEWRSoil(on: root)
        addEWRCloth(on: root)
        addEWRBase(on: root)
        addEWRShadow(on: root)
        polishSoftWaterjetMiniMossCrestMaterials(on: root)
    }

    private static func addEWRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEWRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWRBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softWaterjetMiniMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWRStems(on root: SCNNode) {
        if root.childNode(withName: "htEWRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWRStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softWaterjetMiniMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEWRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEWRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWRLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softWaterjetMiniMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEWRBees(on root: SCNNode) {
        if root.childNode(withName: "htEWRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWRBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softWaterjetMiniMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWRDew(on root: SCNNode) {
        if root.childNode(withName: "htEWRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWRDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softWaterjetMiniMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEWRGrass(on root: SCNNode) {
        if root.childNode(withName: "htEWRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWRGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softWaterjetMiniMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEWRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEWRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWRButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softWaterjetMiniMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWRStone(on root: SCNNode) {
        if root.childNode(withName: "htEWRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWRStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softWaterjetMiniMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEWRSoil(on root: SCNNode) {
        if root.childNode(withName: "htEWRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWRSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWaterjetMiniMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWRCloth(on root: SCNNode) {
        if root.childNode(withName: "htEWRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWRCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWaterjetMiniMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWRBase(on root: SCNNode) {
        if root.childNode(withName: "htEWRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWRBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWaterjetMiniMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWRShadow(on root: SCNNode) {
        if root.childNode(withName: "htEWRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWRShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWaterjetMiniMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWaterjetMiniMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
