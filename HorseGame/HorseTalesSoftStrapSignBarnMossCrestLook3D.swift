import SceneKit
import UIKit

/// Soft HT SoftStrapSignBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStrapSignBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKNXBlooms(on: root)
        addKNXStems(on: root)
        addKNXLeaves(on: root)
        addKNXBees(on: root)
        addKNXDew(on: root)
        addKNXGrass(on: root)
        addKNXButterfly(on: root)
        addKNXStone(on: root)
        addKNXSoil(on: root)
        addKNXCloth(on: root)
        addKNXBase(on: root)
        addKNXShadow(on: root)
        polishSoftStrapSignBarnMossCrestMaterials(on: root)
    }

    private static func addKNXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKNXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNXBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softStrapSignBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNXStems(on root: SCNNode) {
        if root.childNode(withName: "htKNXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNXStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softStrapSignBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKNXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKNXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNXLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softStrapSignBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKNXBees(on root: SCNNode) {
        if root.childNode(withName: "htKNXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNXBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softStrapSignBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNXDew(on root: SCNNode) {
        if root.childNode(withName: "htKNXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNXDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softStrapSignBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKNXGrass(on root: SCNNode) {
        if root.childNode(withName: "htKNXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNXGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softStrapSignBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKNXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKNXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNXButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softStrapSignBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNXStone(on root: SCNNode) {
        if root.childNode(withName: "htKNXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNXStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softStrapSignBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKNXSoil(on root: SCNNode) {
        if root.childNode(withName: "htKNXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNXSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStrapSignBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNXCloth(on root: SCNNode) {
        if root.childNode(withName: "htKNXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNXCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStrapSignBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNXBase(on root: SCNNode) {
        if root.childNode(withName: "htKNXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNXBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStrapSignBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNXShadow(on root: SCNNode) {
        if root.childNode(withName: "htKNXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNXShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softStrapSignBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStrapSignBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
