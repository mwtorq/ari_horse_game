import SceneKit
import UIKit

/// Soft HT SoftTriangleRingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTriangleRingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCOVBlooms(on: root)
        addCOVStems(on: root)
        addCOVLeaves(on: root)
        addCOVBees(on: root)
        addCOVDew(on: root)
        addCOVGrass(on: root)
        addCOVButterfly(on: root)
        addCOVStone(on: root)
        addCOVSoil(on: root)
        addCOVCloth(on: root)
        addCOVBase(on: root)
        addCOVShadow(on: root)
        polishSoftTriangleRingMossCrestMaterials(on: root)
    }

    private static func addCOVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCOVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOVBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softTriangleRingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOVStems(on root: SCNNode) {
        if root.childNode(withName: "htCOVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOVStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softTriangleRingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCOVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCOVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOVLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softTriangleRingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCOVBees(on root: SCNNode) {
        if root.childNode(withName: "htCOVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOVBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softTriangleRingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOVDew(on root: SCNNode) {
        if root.childNode(withName: "htCOVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOVDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softTriangleRingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCOVGrass(on root: SCNNode) {
        if root.childNode(withName: "htCOVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOVGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softTriangleRingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCOVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCOVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOVButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softTriangleRingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCOVStone(on root: SCNNode) {
        if root.childNode(withName: "htCOVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOVStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softTriangleRingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCOVSoil(on root: SCNNode) {
        if root.childNode(withName: "htCOVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOVSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTriangleRingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOVCloth(on root: SCNNode) {
        if root.childNode(withName: "htCOVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOVCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTriangleRingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOVBase(on root: SCNNode) {
        if root.childNode(withName: "htCOVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOVBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTriangleRingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCOVShadow(on root: SCNNode) {
        if root.childNode(withName: "htCOVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCOVShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTriangleRingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTriangleRingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
