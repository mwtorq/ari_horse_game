import SceneKit
import UIKit

/// Soft HT SoftMartingaleBagMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMartingaleBagMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHXVBlooms(on: root)
        addHXVStems(on: root)
        addHXVLeaves(on: root)
        addHXVBees(on: root)
        addHXVDew(on: root)
        addHXVGrass(on: root)
        addHXVButterfly(on: root)
        addHXVStone(on: root)
        addHXVSoil(on: root)
        addHXVCloth(on: root)
        addHXVBase(on: root)
        addHXVShadow(on: root)
        polishSoftMartingaleBagMossCrestMaterials(on: root)
    }

    private static func addHXVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHXVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXVBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softMartingaleBagMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXVStems(on root: SCNNode) {
        if root.childNode(withName: "htHXVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXVStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softMartingaleBagMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHXVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHXVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXVLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softMartingaleBagMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHXVBees(on root: SCNNode) {
        if root.childNode(withName: "htHXVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXVBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softMartingaleBagMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXVDew(on root: SCNNode) {
        if root.childNode(withName: "htHXVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXVDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softMartingaleBagMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHXVGrass(on root: SCNNode) {
        if root.childNode(withName: "htHXVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXVGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softMartingaleBagMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHXVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHXVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXVButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softMartingaleBagMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXVStone(on root: SCNNode) {
        if root.childNode(withName: "htHXVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXVStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softMartingaleBagMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHXVSoil(on root: SCNNode) {
        if root.childNode(withName: "htHXVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXVSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softMartingaleBagMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXVCloth(on root: SCNNode) {
        if root.childNode(withName: "htHXVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXVCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softMartingaleBagMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXVBase(on root: SCNNode) {
        if root.childNode(withName: "htHXVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXVBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softMartingaleBagMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXVShadow(on root: SCNNode) {
        if root.childNode(withName: "htHXVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXVShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softMartingaleBagMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMartingaleBagMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
