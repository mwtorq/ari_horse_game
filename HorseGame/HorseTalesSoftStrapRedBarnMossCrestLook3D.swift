import SceneKit
import UIKit

/// Soft HT SoftStrapRedBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStrapRedBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKNKBlooms(on: root)
        addKNKStems(on: root)
        addKNKLeaves(on: root)
        addKNKBees(on: root)
        addKNKDew(on: root)
        addKNKGrass(on: root)
        addKNKButterfly(on: root)
        addKNKStone(on: root)
        addKNKSoil(on: root)
        addKNKCloth(on: root)
        addKNKBase(on: root)
        addKNKShadow(on: root)
        polishSoftStrapRedBarnMossCrestMaterials(on: root)
    }

    private static func addKNKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKNKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNKBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softStrapRedBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNKStems(on root: SCNNode) {
        if root.childNode(withName: "htKNKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNKStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softStrapRedBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKNKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKNKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNKLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softStrapRedBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKNKBees(on root: SCNNode) {
        if root.childNode(withName: "htKNKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNKBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softStrapRedBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNKDew(on root: SCNNode) {
        if root.childNode(withName: "htKNKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNKDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softStrapRedBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKNKGrass(on root: SCNNode) {
        if root.childNode(withName: "htKNKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNKGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softStrapRedBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKNKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKNKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNKButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softStrapRedBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNKStone(on root: SCNNode) {
        if root.childNode(withName: "htKNKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNKStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softStrapRedBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKNKSoil(on root: SCNNode) {
        if root.childNode(withName: "htKNKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNKSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStrapRedBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNKCloth(on root: SCNNode) {
        if root.childNode(withName: "htKNKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNKCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStrapRedBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNKBase(on root: SCNNode) {
        if root.childNode(withName: "htKNKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNKBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStrapRedBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNKShadow(on root: SCNNode) {
        if root.childNode(withName: "htKNKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNKShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStrapRedBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStrapRedBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
