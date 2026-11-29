import SceneKit
import UIKit

/// Soft HT SoftWreathSilverBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWreathSilverBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJEVBlooms(on: root)
        addJEVStems(on: root)
        addJEVLeaves(on: root)
        addJEVBees(on: root)
        addJEVDew(on: root)
        addJEVGrass(on: root)
        addJEVButterfly(on: root)
        addJEVStone(on: root)
        addJEVSoil(on: root)
        addJEVCloth(on: root)
        addJEVBase(on: root)
        addJEVShadow(on: root)
        polishSoftWreathSilverBarnMossCrestMaterials(on: root)
    }

    private static func addJEVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJEVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWreathSilverBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJEVStems(on root: SCNNode) {
        if root.childNode(withName: "htJEVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWreathSilverBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJEVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJEVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWreathSilverBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJEVBees(on root: SCNNode) {
        if root.childNode(withName: "htJEVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWreathSilverBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJEVDew(on root: SCNNode) {
        if root.childNode(withName: "htJEVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWreathSilverBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJEVGrass(on root: SCNNode) {
        if root.childNode(withName: "htJEVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWreathSilverBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJEVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJEVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWreathSilverBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJEVStone(on root: SCNNode) {
        if root.childNode(withName: "htJEVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWreathSilverBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJEVSoil(on root: SCNNode) {
        if root.childNode(withName: "htJEVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWreathSilverBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJEVCloth(on root: SCNNode) {
        if root.childNode(withName: "htJEVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWreathSilverBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJEVBase(on root: SCNNode) {
        if root.childNode(withName: "htJEVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWreathSilverBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJEVShadow(on root: SCNNode) {
        if root.childNode(withName: "htJEVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJEVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWreathSilverBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWreathSilverBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
