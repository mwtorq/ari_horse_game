import SceneKit
import UIKit

/// Soft HT SoftAviationSnipSMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAviationSnipSMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEVLBlooms(on: root)
        addEVLStems(on: root)
        addEVLLeaves(on: root)
        addEVLBees(on: root)
        addEVLDew(on: root)
        addEVLGrass(on: root)
        addEVLButterfly(on: root)
        addEVLStone(on: root)
        addEVLSoil(on: root)
        addEVLCloth(on: root)
        addEVLBase(on: root)
        addEVLShadow(on: root)
        polishSoftAviationSnipSMossCrestMaterials(on: root)
    }

    private static func addEVLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEVLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVLBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softAviationSnipSMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVLStems(on root: SCNNode) {
        if root.childNode(withName: "htEVLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVLStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softAviationSnipSMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEVLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEVLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVLLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softAviationSnipSMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEVLBees(on root: SCNNode) {
        if root.childNode(withName: "htEVLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVLBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softAviationSnipSMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVLDew(on root: SCNNode) {
        if root.childNode(withName: "htEVLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVLDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softAviationSnipSMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEVLGrass(on root: SCNNode) {
        if root.childNode(withName: "htEVLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVLGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softAviationSnipSMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEVLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEVLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVLButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softAviationSnipSMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEVLStone(on root: SCNNode) {
        if root.childNode(withName: "htEVLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVLStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softAviationSnipSMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEVLSoil(on root: SCNNode) {
        if root.childNode(withName: "htEVLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVLSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softAviationSnipSMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVLCloth(on root: SCNNode) {
        if root.childNode(withName: "htEVLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVLCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softAviationSnipSMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVLBase(on root: SCNNode) {
        if root.childNode(withName: "htEVLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVLBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softAviationSnipSMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEVLShadow(on root: SCNNode) {
        if root.childNode(withName: "htEVLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEVLShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softAviationSnipSMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAviationSnipSMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
