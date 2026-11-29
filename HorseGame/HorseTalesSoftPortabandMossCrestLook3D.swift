import SceneKit
import UIKit

/// Soft HT SoftPortabandMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPortabandMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEWMBlooms(on: root)
        addEWMStems(on: root)
        addEWMLeaves(on: root)
        addEWMBees(on: root)
        addEWMDew(on: root)
        addEWMGrass(on: root)
        addEWMButterfly(on: root)
        addEWMStone(on: root)
        addEWMSoil(on: root)
        addEWMCloth(on: root)
        addEWMBase(on: root)
        addEWMShadow(on: root)
        polishSoftPortabandMossCrestMaterials(on: root)
    }

    private static func addEWMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEWMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWMBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softPortabandMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWMStems(on root: SCNNode) {
        if root.childNode(withName: "htEWMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWMStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softPortabandMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEWMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEWMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWMLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softPortabandMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEWMBees(on root: SCNNode) {
        if root.childNode(withName: "htEWMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWMBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softPortabandMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWMDew(on root: SCNNode) {
        if root.childNode(withName: "htEWMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWMDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softPortabandMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEWMGrass(on root: SCNNode) {
        if root.childNode(withName: "htEWMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWMGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softPortabandMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEWMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEWMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWMButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softPortabandMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEWMStone(on root: SCNNode) {
        if root.childNode(withName: "htEWMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWMStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softPortabandMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEWMSoil(on root: SCNNode) {
        if root.childNode(withName: "htEWMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWMSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPortabandMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWMCloth(on root: SCNNode) {
        if root.childNode(withName: "htEWMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWMCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPortabandMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWMBase(on root: SCNNode) {
        if root.childNode(withName: "htEWMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWMBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPortabandMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEWMShadow(on root: SCNNode) {
        if root.childNode(withName: "htEWMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEWMShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPortabandMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPortabandMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
