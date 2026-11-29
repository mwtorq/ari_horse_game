import SceneKit
import UIKit

/// Soft HT SoftStrapClockBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStrapClockBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKNYBlooms(on: root)
        addKNYStems(on: root)
        addKNYLeaves(on: root)
        addKNYBees(on: root)
        addKNYDew(on: root)
        addKNYGrass(on: root)
        addKNYButterfly(on: root)
        addKNYStone(on: root)
        addKNYSoil(on: root)
        addKNYCloth(on: root)
        addKNYBase(on: root)
        addKNYShadow(on: root)
        polishSoftStrapClockBarnMossCrestMaterials(on: root)
    }

    private static func addKNYBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKNYBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNYBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softStrapClockBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNYStems(on root: SCNNode) {
        if root.childNode(withName: "htKNYStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNYStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softStrapClockBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKNYLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKNYLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNYLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softStrapClockBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKNYBees(on root: SCNNode) {
        if root.childNode(withName: "htKNYBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNYBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softStrapClockBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNYDew(on root: SCNNode) {
        if root.childNode(withName: "htKNYDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNYDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softStrapClockBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKNYGrass(on root: SCNNode) {
        if root.childNode(withName: "htKNYGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNYGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softStrapClockBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKNYButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKNYButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNYButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softStrapClockBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNYStone(on root: SCNNode) {
        if root.childNode(withName: "htKNYStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNYStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softStrapClockBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKNYSoil(on root: SCNNode) {
        if root.childNode(withName: "htKNYSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNYSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStrapClockBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNYCloth(on root: SCNNode) {
        if root.childNode(withName: "htKNYCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNYCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStrapClockBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNYBase(on root: SCNNode) {
        if root.childNode(withName: "htKNYBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNYBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStrapClockBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNYShadow(on root: SCNNode) {
        if root.childNode(withName: "htKNYShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNYShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softStrapClockBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStrapClockBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
