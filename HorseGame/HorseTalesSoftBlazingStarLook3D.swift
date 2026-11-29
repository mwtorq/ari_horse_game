import SceneKit
import UIKit

/// Soft HT SoftBlazingStar accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlazingStarLook3D {

    static func applyAll(on root: SCNNode) {
        addBlzBlooms(on: root)
        addBlzStems(on: root)
        addBlzLeaves(on: root)
        addBlzBees(on: root)
        addBlzDew(on: root)
        addBlzGrass(on: root)
        addBlzButterfly(on: root)
        addBlzStone(on: root)
        addBlzSoil(on: root)
        addBlzCloth(on: root)
        addBlzBase(on: root)
        addBlzShadow(on: root)
        polishSoftBlazingStarMaterials(on: root)
    }

    private static func addBlzBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBlzBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlzBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlazingStarBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBlzStems(on root: SCNNode) {
        if root.childNode(withName: "htBlzStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlzStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlazingStarStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBlzLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBlzLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlzLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlazingStarLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBlzBees(on root: SCNNode) {
        if root.childNode(withName: "htBlzBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlzBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlazingStarBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBlzDew(on root: SCNNode) {
        if root.childNode(withName: "htBlzDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlzDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlazingStarDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBlzGrass(on root: SCNNode) {
        if root.childNode(withName: "htBlzGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlzGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlazingStarGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBlzButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBlzButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlzButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlazingStarButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBlzStone(on root: SCNNode) {
        if root.childNode(withName: "htBlzStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlzStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlazingStarStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBlzSoil(on root: SCNNode) {
        if root.childNode(withName: "htBlzSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlzSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBlazingStarSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBlzCloth(on root: SCNNode) {
        if root.childNode(withName: "htBlzCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlzCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBlazingStarCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBlzBase(on root: SCNNode) {
        if root.childNode(withName: "htBlzBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlzBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBlazingStarBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBlzShadow(on root: SCNNode) {
        if root.childNode(withName: "htBlzShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBlzShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softBlazingStarShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlazingStarMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
