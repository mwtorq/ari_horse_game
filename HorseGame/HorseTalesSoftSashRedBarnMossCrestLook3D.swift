import SceneKit
import UIKit

/// Soft HT SoftSashRedBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSashRedBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addISNBlooms(on: root)
        addISNStems(on: root)
        addISNLeaves(on: root)
        addISNBees(on: root)
        addISNDew(on: root)
        addISNGrass(on: root)
        addISNButterfly(on: root)
        addISNStone(on: root)
        addISNSoil(on: root)
        addISNCloth(on: root)
        addISNBase(on: root)
        addISNShadow(on: root)
        polishSoftSashRedBarnMossCrestMaterials(on: root)
    }

    private static func addISNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htISNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISNBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSashRedBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISNStems(on root: SCNNode) {
        if root.childNode(withName: "htISNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISNStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSashRedBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addISNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htISNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISNLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSashRedBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addISNBees(on root: SCNNode) {
        if root.childNode(withName: "htISNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISNBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSashRedBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISNDew(on root: SCNNode) {
        if root.childNode(withName: "htISNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISNDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSashRedBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addISNGrass(on root: SCNNode) {
        if root.childNode(withName: "htISNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISNGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSashRedBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addISNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htISNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISNButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSashRedBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addISNStone(on root: SCNNode) {
        if root.childNode(withName: "htISNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISNStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSashRedBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addISNSoil(on root: SCNNode) {
        if root.childNode(withName: "htISNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISNSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSashRedBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISNCloth(on root: SCNNode) {
        if root.childNode(withName: "htISNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISNCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSashRedBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISNBase(on root: SCNNode) {
        if root.childNode(withName: "htISNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISNBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSashRedBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addISNShadow(on root: SCNNode) {
        if root.childNode(withName: "htISNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htISNShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSashRedBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSashRedBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
