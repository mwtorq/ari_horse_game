import SceneKit
import UIKit

/// Soft HT SoftKerckhaertSXMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKerckhaertSXMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCGZBlooms(on: root)
        addCGZStems(on: root)
        addCGZLeaves(on: root)
        addCGZBees(on: root)
        addCGZDew(on: root)
        addCGZGrass(on: root)
        addCGZButterfly(on: root)
        addCGZStone(on: root)
        addCGZSoil(on: root)
        addCGZCloth(on: root)
        addCGZBase(on: root)
        addCGZShadow(on: root)
        polishSoftKerckhaertSXMossCrestMaterials(on: root)
    }

    private static func addCGZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCGZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGZBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softKerckhaertSXMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGZStems(on root: SCNNode) {
        if root.childNode(withName: "htCGZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGZStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softKerckhaertSXMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCGZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCGZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGZLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softKerckhaertSXMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCGZBees(on root: SCNNode) {
        if root.childNode(withName: "htCGZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGZBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softKerckhaertSXMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGZDew(on root: SCNNode) {
        if root.childNode(withName: "htCGZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGZDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softKerckhaertSXMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCGZGrass(on root: SCNNode) {
        if root.childNode(withName: "htCGZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGZGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softKerckhaertSXMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCGZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCGZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGZButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softKerckhaertSXMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGZStone(on root: SCNNode) {
        if root.childNode(withName: "htCGZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGZStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softKerckhaertSXMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCGZSoil(on root: SCNNode) {
        if root.childNode(withName: "htCGZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGZSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softKerckhaertSXMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGZCloth(on root: SCNNode) {
        if root.childNode(withName: "htCGZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGZCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softKerckhaertSXMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGZBase(on root: SCNNode) {
        if root.childNode(withName: "htCGZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGZBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softKerckhaertSXMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGZShadow(on root: SCNNode) {
        if root.childNode(withName: "htCGZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGZShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softKerckhaertSXMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKerckhaertSXMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
