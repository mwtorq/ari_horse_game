import SceneKit
import UIKit

/// Soft HT SoftRainSheetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRainSheetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addATZBlooms(on: root)
        addATZStems(on: root)
        addATZLeaves(on: root)
        addATZBees(on: root)
        addATZDew(on: root)
        addATZGrass(on: root)
        addATZButterfly(on: root)
        addATZStone(on: root)
        addATZSoil(on: root)
        addATZCloth(on: root)
        addATZBase(on: root)
        addATZShadow(on: root)
        polishSoftRainSheetMossCrestMaterials(on: root)
    }

    private static func addATZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htATZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATZBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softRainSheetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATZStems(on root: SCNNode) {
        if root.childNode(withName: "htATZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATZStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softRainSheetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addATZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htATZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATZLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softRainSheetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addATZBees(on root: SCNNode) {
        if root.childNode(withName: "htATZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATZBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softRainSheetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATZDew(on root: SCNNode) {
        if root.childNode(withName: "htATZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATZDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softRainSheetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addATZGrass(on root: SCNNode) {
        if root.childNode(withName: "htATZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATZGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softRainSheetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addATZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htATZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATZButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softRainSheetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATZStone(on root: SCNNode) {
        if root.childNode(withName: "htATZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATZStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softRainSheetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addATZSoil(on root: SCNNode) {
        if root.childNode(withName: "htATZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATZSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRainSheetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATZCloth(on root: SCNNode) {
        if root.childNode(withName: "htATZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATZCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRainSheetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATZBase(on root: SCNNode) {
        if root.childNode(withName: "htATZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATZBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRainSheetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATZShadow(on root: SCNNode) {
        if root.childNode(withName: "htATZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATZShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRainSheetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRainSheetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
