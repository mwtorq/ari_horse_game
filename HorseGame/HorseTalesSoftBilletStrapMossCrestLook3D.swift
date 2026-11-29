import SceneKit
import UIKit

/// Soft HT SoftBilletStrapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBilletStrapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAYCBlooms(on: root)
        addAYCStems(on: root)
        addAYCLeaves(on: root)
        addAYCBees(on: root)
        addAYCDew(on: root)
        addAYCGrass(on: root)
        addAYCButterfly(on: root)
        addAYCStone(on: root)
        addAYCSoil(on: root)
        addAYCCloth(on: root)
        addAYCBase(on: root)
        addAYCShadow(on: root)
        polishSoftBilletStrapMossCrestMaterials(on: root)
    }

    private static func addAYCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAYCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYCBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBilletStrapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYCStems(on root: SCNNode) {
        if root.childNode(withName: "htAYCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYCStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBilletStrapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAYCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAYCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYCLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBilletStrapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAYCBees(on root: SCNNode) {
        if root.childNode(withName: "htAYCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYCBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBilletStrapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYCDew(on root: SCNNode) {
        if root.childNode(withName: "htAYCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYCDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBilletStrapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAYCGrass(on root: SCNNode) {
        if root.childNode(withName: "htAYCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYCGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBilletStrapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAYCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAYCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYCButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBilletStrapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAYCStone(on root: SCNNode) {
        if root.childNode(withName: "htAYCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYCStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBilletStrapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAYCSoil(on root: SCNNode) {
        if root.childNode(withName: "htAYCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYCSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBilletStrapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYCCloth(on root: SCNNode) {
        if root.childNode(withName: "htAYCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYCCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBilletStrapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYCBase(on root: SCNNode) {
        if root.childNode(withName: "htAYCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYCBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBilletStrapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAYCShadow(on root: SCNNode) {
        if root.childNode(withName: "htAYCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAYCShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBilletStrapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBilletStrapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
