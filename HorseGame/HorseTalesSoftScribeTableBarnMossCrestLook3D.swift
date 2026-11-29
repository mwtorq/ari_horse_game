import SceneKit
import UIKit

/// Soft HT SoftScribeTableBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScribeTableBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFOOBlooms(on: root)
        addFOOStems(on: root)
        addFOOLeaves(on: root)
        addFOOBees(on: root)
        addFOODew(on: root)
        addFOOGrass(on: root)
        addFOOButterfly(on: root)
        addFOOStone(on: root)
        addFOOSoil(on: root)
        addFOOCloth(on: root)
        addFOOBase(on: root)
        addFOOShadow(on: root)
        polishSoftScribeTableBarnMossCrestMaterials(on: root)
    }

    private static func addFOOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFOOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOOBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softScribeTableBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOOStems(on root: SCNNode) {
        if root.childNode(withName: "htFOOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOOStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softScribeTableBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFOOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFOOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOOLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softScribeTableBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFOOBees(on root: SCNNode) {
        if root.childNode(withName: "htFOOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOOBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softScribeTableBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOODew(on root: SCNNode) {
        if root.childNode(withName: "htFOODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOODew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softScribeTableBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFOOGrass(on root: SCNNode) {
        if root.childNode(withName: "htFOOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOOGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softScribeTableBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFOOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFOOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOOButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softScribeTableBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOOStone(on root: SCNNode) {
        if root.childNode(withName: "htFOOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOOStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softScribeTableBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFOOSoil(on root: SCNNode) {
        if root.childNode(withName: "htFOOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOOSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softScribeTableBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOOCloth(on root: SCNNode) {
        if root.childNode(withName: "htFOOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOOCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softScribeTableBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOOBase(on root: SCNNode) {
        if root.childNode(withName: "htFOOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOOBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softScribeTableBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOOShadow(on root: SCNNode) {
        if root.childNode(withName: "htFOOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOOShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softScribeTableBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScribeTableBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
