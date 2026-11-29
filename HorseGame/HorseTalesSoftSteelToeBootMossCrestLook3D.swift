import SceneKit
import UIKit

/// Soft HT SoftSteelToeBootMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSteelToeBootMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCXYBlooms(on: root)
        addCXYStems(on: root)
        addCXYLeaves(on: root)
        addCXYBees(on: root)
        addCXYDew(on: root)
        addCXYGrass(on: root)
        addCXYButterfly(on: root)
        addCXYStone(on: root)
        addCXYSoil(on: root)
        addCXYCloth(on: root)
        addCXYBase(on: root)
        addCXYShadow(on: root)
        polishSoftSteelToeBootMossCrestMaterials(on: root)
    }

    private static func addCXYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCXYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXYBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSteelToeBootMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXYStems(on root: SCNNode) {
        if root.childNode(withName: "htCXYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXYStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSteelToeBootMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCXYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCXYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXYLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSteelToeBootMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCXYBees(on root: SCNNode) {
        if root.childNode(withName: "htCXYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXYBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSteelToeBootMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXYDew(on root: SCNNode) {
        if root.childNode(withName: "htCXYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXYDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSteelToeBootMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCXYGrass(on root: SCNNode) {
        if root.childNode(withName: "htCXYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXYGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSteelToeBootMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCXYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCXYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXYButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSteelToeBootMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXYStone(on root: SCNNode) {
        if root.childNode(withName: "htCXYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXYStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSteelToeBootMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCXYSoil(on root: SCNNode) {
        if root.childNode(withName: "htCXYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXYSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSteelToeBootMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXYCloth(on root: SCNNode) {
        if root.childNode(withName: "htCXYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXYCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSteelToeBootMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXYBase(on root: SCNNode) {
        if root.childNode(withName: "htCXYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXYBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSteelToeBootMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXYShadow(on root: SCNNode) {
        if root.childNode(withName: "htCXYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXYShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSteelToeBootMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSteelToeBootMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
