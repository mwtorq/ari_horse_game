import SceneKit
import UIKit

/// Soft HT SoftCowpeaRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCowpeaRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addADCBlooms(on: root)
        addADCStems(on: root)
        addADCLeaves(on: root)
        addADCBees(on: root)
        addADCDew(on: root)
        addADCGrass(on: root)
        addADCButterfly(on: root)
        addADCStone(on: root)
        addADCSoil(on: root)
        addADCCloth(on: root)
        addADCBase(on: root)
        addADCShadow(on: root)
        polishSoftCowpeaRowMossCrestMaterials(on: root)
    }

    private static func addADCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htADCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADCBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCowpeaRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADCStems(on root: SCNNode) {
        if root.childNode(withName: "htADCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADCStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCowpeaRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addADCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htADCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADCLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCowpeaRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addADCBees(on root: SCNNode) {
        if root.childNode(withName: "htADCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADCBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCowpeaRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADCDew(on root: SCNNode) {
        if root.childNode(withName: "htADCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADCDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCowpeaRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addADCGrass(on root: SCNNode) {
        if root.childNode(withName: "htADCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADCGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCowpeaRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addADCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htADCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADCButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCowpeaRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADCStone(on root: SCNNode) {
        if root.childNode(withName: "htADCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADCStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCowpeaRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addADCSoil(on root: SCNNode) {
        if root.childNode(withName: "htADCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADCSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCowpeaRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADCCloth(on root: SCNNode) {
        if root.childNode(withName: "htADCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADCCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCowpeaRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADCBase(on root: SCNNode) {
        if root.childNode(withName: "htADCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADCBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCowpeaRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADCShadow(on root: SCNNode) {
        if root.childNode(withName: "htADCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADCShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCowpeaRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCowpeaRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
