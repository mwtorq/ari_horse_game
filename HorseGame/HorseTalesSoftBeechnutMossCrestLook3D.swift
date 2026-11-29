import SceneKit
import UIKit

/// Soft HT SoftBeechnutMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBeechnutMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFckBlooms(on: root)
        addFckStems(on: root)
        addFckLeaves(on: root)
        addFckBees(on: root)
        addFckDew(on: root)
        addFckGrass(on: root)
        addFckButterfly(on: root)
        addFckStone(on: root)
        addFckSoil(on: root)
        addFckCloth(on: root)
        addFckBase(on: root)
        addFckShadow(on: root)
        polishSoftBeechnutMossCrestMaterials(on: root)
    }

    private static func addFckBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFckBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFckBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBeechnutMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFckStems(on root: SCNNode) {
        if root.childNode(withName: "htFckStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFckStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBeechnutMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFckLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFckLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFckLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBeechnutMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFckBees(on root: SCNNode) {
        if root.childNode(withName: "htFckBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFckBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBeechnutMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFckDew(on root: SCNNode) {
        if root.childNode(withName: "htFckDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFckDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBeechnutMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFckGrass(on root: SCNNode) {
        if root.childNode(withName: "htFckGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFckGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBeechnutMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFckButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFckButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFckButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBeechnutMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFckStone(on root: SCNNode) {
        if root.childNode(withName: "htFckStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFckStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBeechnutMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFckSoil(on root: SCNNode) {
        if root.childNode(withName: "htFckSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFckSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBeechnutMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFckCloth(on root: SCNNode) {
        if root.childNode(withName: "htFckCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFckCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBeechnutMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFckBase(on root: SCNNode) {
        if root.childNode(withName: "htFckBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFckBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBeechnutMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFckShadow(on root: SCNNode) {
        if root.childNode(withName: "htFckShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFckShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBeechnutMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBeechnutMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
