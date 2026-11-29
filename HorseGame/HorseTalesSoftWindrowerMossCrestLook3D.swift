import SceneKit
import UIKit

/// Soft HT SoftWindrowerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWindrowerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCAVBlooms(on: root)
        addCAVStems(on: root)
        addCAVLeaves(on: root)
        addCAVBees(on: root)
        addCAVDew(on: root)
        addCAVGrass(on: root)
        addCAVButterfly(on: root)
        addCAVStone(on: root)
        addCAVSoil(on: root)
        addCAVCloth(on: root)
        addCAVBase(on: root)
        addCAVShadow(on: root)
        polishSoftWindrowerMossCrestMaterials(on: root)
    }

    private static func addCAVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCAVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWindrowerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCAVStems(on root: SCNNode) {
        if root.childNode(withName: "htCAVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWindrowerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCAVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCAVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWindrowerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCAVBees(on root: SCNNode) {
        if root.childNode(withName: "htCAVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWindrowerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCAVDew(on root: SCNNode) {
        if root.childNode(withName: "htCAVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWindrowerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCAVGrass(on root: SCNNode) {
        if root.childNode(withName: "htCAVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWindrowerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCAVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCAVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWindrowerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCAVStone(on root: SCNNode) {
        if root.childNode(withName: "htCAVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWindrowerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCAVSoil(on root: SCNNode) {
        if root.childNode(withName: "htCAVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWindrowerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCAVCloth(on root: SCNNode) {
        if root.childNode(withName: "htCAVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWindrowerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCAVBase(on root: SCNNode) {
        if root.childNode(withName: "htCAVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWindrowerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCAVShadow(on root: SCNNode) {
        if root.childNode(withName: "htCAVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCAVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWindrowerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWindrowerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
