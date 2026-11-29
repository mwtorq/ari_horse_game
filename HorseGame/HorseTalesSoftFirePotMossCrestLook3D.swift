import SceneKit
import UIKit

/// Soft HT SoftFirePotMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFirePotMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCDHBlooms(on: root)
        addCDHStems(on: root)
        addCDHLeaves(on: root)
        addCDHBees(on: root)
        addCDHDew(on: root)
        addCDHGrass(on: root)
        addCDHButterfly(on: root)
        addCDHStone(on: root)
        addCDHSoil(on: root)
        addCDHCloth(on: root)
        addCDHBase(on: root)
        addCDHShadow(on: root)
        polishSoftFirePotMossCrestMaterials(on: root)
    }

    private static func addCDHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCDHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDHBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softFirePotMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDHStems(on root: SCNNode) {
        if root.childNode(withName: "htCDHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDHStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softFirePotMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCDHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCDHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDHLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softFirePotMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCDHBees(on root: SCNNode) {
        if root.childNode(withName: "htCDHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDHBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softFirePotMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDHDew(on root: SCNNode) {
        if root.childNode(withName: "htCDHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDHDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softFirePotMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCDHGrass(on root: SCNNode) {
        if root.childNode(withName: "htCDHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDHGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softFirePotMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCDHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCDHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDHButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softFirePotMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCDHStone(on root: SCNNode) {
        if root.childNode(withName: "htCDHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDHStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softFirePotMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCDHSoil(on root: SCNNode) {
        if root.childNode(withName: "htCDHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDHSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFirePotMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDHCloth(on root: SCNNode) {
        if root.childNode(withName: "htCDHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDHCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFirePotMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDHBase(on root: SCNNode) {
        if root.childNode(withName: "htCDHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDHBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFirePotMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCDHShadow(on root: SCNNode) {
        if root.childNode(withName: "htCDHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCDHShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softFirePotMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFirePotMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
