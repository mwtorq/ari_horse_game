import SceneKit
import UIKit

/// Soft HT SoftAntiserumVialMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAntiserumVialMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCKJBlooms(on: root)
        addCKJStems(on: root)
        addCKJLeaves(on: root)
        addCKJBees(on: root)
        addCKJDew(on: root)
        addCKJGrass(on: root)
        addCKJButterfly(on: root)
        addCKJStone(on: root)
        addCKJSoil(on: root)
        addCKJCloth(on: root)
        addCKJBase(on: root)
        addCKJShadow(on: root)
        polishSoftAntiserumVialMossCrestMaterials(on: root)
    }

    private static func addCKJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCKJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKJBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softAntiserumVialMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKJStems(on root: SCNNode) {
        if root.childNode(withName: "htCKJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKJStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softAntiserumVialMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCKJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCKJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKJLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softAntiserumVialMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCKJBees(on root: SCNNode) {
        if root.childNode(withName: "htCKJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKJBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softAntiserumVialMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKJDew(on root: SCNNode) {
        if root.childNode(withName: "htCKJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKJDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softAntiserumVialMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCKJGrass(on root: SCNNode) {
        if root.childNode(withName: "htCKJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKJGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softAntiserumVialMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCKJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCKJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKJButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softAntiserumVialMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCKJStone(on root: SCNNode) {
        if root.childNode(withName: "htCKJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKJStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softAntiserumVialMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCKJSoil(on root: SCNNode) {
        if root.childNode(withName: "htCKJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKJSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAntiserumVialMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKJCloth(on root: SCNNode) {
        if root.childNode(withName: "htCKJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKJCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAntiserumVialMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKJBase(on root: SCNNode) {
        if root.childNode(withName: "htCKJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKJBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAntiserumVialMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCKJShadow(on root: SCNNode) {
        if root.childNode(withName: "htCKJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCKJShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAntiserumVialMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAntiserumVialMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
