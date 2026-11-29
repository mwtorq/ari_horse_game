import SceneKit
import UIKit

/// Soft HT SoftHayloftHookMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHayloftHookMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGSYBlooms(on: root)
        addGSYStems(on: root)
        addGSYLeaves(on: root)
        addGSYBees(on: root)
        addGSYDew(on: root)
        addGSYGrass(on: root)
        addGSYButterfly(on: root)
        addGSYStone(on: root)
        addGSYSoil(on: root)
        addGSYCloth(on: root)
        addGSYBase(on: root)
        addGSYShadow(on: root)
        polishSoftHayloftHookMossCrestMaterials(on: root)
    }

    private static func addGSYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGSYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSYBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softHayloftHookMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSYStems(on root: SCNNode) {
        if root.childNode(withName: "htGSYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSYStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softHayloftHookMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGSYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGSYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSYLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softHayloftHookMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGSYBees(on root: SCNNode) {
        if root.childNode(withName: "htGSYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSYBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softHayloftHookMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSYDew(on root: SCNNode) {
        if root.childNode(withName: "htGSYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSYDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softHayloftHookMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGSYGrass(on root: SCNNode) {
        if root.childNode(withName: "htGSYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSYGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softHayloftHookMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGSYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGSYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSYButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softHayloftHookMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSYStone(on root: SCNNode) {
        if root.childNode(withName: "htGSYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSYStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softHayloftHookMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGSYSoil(on root: SCNNode) {
        if root.childNode(withName: "htGSYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSYSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHayloftHookMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSYCloth(on root: SCNNode) {
        if root.childNode(withName: "htGSYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSYCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHayloftHookMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSYBase(on root: SCNNode) {
        if root.childNode(withName: "htGSYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSYBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHayloftHookMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSYShadow(on root: SCNNode) {
        if root.childNode(withName: "htGSYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSYShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHayloftHookMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHayloftHookMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
