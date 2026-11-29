import SceneKit
import UIKit

/// Soft HT SoftKaolinClayMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKaolinClayMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDREBlooms(on: root)
        addDREStems(on: root)
        addDRELeaves(on: root)
        addDREBees(on: root)
        addDREDew(on: root)
        addDREGrass(on: root)
        addDREButterfly(on: root)
        addDREStone(on: root)
        addDRESoil(on: root)
        addDRECloth(on: root)
        addDREBase(on: root)
        addDREShadow(on: root)
        polishSoftKaolinClayMossCrestMaterials(on: root)
    }

    private static func addDREBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDREBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDREBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softKaolinClayMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDREStems(on root: SCNNode) {
        if root.childNode(withName: "htDREStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDREStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softKaolinClayMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDRELeaves(on root: SCNNode) {
        if root.childNode(withName: "htDRELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRELeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softKaolinClayMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDREBees(on root: SCNNode) {
        if root.childNode(withName: "htDREBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDREBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softKaolinClayMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDREDew(on root: SCNNode) {
        if root.childNode(withName: "htDREDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDREDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softKaolinClayMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDREGrass(on root: SCNNode) {
        if root.childNode(withName: "htDREGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDREGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softKaolinClayMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDREButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDREButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDREButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softKaolinClayMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDREStone(on root: SCNNode) {
        if root.childNode(withName: "htDREStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDREStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softKaolinClayMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDRESoil(on root: SCNNode) {
        if root.childNode(withName: "htDRESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRESoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softKaolinClayMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDRECloth(on root: SCNNode) {
        if root.childNode(withName: "htDRECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDRECloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softKaolinClayMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDREBase(on root: SCNNode) {
        if root.childNode(withName: "htDREBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDREBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softKaolinClayMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDREShadow(on root: SCNNode) {
        if root.childNode(withName: "htDREShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDREShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softKaolinClayMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKaolinClayMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
