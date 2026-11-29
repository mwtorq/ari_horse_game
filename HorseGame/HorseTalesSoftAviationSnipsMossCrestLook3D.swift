import SceneKit
import UIKit

/// Soft HT SoftAviationSnipsMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAviationSnipsMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCWVBlooms(on: root)
        addCWVStems(on: root)
        addCWVLeaves(on: root)
        addCWVBees(on: root)
        addCWVDew(on: root)
        addCWVGrass(on: root)
        addCWVButterfly(on: root)
        addCWVStone(on: root)
        addCWVSoil(on: root)
        addCWVCloth(on: root)
        addCWVBase(on: root)
        addCWVShadow(on: root)
        polishSoftAviationSnipsMossCrestMaterials(on: root)
    }

    private static func addCWVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCWVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWVBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softAviationSnipsMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWVStems(on root: SCNNode) {
        if root.childNode(withName: "htCWVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWVStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softAviationSnipsMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCWVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCWVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWVLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softAviationSnipsMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCWVBees(on root: SCNNode) {
        if root.childNode(withName: "htCWVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWVBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softAviationSnipsMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWVDew(on root: SCNNode) {
        if root.childNode(withName: "htCWVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWVDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softAviationSnipsMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCWVGrass(on root: SCNNode) {
        if root.childNode(withName: "htCWVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWVGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softAviationSnipsMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCWVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCWVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWVButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softAviationSnipsMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWVStone(on root: SCNNode) {
        if root.childNode(withName: "htCWVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWVStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softAviationSnipsMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCWVSoil(on root: SCNNode) {
        if root.childNode(withName: "htCWVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWVSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAviationSnipsMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWVCloth(on root: SCNNode) {
        if root.childNode(withName: "htCWVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWVCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAviationSnipsMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWVBase(on root: SCNNode) {
        if root.childNode(withName: "htCWVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWVBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAviationSnipsMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWVShadow(on root: SCNNode) {
        if root.childNode(withName: "htCWVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWVShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softAviationSnipsMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAviationSnipsMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
