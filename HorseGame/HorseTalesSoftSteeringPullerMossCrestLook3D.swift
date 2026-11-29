import SceneKit
import UIKit

/// Soft HT SoftSteeringPullerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSteeringPullerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addETCBlooms(on: root)
        addETCStems(on: root)
        addETCLeaves(on: root)
        addETCBees(on: root)
        addETCDew(on: root)
        addETCGrass(on: root)
        addETCButterfly(on: root)
        addETCStone(on: root)
        addETCSoil(on: root)
        addETCCloth(on: root)
        addETCBase(on: root)
        addETCShadow(on: root)
        polishSoftSteeringPullerMossCrestMaterials(on: root)
    }

    private static func addETCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htETCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETCBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softSteeringPullerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETCStems(on root: SCNNode) {
        if root.childNode(withName: "htETCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETCStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softSteeringPullerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addETCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htETCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETCLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softSteeringPullerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addETCBees(on root: SCNNode) {
        if root.childNode(withName: "htETCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETCBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softSteeringPullerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETCDew(on root: SCNNode) {
        if root.childNode(withName: "htETCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETCDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softSteeringPullerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addETCGrass(on root: SCNNode) {
        if root.childNode(withName: "htETCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETCGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softSteeringPullerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addETCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htETCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETCButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softSteeringPullerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETCStone(on root: SCNNode) {
        if root.childNode(withName: "htETCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETCStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softSteeringPullerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addETCSoil(on root: SCNNode) {
        if root.childNode(withName: "htETCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETCSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSteeringPullerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETCCloth(on root: SCNNode) {
        if root.childNode(withName: "htETCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETCCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSteeringPullerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETCBase(on root: SCNNode) {
        if root.childNode(withName: "htETCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETCBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSteeringPullerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETCShadow(on root: SCNNode) {
        if root.childNode(withName: "htETCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETCShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softSteeringPullerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSteeringPullerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
