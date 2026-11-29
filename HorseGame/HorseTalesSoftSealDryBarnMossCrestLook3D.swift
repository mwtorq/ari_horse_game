import SceneKit
import UIKit

/// Soft HT SoftSealDryBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSealDryBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJKNBlooms(on: root)
        addJKNStems(on: root)
        addJKNLeaves(on: root)
        addJKNBees(on: root)
        addJKNDew(on: root)
        addJKNGrass(on: root)
        addJKNButterfly(on: root)
        addJKNStone(on: root)
        addJKNSoil(on: root)
        addJKNCloth(on: root)
        addJKNBase(on: root)
        addJKNShadow(on: root)
        polishSoftSealDryBarnMossCrestMaterials(on: root)
    }

    private static func addJKNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJKNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKNBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSealDryBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKNStems(on root: SCNNode) {
        if root.childNode(withName: "htJKNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKNStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSealDryBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJKNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJKNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKNLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSealDryBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJKNBees(on root: SCNNode) {
        if root.childNode(withName: "htJKNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKNBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSealDryBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKNDew(on root: SCNNode) {
        if root.childNode(withName: "htJKNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKNDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSealDryBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJKNGrass(on root: SCNNode) {
        if root.childNode(withName: "htJKNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKNGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSealDryBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJKNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJKNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKNButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSealDryBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJKNStone(on root: SCNNode) {
        if root.childNode(withName: "htJKNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKNStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSealDryBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJKNSoil(on root: SCNNode) {
        if root.childNode(withName: "htJKNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKNSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSealDryBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKNCloth(on root: SCNNode) {
        if root.childNode(withName: "htJKNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKNCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSealDryBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKNBase(on root: SCNNode) {
        if root.childNode(withName: "htJKNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKNBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSealDryBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJKNShadow(on root: SCNNode) {
        if root.childNode(withName: "htJKNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJKNShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSealDryBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSealDryBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
