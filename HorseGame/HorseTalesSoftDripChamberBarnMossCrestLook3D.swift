import SceneKit
import UIKit

/// Soft HT SoftDripChamberBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDripChamberBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGDXBlooms(on: root)
        addGDXStems(on: root)
        addGDXLeaves(on: root)
        addGDXBees(on: root)
        addGDXDew(on: root)
        addGDXGrass(on: root)
        addGDXButterfly(on: root)
        addGDXStone(on: root)
        addGDXSoil(on: root)
        addGDXCloth(on: root)
        addGDXBase(on: root)
        addGDXShadow(on: root)
        polishSoftDripChamberBarnMossCrestMaterials(on: root)
    }

    private static func addGDXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGDXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDXBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softDripChamberBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDXStems(on root: SCNNode) {
        if root.childNode(withName: "htGDXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDXStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softDripChamberBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGDXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGDXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDXLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softDripChamberBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGDXBees(on root: SCNNode) {
        if root.childNode(withName: "htGDXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDXBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softDripChamberBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDXDew(on root: SCNNode) {
        if root.childNode(withName: "htGDXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDXDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softDripChamberBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGDXGrass(on root: SCNNode) {
        if root.childNode(withName: "htGDXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDXGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softDripChamberBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGDXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGDXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDXButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softDripChamberBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGDXStone(on root: SCNNode) {
        if root.childNode(withName: "htGDXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDXStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softDripChamberBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGDXSoil(on root: SCNNode) {
        if root.childNode(withName: "htGDXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDXSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDripChamberBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDXCloth(on root: SCNNode) {
        if root.childNode(withName: "htGDXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDXCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDripChamberBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDXBase(on root: SCNNode) {
        if root.childNode(withName: "htGDXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDXBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDripChamberBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGDXShadow(on root: SCNNode) {
        if root.childNode(withName: "htGDXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGDXShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softDripChamberBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDripChamberBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
