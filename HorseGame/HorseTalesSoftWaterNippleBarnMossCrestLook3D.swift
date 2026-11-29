import SceneKit
import UIKit

/// Soft HT SoftWaterNippleBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWaterNippleBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGWXBlooms(on: root)
        addGWXStems(on: root)
        addGWXLeaves(on: root)
        addGWXBees(on: root)
        addGWXDew(on: root)
        addGWXGrass(on: root)
        addGWXButterfly(on: root)
        addGWXStone(on: root)
        addGWXSoil(on: root)
        addGWXCloth(on: root)
        addGWXBase(on: root)
        addGWXShadow(on: root)
        polishSoftWaterNippleBarnMossCrestMaterials(on: root)
    }

    private static func addGWXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGWXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWXBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWaterNippleBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWXStems(on root: SCNNode) {
        if root.childNode(withName: "htGWXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWXStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWaterNippleBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGWXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGWXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWXLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWaterNippleBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGWXBees(on root: SCNNode) {
        if root.childNode(withName: "htGWXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWXBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWaterNippleBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWXDew(on root: SCNNode) {
        if root.childNode(withName: "htGWXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWXDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWaterNippleBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGWXGrass(on root: SCNNode) {
        if root.childNode(withName: "htGWXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWXGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWaterNippleBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGWXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGWXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWXButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWaterNippleBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGWXStone(on root: SCNNode) {
        if root.childNode(withName: "htGWXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWXStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWaterNippleBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGWXSoil(on root: SCNNode) {
        if root.childNode(withName: "htGWXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWXSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWaterNippleBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWXCloth(on root: SCNNode) {
        if root.childNode(withName: "htGWXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWXCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWaterNippleBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWXBase(on root: SCNNode) {
        if root.childNode(withName: "htGWXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWXBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWaterNippleBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGWXShadow(on root: SCNNode) {
        if root.childNode(withName: "htGWXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGWXShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWaterNippleBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWaterNippleBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
