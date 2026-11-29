import SceneKit
import UIKit

/// Soft HT SoftHalterOilMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHalterOilMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHRYBlooms(on: root)
        addHRYStems(on: root)
        addHRYLeaves(on: root)
        addHRYBees(on: root)
        addHRYDew(on: root)
        addHRYGrass(on: root)
        addHRYButterfly(on: root)
        addHRYStone(on: root)
        addHRYSoil(on: root)
        addHRYCloth(on: root)
        addHRYBase(on: root)
        addHRYShadow(on: root)
        polishSoftHalterOilMossCrestMaterials(on: root)
    }

    private static func addHRYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHRYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRYBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softHalterOilMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRYStems(on root: SCNNode) {
        if root.childNode(withName: "htHRYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRYStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softHalterOilMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHRYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHRYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRYLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softHalterOilMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHRYBees(on root: SCNNode) {
        if root.childNode(withName: "htHRYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRYBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softHalterOilMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRYDew(on root: SCNNode) {
        if root.childNode(withName: "htHRYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRYDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softHalterOilMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHRYGrass(on root: SCNNode) {
        if root.childNode(withName: "htHRYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRYGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softHalterOilMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHRYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHRYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRYButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softHalterOilMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRYStone(on root: SCNNode) {
        if root.childNode(withName: "htHRYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRYStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softHalterOilMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHRYSoil(on root: SCNNode) {
        if root.childNode(withName: "htHRYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRYSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHalterOilMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRYCloth(on root: SCNNode) {
        if root.childNode(withName: "htHRYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRYCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHalterOilMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRYBase(on root: SCNNode) {
        if root.childNode(withName: "htHRYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRYBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHalterOilMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRYShadow(on root: SCNNode) {
        if root.childNode(withName: "htHRYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRYShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHalterOilMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHalterOilMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
