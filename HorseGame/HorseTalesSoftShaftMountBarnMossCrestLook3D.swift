import SceneKit
import UIKit

/// Soft HT SoftShaftMountBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShaftMountBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKGWBlooms(on: root)
        addKGWStems(on: root)
        addKGWLeaves(on: root)
        addKGWBees(on: root)
        addKGWDew(on: root)
        addKGWGrass(on: root)
        addKGWButterfly(on: root)
        addKGWStone(on: root)
        addKGWSoil(on: root)
        addKGWCloth(on: root)
        addKGWBase(on: root)
        addKGWShadow(on: root)
        polishSoftShaftMountBarnMossCrestMaterials(on: root)
    }

    private static func addKGWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKGWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGWBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softShaftMountBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGWStems(on root: SCNNode) {
        if root.childNode(withName: "htKGWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGWStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softShaftMountBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKGWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKGWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGWLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softShaftMountBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKGWBees(on root: SCNNode) {
        if root.childNode(withName: "htKGWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGWBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softShaftMountBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGWDew(on root: SCNNode) {
        if root.childNode(withName: "htKGWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGWDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softShaftMountBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKGWGrass(on root: SCNNode) {
        if root.childNode(withName: "htKGWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGWGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softShaftMountBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKGWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKGWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGWButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softShaftMountBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGWStone(on root: SCNNode) {
        if root.childNode(withName: "htKGWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGWStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softShaftMountBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKGWSoil(on root: SCNNode) {
        if root.childNode(withName: "htKGWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGWSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShaftMountBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGWCloth(on root: SCNNode) {
        if root.childNode(withName: "htKGWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGWCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShaftMountBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGWBase(on root: SCNNode) {
        if root.childNode(withName: "htKGWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGWBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShaftMountBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGWShadow(on root: SCNNode) {
        if root.childNode(withName: "htKGWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGWShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softShaftMountBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShaftMountBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
