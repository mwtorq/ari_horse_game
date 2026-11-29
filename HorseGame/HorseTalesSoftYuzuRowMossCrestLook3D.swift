import SceneKit
import UIKit

/// Soft HT SoftYuzuRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftYuzuRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAGVBlooms(on: root)
        addAGVStems(on: root)
        addAGVLeaves(on: root)
        addAGVBees(on: root)
        addAGVDew(on: root)
        addAGVGrass(on: root)
        addAGVButterfly(on: root)
        addAGVStone(on: root)
        addAGVSoil(on: root)
        addAGVCloth(on: root)
        addAGVBase(on: root)
        addAGVShadow(on: root)
        polishSoftYuzuRowMossCrestMaterials(on: root)
    }

    private static func addAGVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAGVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGVBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softYuzuRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGVStems(on root: SCNNode) {
        if root.childNode(withName: "htAGVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGVStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softYuzuRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAGVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAGVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGVLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softYuzuRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAGVBees(on root: SCNNode) {
        if root.childNode(withName: "htAGVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGVBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softYuzuRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGVDew(on root: SCNNode) {
        if root.childNode(withName: "htAGVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGVDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softYuzuRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAGVGrass(on root: SCNNode) {
        if root.childNode(withName: "htAGVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGVGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softYuzuRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAGVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAGVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGVButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softYuzuRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAGVStone(on root: SCNNode) {
        if root.childNode(withName: "htAGVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGVStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softYuzuRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAGVSoil(on root: SCNNode) {
        if root.childNode(withName: "htAGVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGVSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softYuzuRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGVCloth(on root: SCNNode) {
        if root.childNode(withName: "htAGVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGVCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softYuzuRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGVBase(on root: SCNNode) {
        if root.childNode(withName: "htAGVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGVBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softYuzuRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAGVShadow(on root: SCNNode) {
        if root.childNode(withName: "htAGVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAGVShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softYuzuRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftYuzuRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
