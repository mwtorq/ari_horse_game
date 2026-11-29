import SceneKit
import UIKit

/// Soft HT SoftAnaheim accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAnaheimLook3D {

    static func applyAll(on root: SCNNode) {{
        addAnhBlooms(on: root)
        addAnhStems(on: root)
        addAnhLeaves(on: root)
        addAnhBees(on: root)
        addAnhDew(on: root)
        addAnhGrass(on: root)
        addAnhButterfly(on: root)
        addAnhStone(on: root)
        addAnhSoil(on: root)
        addAnhCloth(on: root)
        addAnhBase(on: root)
        addAnhShadow(on: root)
        polishSoftAnaheimMaterials(on: root)
    }

    private static func addAnhBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAnhBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnhBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softAnaheimBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAnhStems(on root: SCNNode) {
        if root.childNode(withName: "htAnhStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnhStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softAnaheimStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAnhLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAnhLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnhLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softAnaheimLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAnhBees(on root: SCNNode) {
        if root.childNode(withName: "htAnhBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnhBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softAnaheimBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAnhDew(on root: SCNNode) {
        if root.childNode(withName: "htAnhDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnhDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softAnaheimDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAnhGrass(on root: SCNNode) {
        if root.childNode(withName: "htAnhGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnhGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softAnaheimGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAnhButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAnhButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnhButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softAnaheimButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAnhStone(on root: SCNNode) {
        if root.childNode(withName: "htAnhStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnhStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softAnaheimStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAnhSoil(on root: SCNNode) {
        if root.childNode(withName: "htAnhSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnhSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAnaheimSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAnhCloth(on root: SCNNode) {
        if root.childNode(withName: "htAnhCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnhCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAnaheimCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAnhBase(on root: SCNNode) {
        if root.childNode(withName: "htAnhBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnhBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAnaheimBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAnhShadow(on root: SCNNode) {
        if root.childNode(withName: "htAnhShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAnhShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softAnaheimShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAnaheimMaterials(on root: SCNNode) {
        root.enumerateChildNodes {{ node, _ in
            guard let name = node.name, name.hasPrefix("ht") else {{ return }}
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }}
    }}
}}
