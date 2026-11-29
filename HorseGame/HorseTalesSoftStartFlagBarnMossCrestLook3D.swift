import SceneKit
import UIKit

/// Soft HT SoftStartFlagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStartFlagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFMMBlooms(on: root)
        addFMMStems(on: root)
        addFMMLeaves(on: root)
        addFMMBees(on: root)
        addFMMDew(on: root)
        addFMMGrass(on: root)
        addFMMButterfly(on: root)
        addFMMStone(on: root)
        addFMMSoil(on: root)
        addFMMCloth(on: root)
        addFMMBase(on: root)
        addFMMShadow(on: root)
        polishSoftStartFlagBarnMossCrestMaterials(on: root)
    }

    private static func addFMMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFMMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMMBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softStartFlagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMMStems(on root: SCNNode) {
        if root.childNode(withName: "htFMMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMMStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softStartFlagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFMMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFMMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMMLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softStartFlagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFMMBees(on root: SCNNode) {
        if root.childNode(withName: "htFMMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMMBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softStartFlagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMMDew(on root: SCNNode) {
        if root.childNode(withName: "htFMMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMMDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softStartFlagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFMMGrass(on root: SCNNode) {
        if root.childNode(withName: "htFMMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMMGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softStartFlagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFMMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFMMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMMButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softStartFlagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMMStone(on root: SCNNode) {
        if root.childNode(withName: "htFMMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMMStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softStartFlagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFMMSoil(on root: SCNNode) {
        if root.childNode(withName: "htFMMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMMSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStartFlagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMMCloth(on root: SCNNode) {
        if root.childNode(withName: "htFMMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMMCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStartFlagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMMBase(on root: SCNNode) {
        if root.childNode(withName: "htFMMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMMBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStartFlagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMMShadow(on root: SCNNode) {
        if root.childNode(withName: "htFMMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMMShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStartFlagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStartFlagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
