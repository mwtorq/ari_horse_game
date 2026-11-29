import SceneKit
import UIKit

/// Soft HT SoftBootRaceBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootRaceBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGNVBlooms(on: root)
        addGNVStems(on: root)
        addGNVLeaves(on: root)
        addGNVBees(on: root)
        addGNVDew(on: root)
        addGNVGrass(on: root)
        addGNVButterfly(on: root)
        addGNVStone(on: root)
        addGNVSoil(on: root)
        addGNVCloth(on: root)
        addGNVBase(on: root)
        addGNVShadow(on: root)
        polishSoftBootRaceBarnMossCrestMaterials(on: root)
    }

    private static func addGNVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGNVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootRaceBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNVStems(on root: SCNNode) {
        if root.childNode(withName: "htGNVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootRaceBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGNVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGNVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootRaceBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGNVBees(on root: SCNNode) {
        if root.childNode(withName: "htGNVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootRaceBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNVDew(on root: SCNNode) {
        if root.childNode(withName: "htGNVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootRaceBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGNVGrass(on root: SCNNode) {
        if root.childNode(withName: "htGNVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootRaceBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGNVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGNVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootRaceBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNVStone(on root: SCNNode) {
        if root.childNode(withName: "htGNVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootRaceBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGNVSoil(on root: SCNNode) {
        if root.childNode(withName: "htGNVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBootRaceBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNVCloth(on root: SCNNode) {
        if root.childNode(withName: "htGNVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBootRaceBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNVBase(on root: SCNNode) {
        if root.childNode(withName: "htGNVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBootRaceBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNVShadow(on root: SCNNode) {
        if root.childNode(withName: "htGNVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBootRaceBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootRaceBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
