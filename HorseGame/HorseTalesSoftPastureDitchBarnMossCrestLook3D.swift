import SceneKit
import UIKit

/// Soft HT SoftPastureDitchBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPastureDitchBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHACBlooms(on: root)
        addHACStems(on: root)
        addHACLeaves(on: root)
        addHACBees(on: root)
        addHACDew(on: root)
        addHACGrass(on: root)
        addHACButterfly(on: root)
        addHACStone(on: root)
        addHACSoil(on: root)
        addHACCloth(on: root)
        addHACBase(on: root)
        addHACShadow(on: root)
        polishSoftPastureDitchBarnMossCrestMaterials(on: root)
    }

    private static func addHACBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHACBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHACBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softPastureDitchBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHACStems(on root: SCNNode) {
        if root.childNode(withName: "htHACStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHACStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softPastureDitchBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHACLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHACLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHACLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softPastureDitchBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHACBees(on root: SCNNode) {
        if root.childNode(withName: "htHACBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHACBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softPastureDitchBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHACDew(on root: SCNNode) {
        if root.childNode(withName: "htHACDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHACDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softPastureDitchBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHACGrass(on root: SCNNode) {
        if root.childNode(withName: "htHACGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHACGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softPastureDitchBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHACButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHACButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHACButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softPastureDitchBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHACStone(on root: SCNNode) {
        if root.childNode(withName: "htHACStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHACStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softPastureDitchBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHACSoil(on root: SCNNode) {
        if root.childNode(withName: "htHACSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHACSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPastureDitchBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHACCloth(on root: SCNNode) {
        if root.childNode(withName: "htHACCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHACCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPastureDitchBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHACBase(on root: SCNNode) {
        if root.childNode(withName: "htHACBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHACBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPastureDitchBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHACShadow(on root: SCNNode) {
        if root.childNode(withName: "htHACShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHACShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softPastureDitchBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPastureDitchBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
