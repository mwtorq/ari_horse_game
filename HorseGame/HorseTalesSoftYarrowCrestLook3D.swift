import SceneKit
import UIKit

/// Soft HT SoftYarrowCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftYarrowCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYwcBlooms(on: root)
        addYwcStems(on: root)
        addYwcLeaves(on: root)
        addYwcBees(on: root)
        addYwcDew(on: root)
        addYwcGrass(on: root)
        addYwcButterfly(on: root)
        addYwcStone(on: root)
        addYwcSoil(on: root)
        addYwcCloth(on: root)
        addYwcBase(on: root)
        addYwcShadow(on: root)
        polishSoftYarrowCrestMaterials(on: root)
    }

    private static func addYwcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYwcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYwcBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softYarrowCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYwcStems(on root: SCNNode) {
        if root.childNode(withName: "htYwcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYwcStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softYarrowCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYwcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYwcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYwcLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softYarrowCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYwcBees(on root: SCNNode) {
        if root.childNode(withName: "htYwcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYwcBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softYarrowCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYwcDew(on root: SCNNode) {
        if root.childNode(withName: "htYwcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYwcDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softYarrowCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYwcGrass(on root: SCNNode) {
        if root.childNode(withName: "htYwcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYwcGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softYarrowCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYwcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYwcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYwcButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softYarrowCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYwcStone(on root: SCNNode) {
        if root.childNode(withName: "htYwcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYwcStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softYarrowCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYwcSoil(on root: SCNNode) {
        if root.childNode(withName: "htYwcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYwcSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softYarrowCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYwcCloth(on root: SCNNode) {
        if root.childNode(withName: "htYwcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYwcCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softYarrowCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYwcBase(on root: SCNNode) {
        if root.childNode(withName: "htYwcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYwcBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softYarrowCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYwcShadow(on root: SCNNode) {
        if root.childNode(withName: "htYwcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYwcShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softYarrowCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftYarrowCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
