import SceneKit
import UIKit

/// Soft HT SoftStirrupIronMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStirrupIronMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHycBlooms(on: root)
        addHycStems(on: root)
        addHycLeaves(on: root)
        addHycBees(on: root)
        addHycDew(on: root)
        addHycGrass(on: root)
        addHycButterfly(on: root)
        addHycStone(on: root)
        addHycSoil(on: root)
        addHycCloth(on: root)
        addHycBase(on: root)
        addHycShadow(on: root)
        polishSoftStirrupIronMossCrestMaterials(on: root)
    }

    private static func addHycBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHycBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHycBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStirrupIronMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHycStems(on root: SCNNode) {
        if root.childNode(withName: "htHycStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHycStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStirrupIronMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHycLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHycLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHycLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStirrupIronMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHycBees(on root: SCNNode) {
        if root.childNode(withName: "htHycBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHycBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStirrupIronMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHycDew(on root: SCNNode) {
        if root.childNode(withName: "htHycDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHycDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStirrupIronMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHycGrass(on root: SCNNode) {
        if root.childNode(withName: "htHycGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHycGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStirrupIronMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHycButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHycButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHycButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStirrupIronMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHycStone(on root: SCNNode) {
        if root.childNode(withName: "htHycStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHycStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStirrupIronMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHycSoil(on root: SCNNode) {
        if root.childNode(withName: "htHycSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHycSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStirrupIronMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHycCloth(on root: SCNNode) {
        if root.childNode(withName: "htHycCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHycCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStirrupIronMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHycBase(on root: SCNNode) {
        if root.childNode(withName: "htHycBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHycBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStirrupIronMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHycShadow(on root: SCNNode) {
        if root.childNode(withName: "htHycShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHycShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStirrupIronMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStirrupIronMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
