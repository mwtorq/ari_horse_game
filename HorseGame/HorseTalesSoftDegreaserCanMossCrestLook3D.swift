import SceneKit
import UIKit

/// Soft HT SoftDegreaserCanMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDegreaserCanMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCTNBlooms(on: root)
        addCTNStems(on: root)
        addCTNLeaves(on: root)
        addCTNBees(on: root)
        addCTNDew(on: root)
        addCTNGrass(on: root)
        addCTNButterfly(on: root)
        addCTNStone(on: root)
        addCTNSoil(on: root)
        addCTNCloth(on: root)
        addCTNBase(on: root)
        addCTNShadow(on: root)
        polishSoftDegreaserCanMossCrestMaterials(on: root)
    }

    private static func addCTNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCTNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTNBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDegreaserCanMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTNStems(on root: SCNNode) {
        if root.childNode(withName: "htCTNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTNStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDegreaserCanMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCTNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCTNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTNLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDegreaserCanMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCTNBees(on root: SCNNode) {
        if root.childNode(withName: "htCTNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTNBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDegreaserCanMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTNDew(on root: SCNNode) {
        if root.childNode(withName: "htCTNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTNDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDegreaserCanMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCTNGrass(on root: SCNNode) {
        if root.childNode(withName: "htCTNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTNGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDegreaserCanMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCTNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCTNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTNButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDegreaserCanMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTNStone(on root: SCNNode) {
        if root.childNode(withName: "htCTNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTNStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDegreaserCanMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCTNSoil(on root: SCNNode) {
        if root.childNode(withName: "htCTNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTNSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDegreaserCanMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTNCloth(on root: SCNNode) {
        if root.childNode(withName: "htCTNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTNCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDegreaserCanMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTNBase(on root: SCNNode) {
        if root.childNode(withName: "htCTNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTNBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDegreaserCanMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTNShadow(on root: SCNNode) {
        if root.childNode(withName: "htCTNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTNShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDegreaserCanMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDegreaserCanMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
