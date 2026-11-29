import SceneKit
import UIKit

/// Soft HT SoftBuckleClipBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBuckleClipBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKPNBlooms(on: root)
        addKPNStems(on: root)
        addKPNLeaves(on: root)
        addKPNBees(on: root)
        addKPNDew(on: root)
        addKPNGrass(on: root)
        addKPNButterfly(on: root)
        addKPNStone(on: root)
        addKPNSoil(on: root)
        addKPNCloth(on: root)
        addKPNBase(on: root)
        addKPNShadow(on: root)
        polishSoftBuckleClipBarnMossCrestMaterials(on: root)
    }

    private static func addKPNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKPNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPNBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softBuckleClipBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKPNStems(on root: SCNNode) {
        if root.childNode(withName: "htKPNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPNStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softBuckleClipBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKPNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKPNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPNLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softBuckleClipBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKPNBees(on root: SCNNode) {
        if root.childNode(withName: "htKPNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPNBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softBuckleClipBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKPNDew(on root: SCNNode) {
        if root.childNode(withName: "htKPNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPNDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softBuckleClipBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKPNGrass(on root: SCNNode) {
        if root.childNode(withName: "htKPNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPNGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softBuckleClipBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKPNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKPNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPNButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softBuckleClipBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKPNStone(on root: SCNNode) {
        if root.childNode(withName: "htKPNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPNStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softBuckleClipBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKPNSoil(on root: SCNNode) {
        if root.childNode(withName: "htKPNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPNSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBuckleClipBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKPNCloth(on root: SCNNode) {
        if root.childNode(withName: "htKPNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPNCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBuckleClipBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKPNBase(on root: SCNNode) {
        if root.childNode(withName: "htKPNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPNBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBuckleClipBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKPNShadow(on root: SCNNode) {
        if root.childNode(withName: "htKPNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPNShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBuckleClipBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBuckleClipBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
