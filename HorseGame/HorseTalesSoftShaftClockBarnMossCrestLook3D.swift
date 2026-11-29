import SceneKit
import UIKit

/// Soft HT SoftShaftClockBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftShaftClockBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKGOBlooms(on: root)
        addKGOStems(on: root)
        addKGOLeaves(on: root)
        addKGOBees(on: root)
        addKGODew(on: root)
        addKGOGrass(on: root)
        addKGOButterfly(on: root)
        addKGOStone(on: root)
        addKGOSoil(on: root)
        addKGOCloth(on: root)
        addKGOBase(on: root)
        addKGOShadow(on: root)
        polishSoftShaftClockBarnMossCrestMaterials(on: root)
    }

    private static func addKGOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKGOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGOBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softShaftClockBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGOStems(on root: SCNNode) {
        if root.childNode(withName: "htKGOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGOStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softShaftClockBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKGOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKGOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGOLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softShaftClockBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKGOBees(on root: SCNNode) {
        if root.childNode(withName: "htKGOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGOBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softShaftClockBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGODew(on root: SCNNode) {
        if root.childNode(withName: "htKGODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGODew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softShaftClockBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKGOGrass(on root: SCNNode) {
        if root.childNode(withName: "htKGOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGOGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softShaftClockBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKGOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKGOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGOButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softShaftClockBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKGOStone(on root: SCNNode) {
        if root.childNode(withName: "htKGOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGOStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softShaftClockBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKGOSoil(on root: SCNNode) {
        if root.childNode(withName: "htKGOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGOSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softShaftClockBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGOCloth(on root: SCNNode) {
        if root.childNode(withName: "htKGOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGOCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softShaftClockBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGOBase(on root: SCNNode) {
        if root.childNode(withName: "htKGOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGOBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softShaftClockBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKGOShadow(on root: SCNNode) {
        if root.childNode(withName: "htKGOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKGOShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softShaftClockBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftShaftClockBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
