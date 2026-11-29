import SceneKit
import UIKit

/// Soft HT SoftIceBootHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftIceBootHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFCHBlooms(on: root)
        addFCHStems(on: root)
        addFCHLeaves(on: root)
        addFCHBees(on: root)
        addFCHDew(on: root)
        addFCHGrass(on: root)
        addFCHButterfly(on: root)
        addFCHStone(on: root)
        addFCHSoil(on: root)
        addFCHCloth(on: root)
        addFCHBase(on: root)
        addFCHShadow(on: root)
        polishSoftIceBootHoofMossCrestMaterials(on: root)
    }

    private static func addFCHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFCHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCHBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softIceBootHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCHStems(on root: SCNNode) {
        if root.childNode(withName: "htFCHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCHStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softIceBootHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFCHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFCHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCHLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softIceBootHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFCHBees(on root: SCNNode) {
        if root.childNode(withName: "htFCHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCHBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softIceBootHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCHDew(on root: SCNNode) {
        if root.childNode(withName: "htFCHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCHDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softIceBootHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFCHGrass(on root: SCNNode) {
        if root.childNode(withName: "htFCHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCHGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softIceBootHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFCHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFCHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCHButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softIceBootHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFCHStone(on root: SCNNode) {
        if root.childNode(withName: "htFCHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCHStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softIceBootHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFCHSoil(on root: SCNNode) {
        if root.childNode(withName: "htFCHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCHSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softIceBootHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCHCloth(on root: SCNNode) {
        if root.childNode(withName: "htFCHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCHCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softIceBootHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCHBase(on root: SCNNode) {
        if root.childNode(withName: "htFCHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCHBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softIceBootHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFCHShadow(on root: SCNNode) {
        if root.childNode(withName: "htFCHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFCHShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softIceBootHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftIceBootHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
