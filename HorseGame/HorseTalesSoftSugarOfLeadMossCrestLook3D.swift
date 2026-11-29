import SceneKit
import UIKit

/// Soft HT SoftSugarOfLeadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSugarOfLeadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFAVBlooms(on: root)
        addFAVStems(on: root)
        addFAVLeaves(on: root)
        addFAVBees(on: root)
        addFAVDew(on: root)
        addFAVGrass(on: root)
        addFAVButterfly(on: root)
        addFAVStone(on: root)
        addFAVSoil(on: root)
        addFAVCloth(on: root)
        addFAVBase(on: root)
        addFAVShadow(on: root)
        polishSoftSugarOfLeadMossCrestMaterials(on: root)
    }

    private static func addFAVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFAVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAVBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softSugarOfLeadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFAVStems(on root: SCNNode) {
        if root.childNode(withName: "htFAVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAVStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softSugarOfLeadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFAVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFAVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAVLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softSugarOfLeadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFAVBees(on root: SCNNode) {
        if root.childNode(withName: "htFAVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAVBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softSugarOfLeadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFAVDew(on root: SCNNode) {
        if root.childNode(withName: "htFAVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAVDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softSugarOfLeadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFAVGrass(on root: SCNNode) {
        if root.childNode(withName: "htFAVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAVGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softSugarOfLeadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFAVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFAVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAVButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softSugarOfLeadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFAVStone(on root: SCNNode) {
        if root.childNode(withName: "htFAVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAVStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softSugarOfLeadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFAVSoil(on root: SCNNode) {
        if root.childNode(withName: "htFAVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAVSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSugarOfLeadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFAVCloth(on root: SCNNode) {
        if root.childNode(withName: "htFAVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAVCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSugarOfLeadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFAVBase(on root: SCNNode) {
        if root.childNode(withName: "htFAVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAVBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSugarOfLeadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFAVShadow(on root: SCNNode) {
        if root.childNode(withName: "htFAVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFAVShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSugarOfLeadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSugarOfLeadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
