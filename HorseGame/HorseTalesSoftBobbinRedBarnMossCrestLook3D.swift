import SceneKit
import UIKit

/// Soft HT SoftBobbinRedBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBobbinRedBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKDOBlooms(on: root)
        addKDOStems(on: root)
        addKDOLeaves(on: root)
        addKDOBees(on: root)
        addKDODew(on: root)
        addKDOGrass(on: root)
        addKDOButterfly(on: root)
        addKDOStone(on: root)
        addKDOSoil(on: root)
        addKDOCloth(on: root)
        addKDOBase(on: root)
        addKDOShadow(on: root)
        polishSoftBobbinRedBarnMossCrestMaterials(on: root)
    }

    private static func addKDOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKDOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDOBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBobbinRedBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDOStems(on root: SCNNode) {
        if root.childNode(withName: "htKDOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDOStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBobbinRedBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKDOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKDOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDOLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBobbinRedBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKDOBees(on root: SCNNode) {
        if root.childNode(withName: "htKDOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDOBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBobbinRedBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDODew(on root: SCNNode) {
        if root.childNode(withName: "htKDODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDODew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBobbinRedBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKDOGrass(on root: SCNNode) {
        if root.childNode(withName: "htKDOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDOGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBobbinRedBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKDOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKDOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDOButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBobbinRedBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDOStone(on root: SCNNode) {
        if root.childNode(withName: "htKDOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDOStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBobbinRedBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKDOSoil(on root: SCNNode) {
        if root.childNode(withName: "htKDOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDOSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBobbinRedBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDOCloth(on root: SCNNode) {
        if root.childNode(withName: "htKDOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDOCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBobbinRedBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDOBase(on root: SCNNode) {
        if root.childNode(withName: "htKDOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDOBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBobbinRedBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDOShadow(on root: SCNNode) {
        if root.childNode(withName: "htKDOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDOShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBobbinRedBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBobbinRedBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
