import SceneKit
import UIKit

/// Soft HT SoftTrailerRampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrailerRampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAZQBlooms(on: root)
        addAZQStems(on: root)
        addAZQLeaves(on: root)
        addAZQBees(on: root)
        addAZQDew(on: root)
        addAZQGrass(on: root)
        addAZQButterfly(on: root)
        addAZQStone(on: root)
        addAZQSoil(on: root)
        addAZQCloth(on: root)
        addAZQBase(on: root)
        addAZQShadow(on: root)
        polishSoftTrailerRampMossCrestMaterials(on: root)
    }

    private static func addAZQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAZQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZQBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrailerRampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZQStems(on root: SCNNode) {
        if root.childNode(withName: "htAZQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZQStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrailerRampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAZQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAZQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZQLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrailerRampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAZQBees(on root: SCNNode) {
        if root.childNode(withName: "htAZQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZQBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrailerRampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZQDew(on root: SCNNode) {
        if root.childNode(withName: "htAZQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZQDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrailerRampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAZQGrass(on root: SCNNode) {
        if root.childNode(withName: "htAZQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZQGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrailerRampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAZQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAZQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZQButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrailerRampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAZQStone(on root: SCNNode) {
        if root.childNode(withName: "htAZQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZQStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrailerRampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAZQSoil(on root: SCNNode) {
        if root.childNode(withName: "htAZQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZQSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTrailerRampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZQCloth(on root: SCNNode) {
        if root.childNode(withName: "htAZQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZQCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTrailerRampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZQBase(on root: SCNNode) {
        if root.childNode(withName: "htAZQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZQBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTrailerRampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAZQShadow(on root: SCNNode) {
        if root.childNode(withName: "htAZQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAZQShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTrailerRampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrailerRampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
