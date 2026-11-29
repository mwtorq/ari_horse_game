import SceneKit
import UIKit

/// Soft HT SoftPillowCampBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPillowCampBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFWCBlooms(on: root)
        addFWCStems(on: root)
        addFWCLeaves(on: root)
        addFWCBees(on: root)
        addFWCDew(on: root)
        addFWCGrass(on: root)
        addFWCButterfly(on: root)
        addFWCStone(on: root)
        addFWCSoil(on: root)
        addFWCCloth(on: root)
        addFWCBase(on: root)
        addFWCShadow(on: root)
        polishSoftPillowCampBarnMossCrestMaterials(on: root)
    }

    private static func addFWCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFWCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWCBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softPillowCampBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWCStems(on root: SCNNode) {
        if root.childNode(withName: "htFWCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWCStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softPillowCampBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFWCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFWCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWCLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softPillowCampBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFWCBees(on root: SCNNode) {
        if root.childNode(withName: "htFWCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWCBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softPillowCampBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWCDew(on root: SCNNode) {
        if root.childNode(withName: "htFWCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWCDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softPillowCampBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFWCGrass(on root: SCNNode) {
        if root.childNode(withName: "htFWCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWCGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softPillowCampBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFWCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFWCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWCButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softPillowCampBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWCStone(on root: SCNNode) {
        if root.childNode(withName: "htFWCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWCStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softPillowCampBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFWCSoil(on root: SCNNode) {
        if root.childNode(withName: "htFWCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWCSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPillowCampBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWCCloth(on root: SCNNode) {
        if root.childNode(withName: "htFWCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWCCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPillowCampBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWCBase(on root: SCNNode) {
        if root.childNode(withName: "htFWCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWCBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPillowCampBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWCShadow(on root: SCNNode) {
        if root.childNode(withName: "htFWCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWCShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPillowCampBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPillowCampBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
