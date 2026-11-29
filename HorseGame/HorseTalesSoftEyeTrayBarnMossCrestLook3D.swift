import SceneKit
import UIKit

/// Soft HT SoftEyeTrayBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEyeTrayBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKFVBlooms(on: root)
        addKFVStems(on: root)
        addKFVLeaves(on: root)
        addKFVBees(on: root)
        addKFVDew(on: root)
        addKFVGrass(on: root)
        addKFVButterfly(on: root)
        addKFVStone(on: root)
        addKFVSoil(on: root)
        addKFVCloth(on: root)
        addKFVBase(on: root)
        addKFVShadow(on: root)
        polishSoftEyeTrayBarnMossCrestMaterials(on: root)
    }

    private static func addKFVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKFVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softEyeTrayBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFVStems(on root: SCNNode) {
        if root.childNode(withName: "htKFVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softEyeTrayBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKFVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKFVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softEyeTrayBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKFVBees(on root: SCNNode) {
        if root.childNode(withName: "htKFVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softEyeTrayBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFVDew(on root: SCNNode) {
        if root.childNode(withName: "htKFVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softEyeTrayBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKFVGrass(on root: SCNNode) {
        if root.childNode(withName: "htKFVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softEyeTrayBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKFVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKFVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softEyeTrayBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFVStone(on root: SCNNode) {
        if root.childNode(withName: "htKFVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softEyeTrayBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKFVSoil(on root: SCNNode) {
        if root.childNode(withName: "htKFVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEyeTrayBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFVCloth(on root: SCNNode) {
        if root.childNode(withName: "htKFVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEyeTrayBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFVBase(on root: SCNNode) {
        if root.childNode(withName: "htKFVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEyeTrayBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFVShadow(on root: SCNNode) {
        if root.childNode(withName: "htKFVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEyeTrayBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEyeTrayBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
