import SceneKit
import UIKit

/// Soft HT SoftThreadSilverBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThreadSilverBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJYNBlooms(on: root)
        addJYNStems(on: root)
        addJYNLeaves(on: root)
        addJYNBees(on: root)
        addJYNDew(on: root)
        addJYNGrass(on: root)
        addJYNButterfly(on: root)
        addJYNStone(on: root)
        addJYNSoil(on: root)
        addJYNCloth(on: root)
        addJYNBase(on: root)
        addJYNShadow(on: root)
        polishSoftThreadSilverBarnMossCrestMaterials(on: root)
    }

    private static func addJYNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJYNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYNBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softThreadSilverBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYNStems(on root: SCNNode) {
        if root.childNode(withName: "htJYNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYNStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softThreadSilverBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJYNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJYNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYNLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softThreadSilverBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJYNBees(on root: SCNNode) {
        if root.childNode(withName: "htJYNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYNBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softThreadSilverBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYNDew(on root: SCNNode) {
        if root.childNode(withName: "htJYNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYNDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softThreadSilverBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJYNGrass(on root: SCNNode) {
        if root.childNode(withName: "htJYNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYNGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softThreadSilverBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJYNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJYNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYNButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softThreadSilverBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJYNStone(on root: SCNNode) {
        if root.childNode(withName: "htJYNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYNStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softThreadSilverBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJYNSoil(on root: SCNNode) {
        if root.childNode(withName: "htJYNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYNSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softThreadSilverBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYNCloth(on root: SCNNode) {
        if root.childNode(withName: "htJYNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYNCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softThreadSilverBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYNBase(on root: SCNNode) {
        if root.childNode(withName: "htJYNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYNBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softThreadSilverBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJYNShadow(on root: SCNNode) {
        if root.childNode(withName: "htJYNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJYNShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softThreadSilverBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThreadSilverBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
