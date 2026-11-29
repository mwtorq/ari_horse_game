import SceneKit
import UIKit

/// Soft HT SoftShaftBaseBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShaftBaseBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKGVBlooms(on: root)
        addKGVStems(on: root)
        addKGVLeaves(on: root)
        addKGVBees(on: root)
        addKGVDew(on: root)
        addKGVGrass(on: root)
        addKGVButterfly(on: root)
        addKGVStone(on: root)
        addKGVSoil(on: root)
        addKGVCloth(on: root)
        addKGVBase(on: root)
        addKGVShadow(on: root)
        polishSoftShaftBaseBarnMossCrestMaterials(on: root)
    }

    private static func addKGVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKGVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGVBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softShaftBaseBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGVStems(on root: SCNNode) {
        if root.childNode(withName: "htKGVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGVStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softShaftBaseBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKGVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKGVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGVLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softShaftBaseBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKGVBees(on root: SCNNode) {
        if root.childNode(withName: "htKGVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGVBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softShaftBaseBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGVDew(on root: SCNNode) {
        if root.childNode(withName: "htKGVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGVDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softShaftBaseBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKGVGrass(on root: SCNNode) {
        if root.childNode(withName: "htKGVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGVGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softShaftBaseBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKGVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKGVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGVButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softShaftBaseBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGVStone(on root: SCNNode) {
        if root.childNode(withName: "htKGVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGVStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softShaftBaseBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKGVSoil(on root: SCNNode) {
        if root.childNode(withName: "htKGVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGVSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShaftBaseBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGVCloth(on root: SCNNode) {
        if root.childNode(withName: "htKGVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGVCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShaftBaseBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGVBase(on root: SCNNode) {
        if root.childNode(withName: "htKGVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGVBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShaftBaseBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGVShadow(on root: SCNNode) {
        if root.childNode(withName: "htKGVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGVShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softShaftBaseBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShaftBaseBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
