import SceneKit
import UIKit

/// Soft HT SoftInkPinBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftInkPinBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJMCBlooms(on: root)
        addJMCStems(on: root)
        addJMCLeaves(on: root)
        addJMCBees(on: root)
        addJMCDew(on: root)
        addJMCGrass(on: root)
        addJMCButterfly(on: root)
        addJMCStone(on: root)
        addJMCSoil(on: root)
        addJMCCloth(on: root)
        addJMCBase(on: root)
        addJMCShadow(on: root)
        polishSoftInkPinBarnMossCrestMaterials(on: root)
    }

    private static func addJMCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJMCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMCBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softInkPinBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMCStems(on root: SCNNode) {
        if root.childNode(withName: "htJMCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMCStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softInkPinBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJMCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJMCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMCLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softInkPinBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJMCBees(on root: SCNNode) {
        if root.childNode(withName: "htJMCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMCBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softInkPinBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMCDew(on root: SCNNode) {
        if root.childNode(withName: "htJMCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMCDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softInkPinBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJMCGrass(on root: SCNNode) {
        if root.childNode(withName: "htJMCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMCGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softInkPinBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJMCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJMCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMCButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softInkPinBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJMCStone(on root: SCNNode) {
        if root.childNode(withName: "htJMCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMCStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softInkPinBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJMCSoil(on root: SCNNode) {
        if root.childNode(withName: "htJMCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMCSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softInkPinBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMCCloth(on root: SCNNode) {
        if root.childNode(withName: "htJMCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMCCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softInkPinBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMCBase(on root: SCNNode) {
        if root.childNode(withName: "htJMCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMCBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softInkPinBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJMCShadow(on root: SCNNode) {
        if root.childNode(withName: "htJMCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJMCShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softInkPinBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftInkPinBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
