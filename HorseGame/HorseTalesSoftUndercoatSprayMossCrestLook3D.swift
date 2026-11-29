import SceneKit
import UIKit

/// Soft HT SoftUndercoatSprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftUndercoatSprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEQVBlooms(on: root)
        addEQVStems(on: root)
        addEQVLeaves(on: root)
        addEQVBees(on: root)
        addEQVDew(on: root)
        addEQVGrass(on: root)
        addEQVButterfly(on: root)
        addEQVStone(on: root)
        addEQVSoil(on: root)
        addEQVCloth(on: root)
        addEQVBase(on: root)
        addEQVShadow(on: root)
        polishSoftUndercoatSprayMossCrestMaterials(on: root)
    }

    private static func addEQVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEQVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQVBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softUndercoatSprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQVStems(on root: SCNNode) {
        if root.childNode(withName: "htEQVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQVStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softUndercoatSprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEQVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEQVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQVLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softUndercoatSprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEQVBees(on root: SCNNode) {
        if root.childNode(withName: "htEQVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQVBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softUndercoatSprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQVDew(on root: SCNNode) {
        if root.childNode(withName: "htEQVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQVDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softUndercoatSprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEQVGrass(on root: SCNNode) {
        if root.childNode(withName: "htEQVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQVGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softUndercoatSprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEQVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEQVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQVButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softUndercoatSprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEQVStone(on root: SCNNode) {
        if root.childNode(withName: "htEQVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQVStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softUndercoatSprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEQVSoil(on root: SCNNode) {
        if root.childNode(withName: "htEQVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQVSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softUndercoatSprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQVCloth(on root: SCNNode) {
        if root.childNode(withName: "htEQVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQVCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softUndercoatSprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQVBase(on root: SCNNode) {
        if root.childNode(withName: "htEQVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQVBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softUndercoatSprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEQVShadow(on root: SCNNode) {
        if root.childNode(withName: "htEQVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEQVShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softUndercoatSprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftUndercoatSprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
