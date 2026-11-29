import SceneKit
import UIKit

/// Soft HT SoftWaxRemoverMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWaxRemoverMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEOXBlooms(on: root)
        addEOXStems(on: root)
        addEOXLeaves(on: root)
        addEOXBees(on: root)
        addEOXDew(on: root)
        addEOXGrass(on: root)
        addEOXButterfly(on: root)
        addEOXStone(on: root)
        addEOXSoil(on: root)
        addEOXCloth(on: root)
        addEOXBase(on: root)
        addEOXShadow(on: root)
        polishSoftWaxRemoverMossCrestMaterials(on: root)
    }

    private static func addEOXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEOXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOXBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softWaxRemoverMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEOXStems(on root: SCNNode) {
        if root.childNode(withName: "htEOXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOXStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softWaxRemoverMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEOXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEOXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOXLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softWaxRemoverMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEOXBees(on root: SCNNode) {
        if root.childNode(withName: "htEOXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOXBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softWaxRemoverMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEOXDew(on root: SCNNode) {
        if root.childNode(withName: "htEOXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOXDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softWaxRemoverMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEOXGrass(on root: SCNNode) {
        if root.childNode(withName: "htEOXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOXGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softWaxRemoverMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEOXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEOXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOXButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softWaxRemoverMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEOXStone(on root: SCNNode) {
        if root.childNode(withName: "htEOXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOXStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softWaxRemoverMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEOXSoil(on root: SCNNode) {
        if root.childNode(withName: "htEOXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOXSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWaxRemoverMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEOXCloth(on root: SCNNode) {
        if root.childNode(withName: "htEOXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOXCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWaxRemoverMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEOXBase(on root: SCNNode) {
        if root.childNode(withName: "htEOXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOXBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWaxRemoverMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEOXShadow(on root: SCNNode) {
        if root.childNode(withName: "htEOXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEOXShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWaxRemoverMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWaxRemoverMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
