import SceneKit
import UIKit

/// Soft HT SoftWireCupMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWireCupMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDJLBlooms(on: root)
        addDJLStems(on: root)
        addDJLLeaves(on: root)
        addDJLBees(on: root)
        addDJLDew(on: root)
        addDJLGrass(on: root)
        addDJLButterfly(on: root)
        addDJLStone(on: root)
        addDJLSoil(on: root)
        addDJLCloth(on: root)
        addDJLBase(on: root)
        addDJLShadow(on: root)
        polishSoftWireCupMossCrestMaterials(on: root)
    }

    private static func addDJLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDJLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJLBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softWireCupMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJLStems(on root: SCNNode) {
        if root.childNode(withName: "htDJLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJLStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softWireCupMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDJLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDJLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJLLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softWireCupMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDJLBees(on root: SCNNode) {
        if root.childNode(withName: "htDJLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJLBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softWireCupMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJLDew(on root: SCNNode) {
        if root.childNode(withName: "htDJLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJLDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softWireCupMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDJLGrass(on root: SCNNode) {
        if root.childNode(withName: "htDJLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJLGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softWireCupMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDJLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDJLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJLButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softWireCupMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJLStone(on root: SCNNode) {
        if root.childNode(withName: "htDJLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJLStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softWireCupMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDJLSoil(on root: SCNNode) {
        if root.childNode(withName: "htDJLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJLSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWireCupMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJLCloth(on root: SCNNode) {
        if root.childNode(withName: "htDJLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJLCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWireCupMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJLBase(on root: SCNNode) {
        if root.childNode(withName: "htDJLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJLBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWireCupMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJLShadow(on root: SCNNode) {
        if root.childNode(withName: "htDJLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJLShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWireCupMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWireCupMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
