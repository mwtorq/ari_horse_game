import SceneKit
import UIKit

/// Soft HT SoftNeedleHangerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNeedleHangerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKCXBlooms(on: root)
        addKCXStems(on: root)
        addKCXLeaves(on: root)
        addKCXBees(on: root)
        addKCXDew(on: root)
        addKCXGrass(on: root)
        addKCXButterfly(on: root)
        addKCXStone(on: root)
        addKCXSoil(on: root)
        addKCXCloth(on: root)
        addKCXBase(on: root)
        addKCXShadow(on: root)
        polishSoftNeedleHangerMossCrestMaterials(on: root)
    }

    private static func addKCXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKCXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCXBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softNeedleHangerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCXStems(on root: SCNNode) {
        if root.childNode(withName: "htKCXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCXStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softNeedleHangerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKCXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKCXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCXLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softNeedleHangerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKCXBees(on root: SCNNode) {
        if root.childNode(withName: "htKCXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCXBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softNeedleHangerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCXDew(on root: SCNNode) {
        if root.childNode(withName: "htKCXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCXDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softNeedleHangerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKCXGrass(on root: SCNNode) {
        if root.childNode(withName: "htKCXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCXGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softNeedleHangerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKCXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKCXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCXButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softNeedleHangerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKCXStone(on root: SCNNode) {
        if root.childNode(withName: "htKCXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCXStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softNeedleHangerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKCXSoil(on root: SCNNode) {
        if root.childNode(withName: "htKCXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCXSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softNeedleHangerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCXCloth(on root: SCNNode) {
        if root.childNode(withName: "htKCXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCXCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softNeedleHangerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCXBase(on root: SCNNode) {
        if root.childNode(withName: "htKCXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCXBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softNeedleHangerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKCXShadow(on root: SCNNode) {
        if root.childNode(withName: "htKCXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKCXShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softNeedleHangerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNeedleHangerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
