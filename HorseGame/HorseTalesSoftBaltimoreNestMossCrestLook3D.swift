import SceneKit
import UIKit

/// Soft HT SoftBaltimoreNestMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBaltimoreNestMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBJGBlooms(on: root)
        addBJGStems(on: root)
        addBJGLeaves(on: root)
        addBJGBees(on: root)
        addBJGDew(on: root)
        addBJGGrass(on: root)
        addBJGButterfly(on: root)
        addBJGStone(on: root)
        addBJGSoil(on: root)
        addBJGCloth(on: root)
        addBJGBase(on: root)
        addBJGShadow(on: root)
        polishSoftBaltimoreNestMossCrestMaterials(on: root)
    }

    private static func addBJGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBJGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJGBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBaltimoreNestMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJGStems(on root: SCNNode) {
        if root.childNode(withName: "htBJGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJGStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBaltimoreNestMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBJGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBJGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJGLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBaltimoreNestMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBJGBees(on root: SCNNode) {
        if root.childNode(withName: "htBJGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJGBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBaltimoreNestMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJGDew(on root: SCNNode) {
        if root.childNode(withName: "htBJGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJGDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBaltimoreNestMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBJGGrass(on root: SCNNode) {
        if root.childNode(withName: "htBJGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJGGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBaltimoreNestMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBJGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBJGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJGButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBaltimoreNestMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBJGStone(on root: SCNNode) {
        if root.childNode(withName: "htBJGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJGStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBaltimoreNestMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBJGSoil(on root: SCNNode) {
        if root.childNode(withName: "htBJGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJGSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBaltimoreNestMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJGCloth(on root: SCNNode) {
        if root.childNode(withName: "htBJGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJGCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBaltimoreNestMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJGBase(on root: SCNNode) {
        if root.childNode(withName: "htBJGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJGBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBaltimoreNestMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBJGShadow(on root: SCNNode) {
        if root.childNode(withName: "htBJGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBJGShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBaltimoreNestMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBaltimoreNestMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
