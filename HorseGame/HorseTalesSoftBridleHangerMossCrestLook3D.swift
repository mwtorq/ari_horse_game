import SceneKit
import UIKit

/// Soft HT SoftBridleHangerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBridleHangerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHOVBlooms(on: root)
        addHOVStems(on: root)
        addHOVLeaves(on: root)
        addHOVBees(on: root)
        addHOVDew(on: root)
        addHOVGrass(on: root)
        addHOVButterfly(on: root)
        addHOVStone(on: root)
        addHOVSoil(on: root)
        addHOVCloth(on: root)
        addHOVBase(on: root)
        addHOVShadow(on: root)
        polishSoftBridleHangerMossCrestMaterials(on: root)
    }

    private static func addHOVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHOVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOVBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softBridleHangerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHOVStems(on root: SCNNode) {
        if root.childNode(withName: "htHOVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOVStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softBridleHangerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHOVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHOVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOVLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softBridleHangerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHOVBees(on root: SCNNode) {
        if root.childNode(withName: "htHOVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOVBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softBridleHangerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHOVDew(on root: SCNNode) {
        if root.childNode(withName: "htHOVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOVDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softBridleHangerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHOVGrass(on root: SCNNode) {
        if root.childNode(withName: "htHOVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOVGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softBridleHangerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHOVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHOVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOVButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softBridleHangerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHOVStone(on root: SCNNode) {
        if root.childNode(withName: "htHOVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOVStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softBridleHangerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHOVSoil(on root: SCNNode) {
        if root.childNode(withName: "htHOVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOVSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBridleHangerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHOVCloth(on root: SCNNode) {
        if root.childNode(withName: "htHOVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOVCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBridleHangerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHOVBase(on root: SCNNode) {
        if root.childNode(withName: "htHOVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOVBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBridleHangerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHOVShadow(on root: SCNNode) {
        if root.childNode(withName: "htHOVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOVShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softBridleHangerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBridleHangerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
