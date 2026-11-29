import SceneKit
import UIKit

/// Soft HT SoftTungstenElectrodeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTungstenElectrodeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEIVBlooms(on: root)
        addEIVStems(on: root)
        addEIVLeaves(on: root)
        addEIVBees(on: root)
        addEIVDew(on: root)
        addEIVGrass(on: root)
        addEIVButterfly(on: root)
        addEIVStone(on: root)
        addEIVSoil(on: root)
        addEIVCloth(on: root)
        addEIVBase(on: root)
        addEIVShadow(on: root)
        polishSoftTungstenElectrodeMossCrestMaterials(on: root)
    }

    private static func addEIVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEIVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTungstenElectrodeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEIVStems(on root: SCNNode) {
        if root.childNode(withName: "htEIVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTungstenElectrodeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEIVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEIVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTungstenElectrodeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEIVBees(on root: SCNNode) {
        if root.childNode(withName: "htEIVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTungstenElectrodeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEIVDew(on root: SCNNode) {
        if root.childNode(withName: "htEIVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTungstenElectrodeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEIVGrass(on root: SCNNode) {
        if root.childNode(withName: "htEIVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTungstenElectrodeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEIVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEIVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTungstenElectrodeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEIVStone(on root: SCNNode) {
        if root.childNode(withName: "htEIVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTungstenElectrodeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEIVSoil(on root: SCNNode) {
        if root.childNode(withName: "htEIVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTungstenElectrodeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEIVCloth(on root: SCNNode) {
        if root.childNode(withName: "htEIVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTungstenElectrodeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEIVBase(on root: SCNNode) {
        if root.childNode(withName: "htEIVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTungstenElectrodeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEIVShadow(on root: SCNNode) {
        if root.childNode(withName: "htEIVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEIVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTungstenElectrodeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTungstenElectrodeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
