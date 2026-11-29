import SceneKit
import UIKit

/// Soft HT SoftReverseFlowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftReverseFlowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEXXBlooms(on: root)
        addEXXStems(on: root)
        addEXXLeaves(on: root)
        addEXXBees(on: root)
        addEXXDew(on: root)
        addEXXGrass(on: root)
        addEXXButterfly(on: root)
        addEXXStone(on: root)
        addEXXSoil(on: root)
        addEXXCloth(on: root)
        addEXXBase(on: root)
        addEXXShadow(on: root)
        polishSoftReverseFlowMossCrestMaterials(on: root)
    }

    private static func addEXXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEXXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXXBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softReverseFlowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXXStems(on root: SCNNode) {
        if root.childNode(withName: "htEXXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXXStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softReverseFlowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEXXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEXXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXXLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softReverseFlowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEXXBees(on root: SCNNode) {
        if root.childNode(withName: "htEXXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXXBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softReverseFlowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXXDew(on root: SCNNode) {
        if root.childNode(withName: "htEXXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXXDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softReverseFlowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEXXGrass(on root: SCNNode) {
        if root.childNode(withName: "htEXXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXXGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softReverseFlowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEXXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEXXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXXButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softReverseFlowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXXStone(on root: SCNNode) {
        if root.childNode(withName: "htEXXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXXStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softReverseFlowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEXXSoil(on root: SCNNode) {
        if root.childNode(withName: "htEXXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXXSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softReverseFlowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXXCloth(on root: SCNNode) {
        if root.childNode(withName: "htEXXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXXCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softReverseFlowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXXBase(on root: SCNNode) {
        if root.childNode(withName: "htEXXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXXBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softReverseFlowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXXShadow(on root: SCNNode) {
        if root.childNode(withName: "htEXXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXXShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softReverseFlowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftReverseFlowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
