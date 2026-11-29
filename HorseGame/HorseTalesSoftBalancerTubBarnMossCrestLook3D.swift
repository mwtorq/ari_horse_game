import SceneKit
import UIKit

/// Soft HT SoftBalancerTubBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBalancerTubBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFPVBlooms(on: root)
        addFPVStems(on: root)
        addFPVLeaves(on: root)
        addFPVBees(on: root)
        addFPVDew(on: root)
        addFPVGrass(on: root)
        addFPVButterfly(on: root)
        addFPVStone(on: root)
        addFPVSoil(on: root)
        addFPVCloth(on: root)
        addFPVBase(on: root)
        addFPVShadow(on: root)
        polishSoftBalancerTubBarnMossCrestMaterials(on: root)
    }

    private static func addFPVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFPVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPVBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBalancerTubBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPVStems(on root: SCNNode) {
        if root.childNode(withName: "htFPVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPVStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBalancerTubBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFPVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFPVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPVLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBalancerTubBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFPVBees(on root: SCNNode) {
        if root.childNode(withName: "htFPVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPVBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBalancerTubBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPVDew(on root: SCNNode) {
        if root.childNode(withName: "htFPVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPVDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBalancerTubBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFPVGrass(on root: SCNNode) {
        if root.childNode(withName: "htFPVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPVGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBalancerTubBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFPVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFPVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPVButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBalancerTubBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFPVStone(on root: SCNNode) {
        if root.childNode(withName: "htFPVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPVStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBalancerTubBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFPVSoil(on root: SCNNode) {
        if root.childNode(withName: "htFPVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPVSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBalancerTubBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPVCloth(on root: SCNNode) {
        if root.childNode(withName: "htFPVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPVCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBalancerTubBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPVBase(on root: SCNNode) {
        if root.childNode(withName: "htFPVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPVBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBalancerTubBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFPVShadow(on root: SCNNode) {
        if root.childNode(withName: "htFPVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFPVShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBalancerTubBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBalancerTubBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
