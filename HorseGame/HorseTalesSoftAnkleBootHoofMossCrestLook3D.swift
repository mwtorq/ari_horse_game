import SceneKit
import UIKit

/// Soft HT SoftAnkleBootHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAnkleBootHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFBXBlooms(on: root)
        addFBXStems(on: root)
        addFBXLeaves(on: root)
        addFBXBees(on: root)
        addFBXDew(on: root)
        addFBXGrass(on: root)
        addFBXButterfly(on: root)
        addFBXStone(on: root)
        addFBXSoil(on: root)
        addFBXCloth(on: root)
        addFBXBase(on: root)
        addFBXShadow(on: root)
        polishSoftAnkleBootHoofMossCrestMaterials(on: root)
    }

    private static func addFBXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFBXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBXBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softAnkleBootHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBXStems(on root: SCNNode) {
        if root.childNode(withName: "htFBXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBXStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softAnkleBootHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFBXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFBXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBXLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softAnkleBootHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFBXBees(on root: SCNNode) {
        if root.childNode(withName: "htFBXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBXBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softAnkleBootHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBXDew(on root: SCNNode) {
        if root.childNode(withName: "htFBXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBXDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softAnkleBootHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFBXGrass(on root: SCNNode) {
        if root.childNode(withName: "htFBXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBXGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softAnkleBootHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFBXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFBXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBXButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softAnkleBootHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBXStone(on root: SCNNode) {
        if root.childNode(withName: "htFBXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBXStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softAnkleBootHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFBXSoil(on root: SCNNode) {
        if root.childNode(withName: "htFBXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBXSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAnkleBootHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBXCloth(on root: SCNNode) {
        if root.childNode(withName: "htFBXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBXCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAnkleBootHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBXBase(on root: SCNNode) {
        if root.childNode(withName: "htFBXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBXBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAnkleBootHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBXShadow(on root: SCNNode) {
        if root.childNode(withName: "htFBXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBXShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAnkleBootHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAnkleBootHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
