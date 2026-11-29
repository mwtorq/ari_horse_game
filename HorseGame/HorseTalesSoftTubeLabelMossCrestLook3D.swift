import SceneKit
import UIKit

/// Soft HT SoftTubeLabelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTubeLabelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJRNBlooms(on: root)
        addJRNStems(on: root)
        addJRNLeaves(on: root)
        addJRNBees(on: root)
        addJRNDew(on: root)
        addJRNGrass(on: root)
        addJRNButterfly(on: root)
        addJRNStone(on: root)
        addJRNSoil(on: root)
        addJRNCloth(on: root)
        addJRNBase(on: root)
        addJRNShadow(on: root)
        polishSoftTubeLabelMossCrestMaterials(on: root)
    }

    private static func addJRNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJRNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRNBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTubeLabelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJRNStems(on root: SCNNode) {
        if root.childNode(withName: "htJRNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRNStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTubeLabelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJRNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJRNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRNLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTubeLabelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJRNBees(on root: SCNNode) {
        if root.childNode(withName: "htJRNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRNBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTubeLabelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJRNDew(on root: SCNNode) {
        if root.childNode(withName: "htJRNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRNDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTubeLabelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJRNGrass(on root: SCNNode) {
        if root.childNode(withName: "htJRNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRNGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTubeLabelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJRNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJRNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRNButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTubeLabelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJRNStone(on root: SCNNode) {
        if root.childNode(withName: "htJRNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRNStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTubeLabelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJRNSoil(on root: SCNNode) {
        if root.childNode(withName: "htJRNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRNSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTubeLabelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJRNCloth(on root: SCNNode) {
        if root.childNode(withName: "htJRNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRNCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTubeLabelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJRNBase(on root: SCNNode) {
        if root.childNode(withName: "htJRNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRNBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTubeLabelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJRNShadow(on root: SCNNode) {
        if root.childNode(withName: "htJRNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJRNShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTubeLabelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTubeLabelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
