import SceneKit
import UIKit

/// Soft HT SoftStirrupLeftMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStirrupLeftMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHXGBlooms(on: root)
        addHXGStems(on: root)
        addHXGLeaves(on: root)
        addHXGBees(on: root)
        addHXGDew(on: root)
        addHXGGrass(on: root)
        addHXGButterfly(on: root)
        addHXGStone(on: root)
        addHXGSoil(on: root)
        addHXGCloth(on: root)
        addHXGBase(on: root)
        addHXGShadow(on: root)
        polishSoftStirrupLeftMossCrestMaterials(on: root)
    }

    private static func addHXGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHXGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXGBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softStirrupLeftMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXGStems(on root: SCNNode) {
        if root.childNode(withName: "htHXGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXGStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softStirrupLeftMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHXGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHXGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXGLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softStirrupLeftMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHXGBees(on root: SCNNode) {
        if root.childNode(withName: "htHXGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXGBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softStirrupLeftMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXGDew(on root: SCNNode) {
        if root.childNode(withName: "htHXGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXGDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softStirrupLeftMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHXGGrass(on root: SCNNode) {
        if root.childNode(withName: "htHXGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXGGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softStirrupLeftMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHXGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHXGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXGButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softStirrupLeftMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHXGStone(on root: SCNNode) {
        if root.childNode(withName: "htHXGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXGStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softStirrupLeftMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHXGSoil(on root: SCNNode) {
        if root.childNode(withName: "htHXGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXGSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStirrupLeftMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXGCloth(on root: SCNNode) {
        if root.childNode(withName: "htHXGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXGCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStirrupLeftMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXGBase(on root: SCNNode) {
        if root.childNode(withName: "htHXGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXGBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStirrupLeftMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHXGShadow(on root: SCNNode) {
        if root.childNode(withName: "htHXGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHXGShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStirrupLeftMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStirrupLeftMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
