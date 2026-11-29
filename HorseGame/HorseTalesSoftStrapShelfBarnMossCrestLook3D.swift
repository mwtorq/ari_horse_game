import SceneKit
import UIKit

/// Soft HT SoftStrapShelfBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStrapShelfBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKNVBlooms(on: root)
        addKNVStems(on: root)
        addKNVLeaves(on: root)
        addKNVBees(on: root)
        addKNVDew(on: root)
        addKNVGrass(on: root)
        addKNVButterfly(on: root)
        addKNVStone(on: root)
        addKNVSoil(on: root)
        addKNVCloth(on: root)
        addKNVBase(on: root)
        addKNVShadow(on: root)
        polishSoftStrapShelfBarnMossCrestMaterials(on: root)
    }

    private static func addKNVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKNVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNVBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softStrapShelfBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNVStems(on root: SCNNode) {
        if root.childNode(withName: "htKNVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNVStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softStrapShelfBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKNVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKNVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNVLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softStrapShelfBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKNVBees(on root: SCNNode) {
        if root.childNode(withName: "htKNVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNVBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softStrapShelfBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNVDew(on root: SCNNode) {
        if root.childNode(withName: "htKNVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNVDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softStrapShelfBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKNVGrass(on root: SCNNode) {
        if root.childNode(withName: "htKNVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNVGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softStrapShelfBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKNVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKNVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNVButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softStrapShelfBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNVStone(on root: SCNNode) {
        if root.childNode(withName: "htKNVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNVStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softStrapShelfBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKNVSoil(on root: SCNNode) {
        if root.childNode(withName: "htKNVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNVSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStrapShelfBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNVCloth(on root: SCNNode) {
        if root.childNode(withName: "htKNVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNVCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStrapShelfBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNVBase(on root: SCNNode) {
        if root.childNode(withName: "htKNVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNVBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStrapShelfBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNVShadow(on root: SCNNode) {
        if root.childNode(withName: "htKNVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNVShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStrapShelfBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStrapShelfBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
