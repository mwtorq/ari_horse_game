import SceneKit
import UIKit

/// Soft HT SoftPlaqueClockBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlaqueClockBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIYCBlooms(on: root)
        addIYCStems(on: root)
        addIYCLeaves(on: root)
        addIYCBees(on: root)
        addIYCDew(on: root)
        addIYCGrass(on: root)
        addIYCButterfly(on: root)
        addIYCStone(on: root)
        addIYCSoil(on: root)
        addIYCCloth(on: root)
        addIYCBase(on: root)
        addIYCShadow(on: root)
        polishSoftPlaqueClockBarnMossCrestMaterials(on: root)
    }

    private static func addIYCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIYCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYCBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlaqueClockBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYCStems(on root: SCNNode) {
        if root.childNode(withName: "htIYCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYCStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlaqueClockBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIYCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIYCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYCLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlaqueClockBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIYCBees(on root: SCNNode) {
        if root.childNode(withName: "htIYCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYCBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlaqueClockBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYCDew(on root: SCNNode) {
        if root.childNode(withName: "htIYCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYCDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlaqueClockBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIYCGrass(on root: SCNNode) {
        if root.childNode(withName: "htIYCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYCGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlaqueClockBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIYCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIYCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYCButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlaqueClockBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYCStone(on root: SCNNode) {
        if root.childNode(withName: "htIYCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYCStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlaqueClockBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIYCSoil(on root: SCNNode) {
        if root.childNode(withName: "htIYCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYCSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPlaqueClockBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYCCloth(on root: SCNNode) {
        if root.childNode(withName: "htIYCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYCCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPlaqueClockBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYCBase(on root: SCNNode) {
        if root.childNode(withName: "htIYCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYCBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPlaqueClockBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYCShadow(on root: SCNNode) {
        if root.childNode(withName: "htIYCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYCShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softPlaqueClockBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlaqueClockBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
