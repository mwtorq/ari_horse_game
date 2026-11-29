import SceneKit
import UIKit

/// Soft HT SoftLiquidSanderMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLiquidSanderMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDIVBlooms(on: root)
        addDIVStems(on: root)
        addDIVLeaves(on: root)
        addDIVBees(on: root)
        addDIVDew(on: root)
        addDIVGrass(on: root)
        addDIVButterfly(on: root)
        addDIVStone(on: root)
        addDIVSoil(on: root)
        addDIVCloth(on: root)
        addDIVBase(on: root)
        addDIVShadow(on: root)
        polishSoftLiquidSanderMossCrestMaterials(on: root)
    }

    private static func addDIVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDIVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIVBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softLiquidSanderMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDIVStems(on root: SCNNode) {
        if root.childNode(withName: "htDIVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIVStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softLiquidSanderMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDIVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDIVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIVLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softLiquidSanderMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDIVBees(on root: SCNNode) {
        if root.childNode(withName: "htDIVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIVBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softLiquidSanderMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDIVDew(on root: SCNNode) {
        if root.childNode(withName: "htDIVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIVDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softLiquidSanderMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDIVGrass(on root: SCNNode) {
        if root.childNode(withName: "htDIVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIVGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softLiquidSanderMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDIVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDIVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIVButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softLiquidSanderMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDIVStone(on root: SCNNode) {
        if root.childNode(withName: "htDIVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIVStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softLiquidSanderMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDIVSoil(on root: SCNNode) {
        if root.childNode(withName: "htDIVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIVSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLiquidSanderMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDIVCloth(on root: SCNNode) {
        if root.childNode(withName: "htDIVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIVCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLiquidSanderMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDIVBase(on root: SCNNode) {
        if root.childNode(withName: "htDIVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIVBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLiquidSanderMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDIVShadow(on root: SCNNode) {
        if root.childNode(withName: "htDIVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDIVShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLiquidSanderMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLiquidSanderMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
