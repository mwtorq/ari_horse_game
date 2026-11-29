import SceneKit
import UIKit

/// Soft HT SoftRimMountBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRimMountBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKICBlooms(on: root)
        addKICStems(on: root)
        addKICLeaves(on: root)
        addKICBees(on: root)
        addKICDew(on: root)
        addKICGrass(on: root)
        addKICButterfly(on: root)
        addKICStone(on: root)
        addKICSoil(on: root)
        addKICCloth(on: root)
        addKICBase(on: root)
        addKICShadow(on: root)
        polishSoftRimMountBarnMossCrestMaterials(on: root)
    }

    private static func addKICBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKICBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKICBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRimMountBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKICStems(on root: SCNNode) {
        if root.childNode(withName: "htKICStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKICStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRimMountBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKICLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKICLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKICLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRimMountBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKICBees(on root: SCNNode) {
        if root.childNode(withName: "htKICBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKICBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRimMountBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKICDew(on root: SCNNode) {
        if root.childNode(withName: "htKICDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKICDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRimMountBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKICGrass(on root: SCNNode) {
        if root.childNode(withName: "htKICGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKICGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRimMountBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKICButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKICButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKICButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRimMountBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKICStone(on root: SCNNode) {
        if root.childNode(withName: "htKICStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKICStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRimMountBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKICSoil(on root: SCNNode) {
        if root.childNode(withName: "htKICSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKICSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRimMountBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKICCloth(on root: SCNNode) {
        if root.childNode(withName: "htKICCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKICCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRimMountBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKICBase(on root: SCNNode) {
        if root.childNode(withName: "htKICBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKICBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRimMountBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKICShadow(on root: SCNNode) {
        if root.childNode(withName: "htKICShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKICShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRimMountBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRimMountBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
