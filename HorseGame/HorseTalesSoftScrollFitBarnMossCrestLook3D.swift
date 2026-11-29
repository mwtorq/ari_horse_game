import SceneKit
import UIKit

/// Soft HT SoftScrollFitBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScrollFitBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJJABlooms(on: root)
        addJJAStems(on: root)
        addJJALeaves(on: root)
        addJJABees(on: root)
        addJJADew(on: root)
        addJJAGrass(on: root)
        addJJAButterfly(on: root)
        addJJAStone(on: root)
        addJJASoil(on: root)
        addJJACloth(on: root)
        addJJABase(on: root)
        addJJAShadow(on: root)
        polishSoftScrollFitBarnMossCrestMaterials(on: root)
    }

    private static func addJJABlooms(on root: SCNNode) {
        if root.childNode(withName: "htJJABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJABlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softScrollFitBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJAStems(on root: SCNNode) {
        if root.childNode(withName: "htJJAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJAStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softScrollFitBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJJALeaves(on root: SCNNode) {
        if root.childNode(withName: "htJJALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJALeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softScrollFitBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJJABees(on root: SCNNode) {
        if root.childNode(withName: "htJJABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJABees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softScrollFitBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJADew(on root: SCNNode) {
        if root.childNode(withName: "htJJADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJADew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softScrollFitBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJJAGrass(on root: SCNNode) {
        if root.childNode(withName: "htJJAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJAGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softScrollFitBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJJAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJJAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJAButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softScrollFitBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJJAStone(on root: SCNNode) {
        if root.childNode(withName: "htJJAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJAStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softScrollFitBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJJASoil(on root: SCNNode) {
        if root.childNode(withName: "htJJASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJASoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softScrollFitBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJACloth(on root: SCNNode) {
        if root.childNode(withName: "htJJACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJACloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softScrollFitBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJABase(on root: SCNNode) {
        if root.childNode(withName: "htJJABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJABase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softScrollFitBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJJAShadow(on root: SCNNode) {
        if root.childNode(withName: "htJJAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJJAShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softScrollFitBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScrollFitBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
