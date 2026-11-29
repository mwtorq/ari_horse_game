import SceneKit
import UIKit

/// Soft HT SoftEnokiCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEnokiCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEnoBlooms(on: root)
        addEnoStems(on: root)
        addEnoLeaves(on: root)
        addEnoBees(on: root)
        addEnoDew(on: root)
        addEnoGrass(on: root)
        addEnoButterfly(on: root)
        addEnoStone(on: root)
        addEnoSoil(on: root)
        addEnoCloth(on: root)
        addEnoBase(on: root)
        addEnoShadow(on: root)
        polishSoftEnokiCrestMaterials(on: root)
    }

    private static func addEnoBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEnoBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEnoBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softEnokiCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEnoStems(on root: SCNNode) {
        if root.childNode(withName: "htEnoStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEnoStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softEnokiCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEnoLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEnoLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEnoLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softEnokiCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEnoBees(on root: SCNNode) {
        if root.childNode(withName: "htEnoBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEnoBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softEnokiCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEnoDew(on root: SCNNode) {
        if root.childNode(withName: "htEnoDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEnoDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softEnokiCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEnoGrass(on root: SCNNode) {
        if root.childNode(withName: "htEnoGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEnoGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softEnokiCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEnoButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEnoButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEnoButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softEnokiCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEnoStone(on root: SCNNode) {
        if root.childNode(withName: "htEnoStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEnoStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softEnokiCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEnoSoil(on root: SCNNode) {
        if root.childNode(withName: "htEnoSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEnoSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEnokiCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEnoCloth(on root: SCNNode) {
        if root.childNode(withName: "htEnoCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEnoCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEnokiCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEnoBase(on root: SCNNode) {
        if root.childNode(withName: "htEnoBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEnoBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEnokiCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEnoShadow(on root: SCNNode) {
        if root.childNode(withName: "htEnoShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEnoShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softEnokiCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEnokiCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
