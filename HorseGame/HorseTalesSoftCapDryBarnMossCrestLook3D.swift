import SceneKit
import UIKit

/// Soft HT SoftCapDryBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCapDryBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJWVBlooms(on: root)
        addJWVStems(on: root)
        addJWVLeaves(on: root)
        addJWVBees(on: root)
        addJWVDew(on: root)
        addJWVGrass(on: root)
        addJWVButterfly(on: root)
        addJWVStone(on: root)
        addJWVSoil(on: root)
        addJWVCloth(on: root)
        addJWVBase(on: root)
        addJWVShadow(on: root)
        polishSoftCapDryBarnMossCrestMaterials(on: root)
    }

    private static func addJWVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJWVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCapDryBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWVStems(on root: SCNNode) {
        if root.childNode(withName: "htJWVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCapDryBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJWVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJWVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCapDryBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJWVBees(on root: SCNNode) {
        if root.childNode(withName: "htJWVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCapDryBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWVDew(on root: SCNNode) {
        if root.childNode(withName: "htJWVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCapDryBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJWVGrass(on root: SCNNode) {
        if root.childNode(withName: "htJWVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCapDryBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJWVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJWVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCapDryBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJWVStone(on root: SCNNode) {
        if root.childNode(withName: "htJWVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCapDryBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJWVSoil(on root: SCNNode) {
        if root.childNode(withName: "htJWVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCapDryBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWVCloth(on root: SCNNode) {
        if root.childNode(withName: "htJWVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCapDryBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWVBase(on root: SCNNode) {
        if root.childNode(withName: "htJWVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCapDryBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJWVShadow(on root: SCNNode) {
        if root.childNode(withName: "htJWVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJWVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCapDryBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCapDryBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
