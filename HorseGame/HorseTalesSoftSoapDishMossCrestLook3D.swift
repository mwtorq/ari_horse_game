import SceneKit
import UIKit

/// Soft HT SoftSoapDishMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSoapDishMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDTVBlooms(on: root)
        addDTVStems(on: root)
        addDTVLeaves(on: root)
        addDTVBees(on: root)
        addDTVDew(on: root)
        addDTVGrass(on: root)
        addDTVButterfly(on: root)
        addDTVStone(on: root)
        addDTVSoil(on: root)
        addDTVCloth(on: root)
        addDTVBase(on: root)
        addDTVShadow(on: root)
        polishSoftSoapDishMossCrestMaterials(on: root)
    }

    private static func addDTVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDTVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTVBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSoapDishMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTVStems(on root: SCNNode) {
        if root.childNode(withName: "htDTVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTVStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSoapDishMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDTVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDTVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTVLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSoapDishMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDTVBees(on root: SCNNode) {
        if root.childNode(withName: "htDTVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTVBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSoapDishMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTVDew(on root: SCNNode) {
        if root.childNode(withName: "htDTVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTVDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSoapDishMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDTVGrass(on root: SCNNode) {
        if root.childNode(withName: "htDTVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTVGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSoapDishMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDTVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDTVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTVButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSoapDishMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTVStone(on root: SCNNode) {
        if root.childNode(withName: "htDTVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTVStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSoapDishMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDTVSoil(on root: SCNNode) {
        if root.childNode(withName: "htDTVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTVSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSoapDishMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTVCloth(on root: SCNNode) {
        if root.childNode(withName: "htDTVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTVCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSoapDishMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTVBase(on root: SCNNode) {
        if root.childNode(withName: "htDTVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTVBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSoapDishMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTVShadow(on root: SCNNode) {
        if root.childNode(withName: "htDTVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTVShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSoapDishMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSoapDishMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
