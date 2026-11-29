import SceneKit
import UIKit

/// Soft HT SoftStirrupWesternMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStirrupWesternMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHWMBlooms(on: root)
        addHWMStems(on: root)
        addHWMLeaves(on: root)
        addHWMBees(on: root)
        addHWMDew(on: root)
        addHWMGrass(on: root)
        addHWMButterfly(on: root)
        addHWMStone(on: root)
        addHWMSoil(on: root)
        addHWMCloth(on: root)
        addHWMBase(on: root)
        addHWMShadow(on: root)
        polishSoftStirrupWesternMossCrestMaterials(on: root)
    }

    private static func addHWMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHWMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWMBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softStirrupWesternMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWMStems(on root: SCNNode) {
        if root.childNode(withName: "htHWMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWMStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softStirrupWesternMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHWMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHWMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWMLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softStirrupWesternMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHWMBees(on root: SCNNode) {
        if root.childNode(withName: "htHWMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWMBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softStirrupWesternMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWMDew(on root: SCNNode) {
        if root.childNode(withName: "htHWMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWMDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softStirrupWesternMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHWMGrass(on root: SCNNode) {
        if root.childNode(withName: "htHWMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWMGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softStirrupWesternMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHWMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHWMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWMButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softStirrupWesternMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWMStone(on root: SCNNode) {
        if root.childNode(withName: "htHWMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWMStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softStirrupWesternMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHWMSoil(on root: SCNNode) {
        if root.childNode(withName: "htHWMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWMSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStirrupWesternMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWMCloth(on root: SCNNode) {
        if root.childNode(withName: "htHWMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWMCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStirrupWesternMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWMBase(on root: SCNNode) {
        if root.childNode(withName: "htHWMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWMBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStirrupWesternMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWMShadow(on root: SCNNode) {
        if root.childNode(withName: "htHWMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWMShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStirrupWesternMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStirrupWesternMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
