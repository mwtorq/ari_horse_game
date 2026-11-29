import SceneKit
import UIKit

/// Soft HT SoftAcornFallMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAcornFallMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOpjBlooms(on: root)
        addOpjStems(on: root)
        addOpjLeaves(on: root)
        addOpjBees(on: root)
        addOpjDew(on: root)
        addOpjGrass(on: root)
        addOpjButterfly(on: root)
        addOpjStone(on: root)
        addOpjSoil(on: root)
        addOpjCloth(on: root)
        addOpjBase(on: root)
        addOpjShadow(on: root)
        polishSoftAcornFallMossCrestMaterials(on: root)
    }

    private static func addOpjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOpjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOpjBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softAcornFallMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOpjStems(on root: SCNNode) {
        if root.childNode(withName: "htOpjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOpjStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softAcornFallMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOpjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOpjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOpjLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softAcornFallMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOpjBees(on root: SCNNode) {
        if root.childNode(withName: "htOpjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOpjBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softAcornFallMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOpjDew(on root: SCNNode) {
        if root.childNode(withName: "htOpjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOpjDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softAcornFallMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOpjGrass(on root: SCNNode) {
        if root.childNode(withName: "htOpjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOpjGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softAcornFallMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOpjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOpjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOpjButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softAcornFallMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOpjStone(on root: SCNNode) {
        if root.childNode(withName: "htOpjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOpjStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softAcornFallMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOpjSoil(on root: SCNNode) {
        if root.childNode(withName: "htOpjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOpjSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAcornFallMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOpjCloth(on root: SCNNode) {
        if root.childNode(withName: "htOpjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOpjCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAcornFallMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOpjBase(on root: SCNNode) {
        if root.childNode(withName: "htOpjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOpjBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAcornFallMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOpjShadow(on root: SCNNode) {
        if root.childNode(withName: "htOpjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOpjShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAcornFallMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAcornFallMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
