import SceneKit
import UIKit

/// Soft HT SoftSaddleLatigoMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSaddleLatigoMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHPIBlooms(on: root)
        addHPIStems(on: root)
        addHPILeaves(on: root)
        addHPIBees(on: root)
        addHPIDew(on: root)
        addHPIGrass(on: root)
        addHPIButterfly(on: root)
        addHPIStone(on: root)
        addHPISoil(on: root)
        addHPICloth(on: root)
        addHPIBase(on: root)
        addHPIShadow(on: root)
        polishSoftSaddleLatigoMossCrestMaterials(on: root)
    }

    private static func addHPIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHPIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPIBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSaddleLatigoMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPIStems(on root: SCNNode) {
        if root.childNode(withName: "htHPIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPIStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSaddleLatigoMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHPILeaves(on root: SCNNode) {
        if root.childNode(withName: "htHPILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPILeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSaddleLatigoMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHPIBees(on root: SCNNode) {
        if root.childNode(withName: "htHPIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPIBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSaddleLatigoMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPIDew(on root: SCNNode) {
        if root.childNode(withName: "htHPIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPIDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSaddleLatigoMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHPIGrass(on root: SCNNode) {
        if root.childNode(withName: "htHPIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPIGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSaddleLatigoMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHPIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHPIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPIButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSaddleLatigoMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHPIStone(on root: SCNNode) {
        if root.childNode(withName: "htHPIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPIStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSaddleLatigoMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHPISoil(on root: SCNNode) {
        if root.childNode(withName: "htHPISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPISoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSaddleLatigoMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPICloth(on root: SCNNode) {
        if root.childNode(withName: "htHPICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPICloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSaddleLatigoMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPIBase(on root: SCNNode) {
        if root.childNode(withName: "htHPIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPIBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSaddleLatigoMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHPIShadow(on root: SCNNode) {
        if root.childNode(withName: "htHPIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHPIShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSaddleLatigoMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSaddleLatigoMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
