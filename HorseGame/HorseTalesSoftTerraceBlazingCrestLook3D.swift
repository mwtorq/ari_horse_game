import SceneKit
import UIKit

/// Soft HT SoftTerraceBlazingCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTerraceBlazingCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTrfBlooms(on: root)
        addTrfStems(on: root)
        addTrfLeaves(on: root)
        addTrfBees(on: root)
        addTrfDew(on: root)
        addTrfGrass(on: root)
        addTrfButterfly(on: root)
        addTrfStone(on: root)
        addTrfSoil(on: root)
        addTrfCloth(on: root)
        addTrfBase(on: root)
        addTrfShadow(on: root)
        polishSoftTerraceBlazingCrestMaterials(on: root)
    }

    private static func addTrfBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTrfBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrfBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softTerraceBlazingCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTrfStems(on root: SCNNode) {
        if root.childNode(withName: "htTrfStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrfStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softTerraceBlazingCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTrfLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTrfLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrfLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softTerraceBlazingCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTrfBees(on root: SCNNode) {
        if root.childNode(withName: "htTrfBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrfBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softTerraceBlazingCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTrfDew(on root: SCNNode) {
        if root.childNode(withName: "htTrfDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrfDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softTerraceBlazingCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTrfGrass(on root: SCNNode) {
        if root.childNode(withName: "htTrfGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrfGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softTerraceBlazingCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTrfButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTrfButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrfButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softTerraceBlazingCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTrfStone(on root: SCNNode) {
        if root.childNode(withName: "htTrfStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrfStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softTerraceBlazingCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTrfSoil(on root: SCNNode) {
        if root.childNode(withName: "htTrfSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrfSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTerraceBlazingCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTrfCloth(on root: SCNNode) {
        if root.childNode(withName: "htTrfCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrfCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTerraceBlazingCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTrfBase(on root: SCNNode) {
        if root.childNode(withName: "htTrfBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrfBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTerraceBlazingCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTrfShadow(on root: SCNNode) {
        if root.childNode(withName: "htTrfShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTrfShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTerraceBlazingCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTerraceBlazingCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
