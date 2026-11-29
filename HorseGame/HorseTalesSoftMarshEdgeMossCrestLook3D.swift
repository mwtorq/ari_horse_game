import SceneKit
import UIKit

/// Soft HT SoftMarshEdgeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMarshEdgeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIimBlooms(on: root)
        addIimStems(on: root)
        addIimLeaves(on: root)
        addIimBees(on: root)
        addIimDew(on: root)
        addIimGrass(on: root)
        addIimButterfly(on: root)
        addIimStone(on: root)
        addIimSoil(on: root)
        addIimCloth(on: root)
        addIimBase(on: root)
        addIimShadow(on: root)
        polishSoftMarshEdgeMossCrestMaterials(on: root)
    }

    private static func addIimBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIimBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIimBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMarshEdgeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIimStems(on root: SCNNode) {
        if root.childNode(withName: "htIimStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIimStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMarshEdgeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIimLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIimLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIimLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMarshEdgeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIimBees(on root: SCNNode) {
        if root.childNode(withName: "htIimBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIimBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMarshEdgeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIimDew(on root: SCNNode) {
        if root.childNode(withName: "htIimDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIimDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMarshEdgeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIimGrass(on root: SCNNode) {
        if root.childNode(withName: "htIimGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIimGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMarshEdgeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIimButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIimButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIimButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMarshEdgeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIimStone(on root: SCNNode) {
        if root.childNode(withName: "htIimStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIimStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMarshEdgeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIimSoil(on root: SCNNode) {
        if root.childNode(withName: "htIimSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIimSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMarshEdgeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIimCloth(on root: SCNNode) {
        if root.childNode(withName: "htIimCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIimCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMarshEdgeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIimBase(on root: SCNNode) {
        if root.childNode(withName: "htIimBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIimBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMarshEdgeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIimShadow(on root: SCNNode) {
        if root.childNode(withName: "htIimShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIimShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMarshEdgeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMarshEdgeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
