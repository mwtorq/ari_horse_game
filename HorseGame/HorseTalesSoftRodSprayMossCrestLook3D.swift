import SceneKit
import UIKit

/// Soft HT SoftRodSprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRodSprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKISBlooms(on: root)
        addKISStems(on: root)
        addKISLeaves(on: root)
        addKISBees(on: root)
        addKISDew(on: root)
        addKISGrass(on: root)
        addKISButterfly(on: root)
        addKISStone(on: root)
        addKISSoil(on: root)
        addKISCloth(on: root)
        addKISBase(on: root)
        addKISShadow(on: root)
        polishSoftRodSprayMossCrestMaterials(on: root)
    }

    private static func addKISBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKISBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKISBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softRodSprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKISStems(on root: SCNNode) {
        if root.childNode(withName: "htKISStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKISStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softRodSprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKISLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKISLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKISLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softRodSprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKISBees(on root: SCNNode) {
        if root.childNode(withName: "htKISBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKISBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softRodSprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKISDew(on root: SCNNode) {
        if root.childNode(withName: "htKISDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKISDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softRodSprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKISGrass(on root: SCNNode) {
        if root.childNode(withName: "htKISGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKISGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softRodSprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKISButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKISButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKISButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softRodSprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKISStone(on root: SCNNode) {
        if root.childNode(withName: "htKISStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKISStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softRodSprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKISSoil(on root: SCNNode) {
        if root.childNode(withName: "htKISSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKISSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRodSprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKISCloth(on root: SCNNode) {
        if root.childNode(withName: "htKISCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKISCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRodSprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKISBase(on root: SCNNode) {
        if root.childNode(withName: "htKISBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKISBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRodSprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKISShadow(on root: SCNNode) {
        if root.childNode(withName: "htKISShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKISShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softRodSprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRodSprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
