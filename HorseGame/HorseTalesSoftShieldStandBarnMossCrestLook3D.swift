import SceneKit
import UIKit

/// Soft HT SoftShieldStandBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShieldStandBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJPVBlooms(on: root)
        addJPVStems(on: root)
        addJPVLeaves(on: root)
        addJPVBees(on: root)
        addJPVDew(on: root)
        addJPVGrass(on: root)
        addJPVButterfly(on: root)
        addJPVStone(on: root)
        addJPVSoil(on: root)
        addJPVCloth(on: root)
        addJPVBase(on: root)
        addJPVShadow(on: root)
        polishSoftShieldStandBarnMossCrestMaterials(on: root)
    }

    private static func addJPVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJPVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softShieldStandBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPVStems(on root: SCNNode) {
        if root.childNode(withName: "htJPVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softShieldStandBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJPVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJPVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softShieldStandBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJPVBees(on root: SCNNode) {
        if root.childNode(withName: "htJPVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softShieldStandBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPVDew(on root: SCNNode) {
        if root.childNode(withName: "htJPVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softShieldStandBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJPVGrass(on root: SCNNode) {
        if root.childNode(withName: "htJPVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softShieldStandBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJPVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJPVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softShieldStandBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJPVStone(on root: SCNNode) {
        if root.childNode(withName: "htJPVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softShieldStandBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJPVSoil(on root: SCNNode) {
        if root.childNode(withName: "htJPVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShieldStandBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPVCloth(on root: SCNNode) {
        if root.childNode(withName: "htJPVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShieldStandBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPVBase(on root: SCNNode) {
        if root.childNode(withName: "htJPVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShieldStandBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJPVShadow(on root: SCNNode) {
        if root.childNode(withName: "htJPVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJPVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softShieldStandBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShieldStandBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
