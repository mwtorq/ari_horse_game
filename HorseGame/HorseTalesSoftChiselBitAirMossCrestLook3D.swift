import SceneKit
import UIKit

/// Soft HT SoftChiselBitAirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChiselBitAirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addELHBlooms(on: root)
        addELHStems(on: root)
        addELHLeaves(on: root)
        addELHBees(on: root)
        addELHDew(on: root)
        addELHGrass(on: root)
        addELHButterfly(on: root)
        addELHStone(on: root)
        addELHSoil(on: root)
        addELHCloth(on: root)
        addELHBase(on: root)
        addELHShadow(on: root)
        polishSoftChiselBitAirMossCrestMaterials(on: root)
    }

    private static func addELHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htELHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softChiselBitAirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELHStems(on root: SCNNode) {
        if root.childNode(withName: "htELHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softChiselBitAirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addELHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htELHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softChiselBitAirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addELHBees(on root: SCNNode) {
        if root.childNode(withName: "htELHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softChiselBitAirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELHDew(on root: SCNNode) {
        if root.childNode(withName: "htELHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softChiselBitAirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addELHGrass(on root: SCNNode) {
        if root.childNode(withName: "htELHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softChiselBitAirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addELHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htELHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softChiselBitAirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addELHStone(on root: SCNNode) {
        if root.childNode(withName: "htELHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softChiselBitAirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addELHSoil(on root: SCNNode) {
        if root.childNode(withName: "htELHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChiselBitAirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELHCloth(on root: SCNNode) {
        if root.childNode(withName: "htELHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChiselBitAirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELHBase(on root: SCNNode) {
        if root.childNode(withName: "htELHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChiselBitAirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addELHShadow(on root: SCNNode) {
        if root.childNode(withName: "htELHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htELHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChiselBitAirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChiselBitAirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
