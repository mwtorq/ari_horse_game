import SceneKit
import UIKit

/// Soft HT SoftLipSilverBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLipSilverBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKKVBlooms(on: root)
        addKKVStems(on: root)
        addKKVLeaves(on: root)
        addKKVBees(on: root)
        addKKVDew(on: root)
        addKKVGrass(on: root)
        addKKVButterfly(on: root)
        addKKVStone(on: root)
        addKKVSoil(on: root)
        addKKVCloth(on: root)
        addKKVBase(on: root)
        addKKVShadow(on: root)
        polishSoftLipSilverBarnMossCrestMaterials(on: root)
    }

    private static func addKKVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKKVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLipSilverBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKVStems(on root: SCNNode) {
        if root.childNode(withName: "htKKVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLipSilverBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKKVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKKVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLipSilverBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKKVBees(on root: SCNNode) {
        if root.childNode(withName: "htKKVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLipSilverBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKVDew(on root: SCNNode) {
        if root.childNode(withName: "htKKVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLipSilverBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKKVGrass(on root: SCNNode) {
        if root.childNode(withName: "htKKVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLipSilverBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKKVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKKVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLipSilverBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKVStone(on root: SCNNode) {
        if root.childNode(withName: "htKKVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLipSilverBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKKVSoil(on root: SCNNode) {
        if root.childNode(withName: "htKKVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLipSilverBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKVCloth(on root: SCNNode) {
        if root.childNode(withName: "htKKVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLipSilverBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKVBase(on root: SCNNode) {
        if root.childNode(withName: "htKKVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLipSilverBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKVShadow(on root: SCNNode) {
        if root.childNode(withName: "htKKVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softLipSilverBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLipSilverBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
