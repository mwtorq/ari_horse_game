import SceneKit
import UIKit

/// Soft HT SoftAdjustableWrenchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAdjustableWrenchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCWABlooms(on: root)
        addCWAStems(on: root)
        addCWALeaves(on: root)
        addCWABees(on: root)
        addCWADew(on: root)
        addCWAGrass(on: root)
        addCWAButterfly(on: root)
        addCWAStone(on: root)
        addCWASoil(on: root)
        addCWACloth(on: root)
        addCWABase(on: root)
        addCWAShadow(on: root)
        polishSoftAdjustableWrenchMossCrestMaterials(on: root)
    }

    private static func addCWABlooms(on root: SCNNode) {
        if root.childNode(withName: "htCWABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWABlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softAdjustableWrenchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWAStems(on root: SCNNode) {
        if root.childNode(withName: "htCWAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWAStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softAdjustableWrenchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCWALeaves(on root: SCNNode) {
        if root.childNode(withName: "htCWALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWALeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softAdjustableWrenchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCWABees(on root: SCNNode) {
        if root.childNode(withName: "htCWABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWABees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softAdjustableWrenchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWADew(on root: SCNNode) {
        if root.childNode(withName: "htCWADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWADew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softAdjustableWrenchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCWAGrass(on root: SCNNode) {
        if root.childNode(withName: "htCWAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWAGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softAdjustableWrenchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCWAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCWAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWAButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softAdjustableWrenchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCWAStone(on root: SCNNode) {
        if root.childNode(withName: "htCWAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWAStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softAdjustableWrenchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCWASoil(on root: SCNNode) {
        if root.childNode(withName: "htCWASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWASoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAdjustableWrenchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWACloth(on root: SCNNode) {
        if root.childNode(withName: "htCWACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWACloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAdjustableWrenchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWABase(on root: SCNNode) {
        if root.childNode(withName: "htCWABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWABase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAdjustableWrenchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCWAShadow(on root: SCNNode) {
        if root.childNode(withName: "htCWAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCWAShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softAdjustableWrenchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAdjustableWrenchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
