import SceneKit
import UIKit

/// Soft HT SoftChampionLabelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChampionLabelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJBNBlooms(on: root)
        addJBNStems(on: root)
        addJBNLeaves(on: root)
        addJBNBees(on: root)
        addJBNDew(on: root)
        addJBNGrass(on: root)
        addJBNButterfly(on: root)
        addJBNStone(on: root)
        addJBNSoil(on: root)
        addJBNCloth(on: root)
        addJBNBase(on: root)
        addJBNShadow(on: root)
        polishSoftChampionLabelMossCrestMaterials(on: root)
    }

    private static func addJBNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJBNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBNBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softChampionLabelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBNStems(on root: SCNNode) {
        if root.childNode(withName: "htJBNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBNStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softChampionLabelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJBNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJBNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBNLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softChampionLabelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJBNBees(on root: SCNNode) {
        if root.childNode(withName: "htJBNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBNBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softChampionLabelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBNDew(on root: SCNNode) {
        if root.childNode(withName: "htJBNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBNDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softChampionLabelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJBNGrass(on root: SCNNode) {
        if root.childNode(withName: "htJBNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBNGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softChampionLabelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJBNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJBNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBNButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softChampionLabelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJBNStone(on root: SCNNode) {
        if root.childNode(withName: "htJBNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBNStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softChampionLabelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJBNSoil(on root: SCNNode) {
        if root.childNode(withName: "htJBNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBNSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChampionLabelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBNCloth(on root: SCNNode) {
        if root.childNode(withName: "htJBNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBNCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChampionLabelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBNBase(on root: SCNNode) {
        if root.childNode(withName: "htJBNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBNBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChampionLabelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJBNShadow(on root: SCNNode) {
        if root.childNode(withName: "htJBNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJBNShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChampionLabelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChampionLabelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
