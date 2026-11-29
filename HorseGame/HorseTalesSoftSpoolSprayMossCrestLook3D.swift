import SceneKit
import UIKit

/// Soft HT SoftSpoolSprayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpoolSprayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKBIBlooms(on: root)
        addKBIStems(on: root)
        addKBILeaves(on: root)
        addKBIBees(on: root)
        addKBIDew(on: root)
        addKBIGrass(on: root)
        addKBIButterfly(on: root)
        addKBIStone(on: root)
        addKBISoil(on: root)
        addKBICloth(on: root)
        addKBIBase(on: root)
        addKBIShadow(on: root)
        polishSoftSpoolSprayMossCrestMaterials(on: root)
    }

    private static func addKBIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKBIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBIBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpoolSprayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBIStems(on root: SCNNode) {
        if root.childNode(withName: "htKBIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBIStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpoolSprayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKBILeaves(on root: SCNNode) {
        if root.childNode(withName: "htKBILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBILeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpoolSprayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKBIBees(on root: SCNNode) {
        if root.childNode(withName: "htKBIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBIBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpoolSprayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBIDew(on root: SCNNode) {
        if root.childNode(withName: "htKBIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBIDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpoolSprayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKBIGrass(on root: SCNNode) {
        if root.childNode(withName: "htKBIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBIGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpoolSprayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKBIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKBIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBIButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpoolSprayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKBIStone(on root: SCNNode) {
        if root.childNode(withName: "htKBIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBIStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpoolSprayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKBISoil(on root: SCNNode) {
        if root.childNode(withName: "htKBISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBISoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpoolSprayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBICloth(on root: SCNNode) {
        if root.childNode(withName: "htKBICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBICloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpoolSprayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBIBase(on root: SCNNode) {
        if root.childNode(withName: "htKBIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBIBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpoolSprayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKBIShadow(on root: SCNNode) {
        if root.childNode(withName: "htKBIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKBIShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSpoolSprayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpoolSprayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
