import SceneKit
import UIKit

/// Soft HT SoftEchoProbeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEchoProbeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGGVBlooms(on: root)
        addGGVStems(on: root)
        addGGVLeaves(on: root)
        addGGVBees(on: root)
        addGGVDew(on: root)
        addGGVGrass(on: root)
        addGGVButterfly(on: root)
        addGGVStone(on: root)
        addGGVSoil(on: root)
        addGGVCloth(on: root)
        addGGVBase(on: root)
        addGGVShadow(on: root)
        polishSoftEchoProbeBarnMossCrestMaterials(on: root)
    }

    private static func addGGVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGGVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGVBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softEchoProbeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGVStems(on root: SCNNode) {
        if root.childNode(withName: "htGGVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGVStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softEchoProbeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGGVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGGVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGVLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softEchoProbeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGGVBees(on root: SCNNode) {
        if root.childNode(withName: "htGGVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGVBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softEchoProbeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGVDew(on root: SCNNode) {
        if root.childNode(withName: "htGGVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGVDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softEchoProbeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGGVGrass(on root: SCNNode) {
        if root.childNode(withName: "htGGVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGVGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softEchoProbeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGGVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGGVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGVButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softEchoProbeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGGVStone(on root: SCNNode) {
        if root.childNode(withName: "htGGVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGVStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softEchoProbeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGGVSoil(on root: SCNNode) {
        if root.childNode(withName: "htGGVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGVSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softEchoProbeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGVCloth(on root: SCNNode) {
        if root.childNode(withName: "htGGVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGVCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softEchoProbeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGVBase(on root: SCNNode) {
        if root.childNode(withName: "htGGVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGVBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softEchoProbeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGGVShadow(on root: SCNNode) {
        if root.childNode(withName: "htGGVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGGVShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softEchoProbeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEchoProbeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
