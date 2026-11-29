import SceneKit
import UIKit

/// Soft HT SoftBridleCheekMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBridleCheekMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHNVBlooms(on: root)
        addHNVStems(on: root)
        addHNVLeaves(on: root)
        addHNVBees(on: root)
        addHNVDew(on: root)
        addHNVGrass(on: root)
        addHNVButterfly(on: root)
        addHNVStone(on: root)
        addHNVSoil(on: root)
        addHNVCloth(on: root)
        addHNVBase(on: root)
        addHNVShadow(on: root)
        polishSoftBridleCheekMossCrestMaterials(on: root)
    }

    private static func addHNVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHNVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNVBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBridleCheekMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNVStems(on root: SCNNode) {
        if root.childNode(withName: "htHNVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNVStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBridleCheekMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHNVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHNVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNVLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBridleCheekMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHNVBees(on root: SCNNode) {
        if root.childNode(withName: "htHNVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNVBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBridleCheekMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNVDew(on root: SCNNode) {
        if root.childNode(withName: "htHNVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNVDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBridleCheekMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHNVGrass(on root: SCNNode) {
        if root.childNode(withName: "htHNVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNVGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBridleCheekMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHNVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHNVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNVButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBridleCheekMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHNVStone(on root: SCNNode) {
        if root.childNode(withName: "htHNVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNVStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBridleCheekMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHNVSoil(on root: SCNNode) {
        if root.childNode(withName: "htHNVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNVSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBridleCheekMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNVCloth(on root: SCNNode) {
        if root.childNode(withName: "htHNVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNVCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBridleCheekMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNVBase(on root: SCNNode) {
        if root.childNode(withName: "htHNVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNVBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBridleCheekMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHNVShadow(on root: SCNNode) {
        if root.childNode(withName: "htHNVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHNVShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBridleCheekMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBridleCheekMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
