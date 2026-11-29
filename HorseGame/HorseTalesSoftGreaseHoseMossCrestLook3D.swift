import SceneKit
import UIKit

/// Soft HT SoftGreaseHoseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGreaseHoseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCRVBlooms(on: root)
        addCRVStems(on: root)
        addCRVLeaves(on: root)
        addCRVBees(on: root)
        addCRVDew(on: root)
        addCRVGrass(on: root)
        addCRVButterfly(on: root)
        addCRVStone(on: root)
        addCRVSoil(on: root)
        addCRVCloth(on: root)
        addCRVBase(on: root)
        addCRVShadow(on: root)
        polishSoftGreaseHoseMossCrestMaterials(on: root)
    }

    private static func addCRVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCRVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRVBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softGreaseHoseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRVStems(on root: SCNNode) {
        if root.childNode(withName: "htCRVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRVStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softGreaseHoseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCRVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCRVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRVLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softGreaseHoseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCRVBees(on root: SCNNode) {
        if root.childNode(withName: "htCRVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRVBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softGreaseHoseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRVDew(on root: SCNNode) {
        if root.childNode(withName: "htCRVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRVDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softGreaseHoseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCRVGrass(on root: SCNNode) {
        if root.childNode(withName: "htCRVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRVGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softGreaseHoseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCRVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCRVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRVButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softGreaseHoseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCRVStone(on root: SCNNode) {
        if root.childNode(withName: "htCRVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRVStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softGreaseHoseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCRVSoil(on root: SCNNode) {
        if root.childNode(withName: "htCRVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRVSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGreaseHoseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRVCloth(on root: SCNNode) {
        if root.childNode(withName: "htCRVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRVCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGreaseHoseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRVBase(on root: SCNNode) {
        if root.childNode(withName: "htCRVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRVBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGreaseHoseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCRVShadow(on root: SCNNode) {
        if root.childNode(withName: "htCRVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCRVShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGreaseHoseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGreaseHoseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
