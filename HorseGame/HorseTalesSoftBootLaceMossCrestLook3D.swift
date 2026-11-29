import SceneKit
import UIKit

/// Soft HT SoftBootLaceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootLaceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMifBlooms(on: root)
        addMifStems(on: root)
        addMifLeaves(on: root)
        addMifBees(on: root)
        addMifDew(on: root)
        addMifGrass(on: root)
        addMifButterfly(on: root)
        addMifStone(on: root)
        addMifSoil(on: root)
        addMifCloth(on: root)
        addMifBase(on: root)
        addMifShadow(on: root)
        polishSoftBootLaceMossCrestMaterials(on: root)
    }

    private static func addMifBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMifBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMifBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootLaceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMifStems(on root: SCNNode) {
        if root.childNode(withName: "htMifStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMifStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootLaceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMifLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMifLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMifLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootLaceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMifBees(on root: SCNNode) {
        if root.childNode(withName: "htMifBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMifBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootLaceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMifDew(on root: SCNNode) {
        if root.childNode(withName: "htMifDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMifDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootLaceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMifGrass(on root: SCNNode) {
        if root.childNode(withName: "htMifGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMifGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootLaceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMifButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMifButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMifButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootLaceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMifStone(on root: SCNNode) {
        if root.childNode(withName: "htMifStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMifStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootLaceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMifSoil(on root: SCNNode) {
        if root.childNode(withName: "htMifSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMifSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBootLaceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMifCloth(on root: SCNNode) {
        if root.childNode(withName: "htMifCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMifCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBootLaceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMifBase(on root: SCNNode) {
        if root.childNode(withName: "htMifBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMifBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBootLaceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMifShadow(on root: SCNNode) {
        if root.childNode(withName: "htMifShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMifShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBootLaceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootLaceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
