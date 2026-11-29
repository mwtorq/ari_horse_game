import SceneKit
import UIKit

/// Soft HT SoftBarkMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarkMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBakBlooms(on: root)
        addBakStems(on: root)
        addBakLeaves(on: root)
        addBakBees(on: root)
        addBakDew(on: root)
        addBakGrass(on: root)
        addBakButterfly(on: root)
        addBakStone(on: root)
        addBakSoil(on: root)
        addBakCloth(on: root)
        addBakBase(on: root)
        addBakShadow(on: root)
        polishSoftBarkMossCrestMaterials(on: root)
    }

    private static func addBakBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBakBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBakBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarkMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBakStems(on root: SCNNode) {
        if root.childNode(withName: "htBakStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBakStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarkMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBakLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBakLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBakLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarkMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBakBees(on root: SCNNode) {
        if root.childNode(withName: "htBakBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBakBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarkMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBakDew(on root: SCNNode) {
        if root.childNode(withName: "htBakDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBakDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarkMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBakGrass(on root: SCNNode) {
        if root.childNode(withName: "htBakGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBakGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarkMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBakButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBakButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBakButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarkMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBakStone(on root: SCNNode) {
        if root.childNode(withName: "htBakStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBakStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarkMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBakSoil(on root: SCNNode) {
        if root.childNode(withName: "htBakSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBakSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBarkMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBakCloth(on root: SCNNode) {
        if root.childNode(withName: "htBakCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBakCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBarkMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBakBase(on root: SCNNode) {
        if root.childNode(withName: "htBakBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBakBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBarkMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBakShadow(on root: SCNNode) {
        if root.childNode(withName: "htBakShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBakShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBarkMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarkMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
