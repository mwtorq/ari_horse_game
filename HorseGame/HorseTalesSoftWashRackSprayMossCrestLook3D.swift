import SceneKit
import UIKit

/// Soft HT SoftWashRackSprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWashRackSprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHGABlooms(on: root)
        addHGAStems(on: root)
        addHGALeaves(on: root)
        addHGABees(on: root)
        addHGADew(on: root)
        addHGAGrass(on: root)
        addHGAButterfly(on: root)
        addHGAStone(on: root)
        addHGASoil(on: root)
        addHGACloth(on: root)
        addHGABase(on: root)
        addHGAShadow(on: root)
        polishSoftWashRackSprayMossCrestMaterials(on: root)
    }

    private static func addHGABlooms(on root: SCNNode) {
        if root.childNode(withName: "htHGABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGABlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softWashRackSprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGAStems(on root: SCNNode) {
        if root.childNode(withName: "htHGAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGAStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softWashRackSprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHGALeaves(on root: SCNNode) {
        if root.childNode(withName: "htHGALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGALeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softWashRackSprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHGABees(on root: SCNNode) {
        if root.childNode(withName: "htHGABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGABees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softWashRackSprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGADew(on root: SCNNode) {
        if root.childNode(withName: "htHGADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGADew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softWashRackSprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHGAGrass(on root: SCNNode) {
        if root.childNode(withName: "htHGAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGAGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softWashRackSprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHGAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHGAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGAButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softWashRackSprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHGAStone(on root: SCNNode) {
        if root.childNode(withName: "htHGAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGAStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softWashRackSprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHGASoil(on root: SCNNode) {
        if root.childNode(withName: "htHGASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGASoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWashRackSprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGACloth(on root: SCNNode) {
        if root.childNode(withName: "htHGACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGACloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWashRackSprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGABase(on root: SCNNode) {
        if root.childNode(withName: "htHGABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGABase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWashRackSprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHGAShadow(on root: SCNNode) {
        if root.childNode(withName: "htHGAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHGAShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWashRackSprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWashRackSprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
