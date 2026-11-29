import SceneKit
import UIKit

/// Soft HT SoftBulrushMeadowCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBulrushMeadowCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBulBlooms(on: root)
        addBulStems(on: root)
        addBulLeaves(on: root)
        addBulBees(on: root)
        addBulDew(on: root)
        addBulGrass(on: root)
        addBulButterfly(on: root)
        addBulStone(on: root)
        addBulSoil(on: root)
        addBulCloth(on: root)
        addBulBase(on: root)
        addBulShadow(on: root)
        polishSoftBulrushMeadowCrestMaterials(on: root)
    }

    private static func addBulBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBulBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBulBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBulrushMeadowCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBulStems(on root: SCNNode) {
        if root.childNode(withName: "htBulStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBulStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBulrushMeadowCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBulLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBulLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBulLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBulrushMeadowCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBulBees(on root: SCNNode) {
        if root.childNode(withName: "htBulBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBulBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBulrushMeadowCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBulDew(on root: SCNNode) {
        if root.childNode(withName: "htBulDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBulDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBulrushMeadowCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBulGrass(on root: SCNNode) {
        if root.childNode(withName: "htBulGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBulGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBulrushMeadowCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBulButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBulButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBulButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBulrushMeadowCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBulStone(on root: SCNNode) {
        if root.childNode(withName: "htBulStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBulStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBulrushMeadowCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBulSoil(on root: SCNNode) {
        if root.childNode(withName: "htBulSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBulSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBulrushMeadowCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBulCloth(on root: SCNNode) {
        if root.childNode(withName: "htBulCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBulCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBulrushMeadowCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBulBase(on root: SCNNode) {
        if root.childNode(withName: "htBulBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBulBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBulrushMeadowCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBulShadow(on root: SCNNode) {
        if root.childNode(withName: "htBulShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBulShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBulrushMeadowCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBulrushMeadowCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
