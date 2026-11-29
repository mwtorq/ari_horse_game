import SceneKit
import UIKit

/// Soft HT SoftRollTrayBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRollTrayBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJTNBlooms(on: root)
        addJTNStems(on: root)
        addJTNLeaves(on: root)
        addJTNBees(on: root)
        addJTNDew(on: root)
        addJTNGrass(on: root)
        addJTNButterfly(on: root)
        addJTNStone(on: root)
        addJTNSoil(on: root)
        addJTNCloth(on: root)
        addJTNBase(on: root)
        addJTNShadow(on: root)
        polishSoftRollTrayBarnMossCrestMaterials(on: root)
    }

    private static func addJTNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJTNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTNBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRollTrayBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTNStems(on root: SCNNode) {
        if root.childNode(withName: "htJTNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTNStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRollTrayBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJTNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJTNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTNLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRollTrayBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJTNBees(on root: SCNNode) {
        if root.childNode(withName: "htJTNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTNBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRollTrayBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTNDew(on root: SCNNode) {
        if root.childNode(withName: "htJTNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTNDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRollTrayBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJTNGrass(on root: SCNNode) {
        if root.childNode(withName: "htJTNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTNGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRollTrayBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJTNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJTNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTNButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRollTrayBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTNStone(on root: SCNNode) {
        if root.childNode(withName: "htJTNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTNStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRollTrayBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJTNSoil(on root: SCNNode) {
        if root.childNode(withName: "htJTNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTNSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRollTrayBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTNCloth(on root: SCNNode) {
        if root.childNode(withName: "htJTNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTNCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRollTrayBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTNBase(on root: SCNNode) {
        if root.childNode(withName: "htJTNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTNBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRollTrayBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTNShadow(on root: SCNNode) {
        if root.childNode(withName: "htJTNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTNShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRollTrayBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRollTrayBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
