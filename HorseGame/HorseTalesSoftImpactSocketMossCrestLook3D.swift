import SceneKit
import UIKit

/// Soft HT SoftImpactSocketMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftImpactSocketMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addECVBlooms(on: root)
        addECVStems(on: root)
        addECVLeaves(on: root)
        addECVBees(on: root)
        addECVDew(on: root)
        addECVGrass(on: root)
        addECVButterfly(on: root)
        addECVStone(on: root)
        addECVSoil(on: root)
        addECVCloth(on: root)
        addECVBase(on: root)
        addECVShadow(on: root)
        polishSoftImpactSocketMossCrestMaterials(on: root)
    }

    private static func addECVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htECVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECVBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softImpactSocketMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECVStems(on root: SCNNode) {
        if root.childNode(withName: "htECVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECVStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softImpactSocketMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addECVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htECVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECVLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softImpactSocketMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addECVBees(on root: SCNNode) {
        if root.childNode(withName: "htECVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECVBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softImpactSocketMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECVDew(on root: SCNNode) {
        if root.childNode(withName: "htECVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECVDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softImpactSocketMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addECVGrass(on root: SCNNode) {
        if root.childNode(withName: "htECVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECVGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softImpactSocketMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addECVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htECVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECVButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softImpactSocketMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addECVStone(on root: SCNNode) {
        if root.childNode(withName: "htECVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECVStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softImpactSocketMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addECVSoil(on root: SCNNode) {
        if root.childNode(withName: "htECVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECVSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softImpactSocketMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECVCloth(on root: SCNNode) {
        if root.childNode(withName: "htECVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECVCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softImpactSocketMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECVBase(on root: SCNNode) {
        if root.childNode(withName: "htECVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECVBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softImpactSocketMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addECVShadow(on root: SCNNode) {
        if root.childNode(withName: "htECVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htECVShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softImpactSocketMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftImpactSocketMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
