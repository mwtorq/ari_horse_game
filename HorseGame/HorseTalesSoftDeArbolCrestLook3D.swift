import SceneKit
import UIKit

/// Soft HT SoftDeArbolCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDeArbolCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDarBlooms(on: root)
        addDarStems(on: root)
        addDarLeaves(on: root)
        addDarBees(on: root)
        addDarDew(on: root)
        addDarGrass(on: root)
        addDarButterfly(on: root)
        addDarStone(on: root)
        addDarSoil(on: root)
        addDarCloth(on: root)
        addDarBase(on: root)
        addDarShadow(on: root)
        polishSoftDeArbolCrestMaterials(on: root)
    }

    private static func addDarBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDarBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDarBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softDeArbolCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDarStems(on root: SCNNode) {
        if root.childNode(withName: "htDarStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDarStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softDeArbolCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDarLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDarLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDarLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softDeArbolCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDarBees(on root: SCNNode) {
        if root.childNode(withName: "htDarBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDarBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softDeArbolCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDarDew(on root: SCNNode) {
        if root.childNode(withName: "htDarDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDarDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softDeArbolCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDarGrass(on root: SCNNode) {
        if root.childNode(withName: "htDarGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDarGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softDeArbolCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDarButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDarButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDarButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softDeArbolCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDarStone(on root: SCNNode) {
        if root.childNode(withName: "htDarStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDarStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softDeArbolCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDarSoil(on root: SCNNode) {
        if root.childNode(withName: "htDarSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDarSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDeArbolCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDarCloth(on root: SCNNode) {
        if root.childNode(withName: "htDarCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDarCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDeArbolCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDarBase(on root: SCNNode) {
        if root.childNode(withName: "htDarBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDarBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDeArbolCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDarShadow(on root: SCNNode) {
        if root.childNode(withName: "htDarShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDarShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softDeArbolCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDeArbolCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
