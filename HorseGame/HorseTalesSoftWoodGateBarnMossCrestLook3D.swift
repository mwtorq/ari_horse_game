import SceneKit
import UIKit

/// Soft HT SoftWoodGateBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWoodGateBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFWVBlooms(on: root)
        addFWVStems(on: root)
        addFWVLeaves(on: root)
        addFWVBees(on: root)
        addFWVDew(on: root)
        addFWVGrass(on: root)
        addFWVButterfly(on: root)
        addFWVStone(on: root)
        addFWVSoil(on: root)
        addFWVCloth(on: root)
        addFWVBase(on: root)
        addFWVShadow(on: root)
        polishSoftWoodGateBarnMossCrestMaterials(on: root)
    }

    private static func addFWVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFWVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWVBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softWoodGateBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWVStems(on root: SCNNode) {
        if root.childNode(withName: "htFWVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWVStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softWoodGateBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFWVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFWVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWVLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softWoodGateBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFWVBees(on root: SCNNode) {
        if root.childNode(withName: "htFWVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWVBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softWoodGateBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWVDew(on root: SCNNode) {
        if root.childNode(withName: "htFWVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWVDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softWoodGateBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFWVGrass(on root: SCNNode) {
        if root.childNode(withName: "htFWVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWVGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softWoodGateBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFWVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFWVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWVButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softWoodGateBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWVStone(on root: SCNNode) {
        if root.childNode(withName: "htFWVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWVStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softWoodGateBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFWVSoil(on root: SCNNode) {
        if root.childNode(withName: "htFWVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWVSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWoodGateBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWVCloth(on root: SCNNode) {
        if root.childNode(withName: "htFWVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWVCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWoodGateBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWVBase(on root: SCNNode) {
        if root.childNode(withName: "htFWVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWVBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWoodGateBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWVShadow(on root: SCNNode) {
        if root.childNode(withName: "htFWVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWVShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWoodGateBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWoodGateBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
