import SceneKit
import UIKit

/// Soft HT SoftStirrupCoverMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStirrupCoverMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFJRBlooms(on: root)
        addFJRStems(on: root)
        addFJRLeaves(on: root)
        addFJRBees(on: root)
        addFJRDew(on: root)
        addFJRGrass(on: root)
        addFJRButterfly(on: root)
        addFJRStone(on: root)
        addFJRSoil(on: root)
        addFJRCloth(on: root)
        addFJRBase(on: root)
        addFJRShadow(on: root)
        polishSoftStirrupCoverMossCrestMaterials(on: root)
    }

    private static func addFJRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFJRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJRBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softStirrupCoverMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJRStems(on root: SCNNode) {
        if root.childNode(withName: "htFJRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJRStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softStirrupCoverMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFJRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFJRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJRLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softStirrupCoverMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFJRBees(on root: SCNNode) {
        if root.childNode(withName: "htFJRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJRBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softStirrupCoverMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJRDew(on root: SCNNode) {
        if root.childNode(withName: "htFJRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJRDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softStirrupCoverMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFJRGrass(on root: SCNNode) {
        if root.childNode(withName: "htFJRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJRGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softStirrupCoverMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFJRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFJRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJRButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softStirrupCoverMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJRStone(on root: SCNNode) {
        if root.childNode(withName: "htFJRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJRStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softStirrupCoverMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFJRSoil(on root: SCNNode) {
        if root.childNode(withName: "htFJRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJRSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStirrupCoverMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJRCloth(on root: SCNNode) {
        if root.childNode(withName: "htFJRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJRCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStirrupCoverMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJRBase(on root: SCNNode) {
        if root.childNode(withName: "htFJRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJRBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStirrupCoverMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJRShadow(on root: SCNNode) {
        if root.childNode(withName: "htFJRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJRShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStirrupCoverMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStirrupCoverMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
