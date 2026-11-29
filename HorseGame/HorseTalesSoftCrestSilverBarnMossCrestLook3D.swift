import SceneKit
import UIKit

/// Soft HT SoftCrestSilverBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrestSilverBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJUVBlooms(on: root)
        addJUVStems(on: root)
        addJUVLeaves(on: root)
        addJUVBees(on: root)
        addJUVDew(on: root)
        addJUVGrass(on: root)
        addJUVButterfly(on: root)
        addJUVStone(on: root)
        addJUVSoil(on: root)
        addJUVCloth(on: root)
        addJUVBase(on: root)
        addJUVShadow(on: root)
        polishSoftCrestSilverBarnMossCrestMaterials(on: root)
    }

    private static func addJUVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJUVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrestSilverBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUVStems(on root: SCNNode) {
        if root.childNode(withName: "htJUVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrestSilverBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJUVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJUVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrestSilverBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJUVBees(on root: SCNNode) {
        if root.childNode(withName: "htJUVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrestSilverBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUVDew(on root: SCNNode) {
        if root.childNode(withName: "htJUVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrestSilverBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJUVGrass(on root: SCNNode) {
        if root.childNode(withName: "htJUVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrestSilverBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJUVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJUVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrestSilverBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUVStone(on root: SCNNode) {
        if root.childNode(withName: "htJUVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrestSilverBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJUVSoil(on root: SCNNode) {
        if root.childNode(withName: "htJUVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrestSilverBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUVCloth(on root: SCNNode) {
        if root.childNode(withName: "htJUVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrestSilverBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUVBase(on root: SCNNode) {
        if root.childNode(withName: "htJUVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrestSilverBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUVShadow(on root: SCNNode) {
        if root.childNode(withName: "htJUVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCrestSilverBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrestSilverBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
