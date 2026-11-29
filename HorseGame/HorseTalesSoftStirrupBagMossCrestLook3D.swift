import SceneKit
import UIKit

/// Soft HT SoftStirrupBagMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStirrupBagMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHWRBlooms(on: root)
        addHWRStems(on: root)
        addHWRLeaves(on: root)
        addHWRBees(on: root)
        addHWRDew(on: root)
        addHWRGrass(on: root)
        addHWRButterfly(on: root)
        addHWRStone(on: root)
        addHWRSoil(on: root)
        addHWRCloth(on: root)
        addHWRBase(on: root)
        addHWRShadow(on: root)
        polishSoftStirrupBagMossCrestMaterials(on: root)
    }

    private static func addHWRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHWRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWRBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softStirrupBagMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWRStems(on root: SCNNode) {
        if root.childNode(withName: "htHWRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWRStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softStirrupBagMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHWRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHWRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWRLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softStirrupBagMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHWRBees(on root: SCNNode) {
        if root.childNode(withName: "htHWRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWRBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softStirrupBagMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWRDew(on root: SCNNode) {
        if root.childNode(withName: "htHWRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWRDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softStirrupBagMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHWRGrass(on root: SCNNode) {
        if root.childNode(withName: "htHWRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWRGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softStirrupBagMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHWRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHWRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWRButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softStirrupBagMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWRStone(on root: SCNNode) {
        if root.childNode(withName: "htHWRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWRStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softStirrupBagMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHWRSoil(on root: SCNNode) {
        if root.childNode(withName: "htHWRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWRSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStirrupBagMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWRCloth(on root: SCNNode) {
        if root.childNode(withName: "htHWRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWRCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStirrupBagMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWRBase(on root: SCNNode) {
        if root.childNode(withName: "htHWRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWRBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStirrupBagMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWRShadow(on root: SCNNode) {
        if root.childNode(withName: "htHWRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWRShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softStirrupBagMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStirrupBagMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
