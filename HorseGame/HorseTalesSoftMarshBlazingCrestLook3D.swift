import SceneKit
import UIKit

/// Soft HT SoftMarshBlazingCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMarshBlazingCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMbcBlooms(on: root)
        addMbcStems(on: root)
        addMbcLeaves(on: root)
        addMbcBees(on: root)
        addMbcDew(on: root)
        addMbcGrass(on: root)
        addMbcButterfly(on: root)
        addMbcStone(on: root)
        addMbcSoil(on: root)
        addMbcCloth(on: root)
        addMbcBase(on: root)
        addMbcShadow(on: root)
        polishSoftMarshBlazingCrestMaterials(on: root)
    }

    private static func addMbcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMbcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbcBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softMarshBlazingCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMbcStems(on root: SCNNode) {
        if root.childNode(withName: "htMbcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbcStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softMarshBlazingCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMbcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMbcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbcLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softMarshBlazingCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMbcBees(on root: SCNNode) {
        if root.childNode(withName: "htMbcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbcBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softMarshBlazingCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMbcDew(on root: SCNNode) {
        if root.childNode(withName: "htMbcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbcDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softMarshBlazingCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMbcGrass(on root: SCNNode) {
        if root.childNode(withName: "htMbcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbcGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softMarshBlazingCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMbcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMbcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbcButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softMarshBlazingCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMbcStone(on root: SCNNode) {
        if root.childNode(withName: "htMbcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbcStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softMarshBlazingCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMbcSoil(on root: SCNNode) {
        if root.childNode(withName: "htMbcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbcSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMarshBlazingCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMbcCloth(on root: SCNNode) {
        if root.childNode(withName: "htMbcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbcCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMarshBlazingCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMbcBase(on root: SCNNode) {
        if root.childNode(withName: "htMbcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbcBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMarshBlazingCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMbcShadow(on root: SCNNode) {
        if root.childNode(withName: "htMbcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMbcShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softMarshBlazingCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMarshBlazingCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
