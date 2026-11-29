import SceneKit
import UIKit

/// Soft HT SoftTurkeyRunMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTurkeyRunMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addASCBlooms(on: root)
        addASCStems(on: root)
        addASCLeaves(on: root)
        addASCBees(on: root)
        addASCDew(on: root)
        addASCGrass(on: root)
        addASCButterfly(on: root)
        addASCStone(on: root)
        addASCSoil(on: root)
        addASCCloth(on: root)
        addASCBase(on: root)
        addASCShadow(on: root)
        polishSoftTurkeyRunMossCrestMaterials(on: root)
    }

    private static func addASCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htASCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASCBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTurkeyRunMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASCStems(on root: SCNNode) {
        if root.childNode(withName: "htASCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASCStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTurkeyRunMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addASCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htASCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASCLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTurkeyRunMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addASCBees(on root: SCNNode) {
        if root.childNode(withName: "htASCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASCBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTurkeyRunMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASCDew(on root: SCNNode) {
        if root.childNode(withName: "htASCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASCDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTurkeyRunMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addASCGrass(on root: SCNNode) {
        if root.childNode(withName: "htASCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASCGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTurkeyRunMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addASCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htASCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASCButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTurkeyRunMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addASCStone(on root: SCNNode) {
        if root.childNode(withName: "htASCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASCStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTurkeyRunMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addASCSoil(on root: SCNNode) {
        if root.childNode(withName: "htASCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASCSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTurkeyRunMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASCCloth(on root: SCNNode) {
        if root.childNode(withName: "htASCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASCCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTurkeyRunMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASCBase(on root: SCNNode) {
        if root.childNode(withName: "htASCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASCBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTurkeyRunMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addASCShadow(on root: SCNNode) {
        if root.childNode(withName: "htASCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htASCShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTurkeyRunMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTurkeyRunMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
